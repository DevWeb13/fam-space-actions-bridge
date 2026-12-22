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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
title: "Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel"
subtitle: Char à voile dès 8 ans, tarifs et escapade à Dol-de-Bretagne
summary: Préparez une initiation au char à voile à Cherrueix dès 8 ans, estimez votre budget et découvrez la baie du Mont-Saint-Michel en famille.
slug: cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel
status: published
publishedAt: 2026-11-23T22:02:40+01:00
updatedAt: 2026-12-05T14:30:52.274Z
category: voyages
readingTime: 4
location:
  city: Cherrueix
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|cherrueix|cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel|2026
  keywords:
    - Cherrueix en famille
    - char à voile baie du Mont-Saint-Michel
    - Dol-de-Bretagne avec enfants
image:
  src: /images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel.webp
  alt: Pré salé de la baie du Mont-Saint-Michel photographié depuis le GR34 à Cherrueix
sources:
  - title: Char en Baie - Séances de char à voile
    url: https://www.charenbaie.fr/activites/char-%C3%A0-voile
  - title: Office de tourisme Saint-Malo Baie du Mont-Saint-Michel - Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/
  - title: Office de tourisme - Formules Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3708155/
  - title: Office de tourisme - Plage de la Grève à Hirel
    url: https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/
  - title: Office de tourisme - Dol La Mystérieuse, circuit adapté
    url: https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/
  - title: Office de tourisme - Cathédrale Saint-Samson
    url: https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/
affiliate:
  enabled: true
  type: travel
  destination: Cherrueix
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/index.md
  targetSha: 75561ec86f0ebe1b83c6868e7749933e3a78b4df
  targetUrl: /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/
  decision: Savoir si une séance découverte de char à voile à Cherrueix est réellement programmée le jour envisagé en hiver, et réserver ce créneau avant d'organiser le déplacement ou la nuit sur place.
  affiliationPotential: Conserver et revérifier les deux hébergements existants à Cherrueix (maison Abritel et Chez Maria sur Booking.com) pour transformer la sortie en week-end ; aucune offre billets partenaire naturelle pour le centre, dont la réservation passe par son propre calendrier.
  gsc:
    retrievedAt: 2026-12-22T01:23:07.596Z
    dataThrough: 2026-12-20
    signal: uncertain
    basis: "Visibilité récente : 44 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-25
    peakEnd: 2026-11-27
    recentStart: 2026-12-18
    recentEnd: 2026-12-20
    peakImpressions: 44
    recentImpressions: 12
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.054
    focusQueries:
      - centre de char à voile char en baie
      - char en baie
      - char a voile cherrueix
      - char à voile cherrueix
      - char à voile mont saint michel
---

## Mission retenue
Refresh de l'article Cherrueix en famille : initiation au char à voile au centre Char en Baie, 1 rue de la Plage, dans la baie du Mont-Saint-Michel.

## Pourquoi cette mission
Signal rapidDrop du snapshot du jour (44 impressions sur le pic des 25-27 novembre, 12 sur les 18-20 décembre, cause non établie) et lacune indépendante vérifiée le 22 décembre 2026 : l'article dit des initiations « toute l'année, généralement l'après-midi », alors que le calendrier officiel de réservation du centre ne programme aucune session prochainement fin décembre et n'annonce en janvier que des séances découverte ponctuelles certains jours (par exemple 7, 8, 9, 12, 14, 15 et 16 janvier, à 13 h 30, 14 h ou 15 h 30, durée 1 h 30, 12 places). Une famille peut donc organiser un week-end sur une date sans séance.

## Décision du lecteur
Choisir une date où une séance est effectivement programmée, vérifier l'âge et le matériel pour chaque enfant, puis seulement décider du déplacement et d'une éventuelle nuit à Cherrueix.

## Faits à traiter
- Remplacer la formulation vague sur les horaires par le fonctionnement réel du calendrier officiel : en hiver, séances ponctuelles certains jours seulement, pas de séance quotidienne à supposer, capacité limitée affichée (12 places sur les créneaux de janvier consultés), réservation du créneau avant tout déplacement. Ne pas recopier une liste de dates vite périmée ; donner le réflexe de vérification et, si une date est citée, la dater explicitement.
- Revérifier sur le calendrier officiel et le site du centre : durée 1 h 30, âge dès 8 ans, tarifs 34 € / 32 € / 30 € selon le nombre de participants et le cas de exactement 8 participants, matériel et casque inclus, modalités de report ou d'annulation en cas de vent insuffisant ou excessif.
- Corriger ou nuancer l'affirmation selon laquelle les séances ne sont pas fixées en fonction des marées : ne l'affirmer que si le centre le dit explicitement ; sinon, expliquer simplement que l'horaire du créneau réservé fait foi et qu'il ne faut pas déduire un horaire de la seule marée basse.
- Préserver ce qui fonctionne : prudence sur l'estran sans guide, équipement à prévoir, accès handicap annoncé à confirmer, prolongement à Dol-de-Bretagne, avertissement sur le transfert depuis la gare de Dol.
- Ne pas promettre de disponibilité ni de tarif hébergement pour des dates précises.

## Sources de départ
- Réservation officielle Char en Baie : https://charenbaie.resa-charavoile.fr/
- Site du centre Char en Baie : http://www.charenbaie.fr/
- Office de tourisme Saint-Malo Baie du Mont-Saint-Michel, fiche du centre (adresse, tarifs 30 à 34 €, périodes d'ouverture) : https://www.saint-malo-tourisme.co.uk/offers/centre-de-char-a-voile-char-en-baie-cherrueix-en-3645877/

## Affiliation
Conserver les deux hébergements existants à Cherrueix (maison familiale Abritel et Chez Maria sur Booking.com, deux chambres, cuisine et parking selon l'article) après revérification de leur identité et de leur capacité familiale, y compris par recherche web si l'accès direct à la fiche est bloqué ; ne pas les retirer pour un simple refus d'accès automatisé. Tarifs, disponibilités et conditions d'annulation en formulation conditionnelle. Aucun lien billets partenaire pour le centre : sa réservation officielle reste la voie normale, sans lien concurrent à ajouter dans le corps.

## Continuations internes
- Renvoyer vers les articles Mont-Saint-Michel existants pour le week-end complet plutôt que redévelopper la visite du Mont.
- Garder Dol-de-Bretagne comme prolongement court, sans en faire un second guide.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/index.md

---
title: "Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel"
subtitle: Char à voile dès 8 ans, tarifs et escapade à Dol-de-Bretagne
summary: Préparez une initiation au char à voile à Cherrueix dès 8 ans, estimez votre budget et découvrez la baie du Mont-Saint-Michel en famille.
slug: cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel
status: published
publishedAt: 2026-11-23T22:02:40+01:00
updatedAt: 2026-12-05T14:30:52.274Z
category: voyages
readingTime: 4
location:
  city: Cherrueix
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|cherrueix|cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel|2026
  keywords:
    - Cherrueix en famille
    - char à voile baie du Mont-Saint-Michel
    - Dol-de-Bretagne avec enfants
image:
  src: /images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel.webp
  alt: Pré salé de la baie du Mont-Saint-Michel photographié depuis le GR34 à Cherrueix
sources:
  - title: Char en Baie - Séances de char à voile
    url: https://www.charenbaie.fr/activites/char-%C3%A0-voile
  - title: Office de tourisme Saint-Malo Baie du Mont-Saint-Michel - Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/
  - title: Office de tourisme - Formules Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3708155/
  - title: Office de tourisme - Plage de la Grève à Hirel
    url: https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/
  - title: Office de tourisme - Dol La Mystérieuse, circuit adapté
    url: https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/
  - title: Office de tourisme - Cathédrale Saint-Samson
    url: https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/
affiliate:
  enabled: true
  type: travel
  destination: Cherrueix
---

<!-- article-image-credit -->
*Photo: [Faustavigilia](https://commons.wikimedia.org/wiki/File:Paysage_de_la_baie_du_Mont_Saint_Michel_%C3%A0_partir_de_Cherrueix.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Cherrueix, sur la côte bretonne de la baie du Mont-Saint-Michel, les grandes étendues de sable offrent un cadre spectaculaire pour découvrir le char à voile. Assis dans un petit véhicule à trois roues propulsé par le vent, on apprend à manœuvrer sous la conduite d'un moniteur. Voici comment préparer cette sortie en famille et la prolonger sans prendre de risques sur l'estran.

## Découvrir le char à voile à Cherrueix

<!-- article-image-body:01 -->

![Exemple de pratique du char à voile sur la plage de Cabourg, en Normandie](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-01.webp)

*Photo: [Jmdigne](https://commons.wikimedia.org/wiki/File:Cabourg_-_Char_%C3%A0_Voile.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Au **1 rue de la Plage**, le centre Char en Baie propose des séances d'initiation et de perfectionnement. Les débutants découvrent comment orienter la voile, diriger le char et ralentir.

La séance découverte de Char en Baie comprend **1 h 30 de roulage**, avec un moniteur diplômé, le matériel, le casque et l'assurance responsabilité civile. Les tarifs affichés sont de 34 € par personne au tarif individuel, 32 € de 4 à 7 participants et 30 € au-delà de 8 participants. Pour quatre personnes, comptez ainsi 128 €. Pour exactement huit participants, demandez confirmation du tarif. L'office de tourisme mentionne également des formules de 2 h: vérifiez la durée et le prix de la prestation choisie.

Le centre propose des initiations toute l'année, généralement l'après-midi, sans fixer les séances en fonction des horaires de marée. Le vent et les conditions de pratique restent déterminants. Consultez les disponibilités en ligne et demandez les modalités de report ou d'annulation. Le règlement s'effectue sur place, notamment par carte ou chèques-vacances.

## Quel âge pour les enfants et quel équipement prévoir ?

L'initiation est accessible **dès 8 ans**, selon le centre. **Indiquez l'âge et la taille de chaque enfant avant de réserver** pour vérifier le matériel adapté et les conditions d'accompagnement. Le centre dispose notamment de chars monoplaces et biplaces, sans que cela garantisse automatiquement une formule adulte-enfant pour toutes les séances.

Des équipements et un accompagnement adaptés aux personnes en situation de handicap sont annoncés. Le centre indique que ses locaux sont accessibles et que la zone de pratique est accessible par une cale. Pour des besoins particuliers, faites confirmer les conditions exactes de la séance.

Prévoyez des chaussures fermées, un pantalon confortable et un coupe-vent: le sable peut être projeté et l'air reste frais même sous le soleil.

## Admirer la baie en restant prudent

Les conditions d'une séance encadrée ne sont pas celles d'une promenade libre sur l'estran. Après la séance, profitez du front de mer de Cherrueix pour observer les paysages changeants de la baie. À marée basse, le sable semble s'étendre à perte de vue.

**Ne vous aventurez pas sur la grève sans guide qualifié.** La remontée de la mer, les chenaux et les zones de sol instable peuvent surprendre. Restez sur les promenades et chemins autorisés. À proximité, la [plage de la Grève à Hirel](https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/) est également signalée comme peu adaptée à la baignade en raison des fortes marées et du retrait important de la mer.

Avec de jeunes enfants, une courte promenade et un goûter face à la baie suffisent à prolonger agréablement l'activité.

## Une escapade à Dol-de-Bretagne

<!-- article-image-body:02 -->

![Vue extérieure de la cathédrale Saint-Samson de Dol-de-Bretagne](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-02.webp)

*Photo: [Chris06](https://commons.wikimedia.org/wiki/File:Cathedrale_Saint-Samson_de_Dol-de-Bretagne_(1).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

À l'intérieur des terres, Dol-de-Bretagne permet de varier les découvertes. Ses maisons anciennes et sa cathédrale offrent un contraste avec les grands espaces du littoral.

Le circuit [« Dol La Mystérieuse », en version adaptée](https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/) propose une balade de **1,4 km** dans le centre historique. Attention: malgré son intitulé, le parcours présente des pentes et des dévers qui peuvent compliquer le passage en fauteuil roulant.

La [cathédrale Saint-Samson](https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/) est une autre halte intéressante pour observer les vitraux et l'architecture. L'accès peut être limité pendant les offices.

## Organiser une journée ou un week-end

**En une journée**, réservez d'abord le char à voile, puis adaptez la suite à l'horaire confirmé. Une promenade sur le front de mer est facile à prévoir; Dol-de-Bretagne peut compléter le programme si le temps et l'énergie des enfants le permettent.

**Sur deux jours**, consacrez une journée à Cherrueix et une autre à Dol-de-Bretagne ou aux chemins aménagés du littoral. En cas d'annulation du char à voile, privilégiez le patrimoine de Dol plutôt qu'une exploration improvisée de l'estran.

### Dormir près de la baie

Pour prolonger le séjour, la [maison familiale à Cherrueix proposée sur Abritel](https://www.abritel.fr/location-vacances/p948780) constitue une piste pour un groupe souhaitant cuisiner sur place. Autre possibilité, [Chez Maria sur Booking.com](https://www.booking.com/hotel/fr/chez-maria-cherrueix.fr.html), une maison de vacances en bord de baie avec deux chambres, cuisine équipée et parking. Vérifiez la capacité, les dates et les conditions de chaque hébergement au moment de réserver.

Si vous arrivez par le train à Dol-de-Bretagne, prévoyez le transfert jusqu'à Cherrueix: la gare n'est pas au pied du centre et une correspondance locale ne doit pas être supposée disponible à l'heure de la séance.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/ | Le Mont-Saint-Michel en famille à petit prix en automne et en hiver | bons-plans | Le Mont-Saint-Michel, Manche, Normandie
- /articles/evenements/terra-aletia-saint-malo-famille-2026/ | Terra Aletia 2026 à Saint-Malo: un voyage immersif dans l’univers des corsaires | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/mont-saint-michel-en-famille-en-2026-une-journee-ou-un-week-end-ou-dormir-et-quel-budget-prevoir/ | Mont-Saint-Michel en famille en 2026: une journée ou un week-end, où dormir et quel budget prévoir | voyages | Le Mont-Saint-Michel, Manche, Normandie
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/sorties/ardelaine-a-saint-pierreville-decouvrir-la-laine-en-famille/ | Ardelaine à Saint-Pierreville: découvrir la laine en famille | sorties | Saint-Pierreville, Ardèche, Auvergne-Rhône-Alpes
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel | voyages | Cherrueix, Ille-et-Vilaine, Bretagne
- /articles/activites/manoir-de-l-automobile-a-loheac-en-famille-400-vehicules-vieux-metiers-et-visite-gratuite-avant-10-ans/ | Manoir de l'Automobile à Lohéac en famille: 400 véhicules, vieux métiers et visite gratuite avant 10 ans | activites | Lohéac, Ille-et-Vilaine, Bretagne
- /articles/sorties/grand-aquarium-de-saint-malo-en-famille-requins-bassins-tactiles-et-expedition-nautibus/ | Grand Aquarium de Saint-Malo en famille: requins, bassins tactiles et Expédition Nautibus | sorties | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/bons-plans/fougeres-en-famille-a-petit-prix-chateau-coursive-et-balade-gratuite/ | Fougères en famille à petit prix: château, Coursive et balade gratuite | bons-plans | Fougères, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | Parc en Folie 2026 à Rennes: tarifs, espace 0-3 ans et infos pratiques en famille | sorties | Bruz, Ille-et-Vilaine, Bretagne
- /articles/voyages/petite-terre-en-famille-le-lac-dziani-moya-et-dzaoudzi-en-une-journee/ | Petite-Terre en famille: le lac Dziani, Moya et Dzaoudzi en une journée | voyages | Mayotte, Mayotte
- /articles/voyages/tour-eiffel-en-famille-sommet-ou-2e-etage-quel-billet-choisir-selon-l-age-des-enfants/ | Tour Eiffel en famille: sommet ou 2e étage, quel billet choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/voyages/la-mangrove-de-genipa-en-famille-en-bateau-depuis-les-trois-ilets/ | La mangrove de Génipa en famille, en bateau depuis les Trois-Îlets | voyages | Les Trois-Îlets, Martinique, Martinique
- /articles/voyages/saint-laurent-du-maroni-en-famille-deux-jours-entre-le-camp-de-la-transportation-et-le-maroni/ | Saint-Laurent-du-Maroni en famille: deux jours entre le camp de la Transportation et le Maroni | voyages | Saint-Laurent-du-Maroni, Guyane, Guyane

### Historique Radar lié

- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | 2026-12-05T14:30:52.349Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- opportunity | /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | 2026-10-07T09:18:46.414Z
- refresh | /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | 2026-12-20T06:26:33.313Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
