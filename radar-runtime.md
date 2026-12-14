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
title: "Îles de loisirs d’Île-de-France: comment choisir une sortie adaptée aux enfants"
subtitle: "Promenades gratuites, activités toute l'année et baignades estivales: quatre bases à comparer"
summary: "Bois-le-Roi, Jablines-Annet, Vaires-Torcy ou Buthiers: choisissez selon la saison, l'âge des enfants, les activités ouvertes et votre budget."
slug: choisir-ile-loisirs-ile-de-france-famille
status: published
publishedAt: 2026-07-19T13:18:00+02:00
updatedAt: 2026-09-10T08:30:45+02:00
category: sorties
readingTime: 7
image:
  src: /images/articles/2026/07/choisir-ile-loisirs-ile-de-france-famille.webp
  alt: Une base de loisirs francilienne réunit lac, plage, jeux et activités nautiques pour une journée d'été
topic:
  key: sorties|ile-de-france|iles-de-loisirs|2026
  keywords:
    - île de loisirs Île-de-France famille
    - base de loisirs avec enfants
    - baignade surveillée près de Paris
    - sortie famille Île-de-France été 2026
    - jeux d’eau enfants Île-de-France
sources:
  - title: Région Île-de-France - Les îles de loisirs
    url: https://www.iledefrance.fr/franciliens-vivre-en-ile-de-france/sport-et-loisirs/les-11-iles-de-loisirs-de-la-region-ile-de-france
  - title: UCPA Bois-le-Roi
    url: https://www.bois-le-roi.iledeloisirs.fr/
  - title: Jablines-Annet - Tarifs
    url: https://jablines-annet.iledeloisirs.fr/tarifs-entrees-particuliers.html
  - title: Vaires-Torcy - Domaine et activités
    url: https://vaires-torcy.iledeloisirs.fr/
  - title: Vaires-Torcy - Baignade
    url: https://vaires-torcy.iledeloisirs.fr/project/acces-espace-baignade/
  - title: Buthiers - Activités et ouvertures
    url: https://www.buthiers.iledeloisirs.fr/nos-activites/
  - title: Ministère de la Santé - Prévention des noyades
    url: https://sante.gouv.fr/prevention-en-sante/risques-de-la-vie-courante/baignades
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(07)/choisir-ile-loisirs-ile-de-france-famille/index.md
  targetSha: 5a259299c83f183d4f490daf539786dbdb2d5912
  targetUrl: /articles/sorties/choisir-ile-loisirs-ile-de-france-famille/
  decision: Choisir entre Bois-le-Roi, Jablines-Annet, Vaires-Torcy et Buthiers selon la saison, l'âge des enfants, le budget réel, les activités effectivement ouvertes et la possibilité éventuelle de dormir sur place, sans croire qu'une baignade d'été est disponible en hiver.
  affiliationPotential: "Offre Booking.com vérifiée pour un séjour à Bois-le-Roi: Roulottes de Bois le roi, rue de Tournézy, directement proposées par l'UCPA depuis le site officiel de l'île. Fiche Booking retrouvée par recherche alternative: hébergement de 20 m² avec kitchenette, salle d'eau privative, 1 lit double et 3 lits superposés affichés; capacité autorisée à contrôler pour les âges exacts. Caution remboursable annoncée de 150 €, frais de 15 € pour certaines arrivées tardives; disponibilité, tarif total et annulation à vérifier aux dates choisies. Aucune billetterie partenaire précise vérifiée pour les baignades et activités des quatre îles; ne pas inventer d'offre."
  gsc:
    retrievedAt: 2026-12-14T06:52:36.096Z
    dataThrough: 2026-12-11
    signal: uncertain
    basis: "Visibilité récente : 29 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-09
    recentEnd: 2026-12-11
    peakImpressions: 29
    recentImpressions: 6
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.182
    focusQueries:
      - ile de loisir ile de france
      - base de loisir 77
      - base de loisir idf
      - base de loisir torcy tarif
      - base de loisirs idf
reviewAt: 2027-04-01
---

Les îles de loisirs franciliennes ne se résument pas aux plages d'été. Pour une promenade avec des enfants, une activité sportive ou une sortie pendant les vacances d'hiver, plusieurs domaines restent accessibles. En revanche, les baignades aménagées et certaines attractions ferment hors saison.

Voici quatre sites de Seine-et-Marne à comparer. Les conditions estivales de 2026 sont données comme repères historiques: les dates et tarifs de baignade 2027 restent à confirmer.

## Bois-le-Roi: une journée économique en plein air

À [Bois-le-Roi](https://www.bois-le-roi.iledeloisirs.fr/), l'accès au domaine et le stationnement sont gratuits. Les aires de jeux, les espaces de pique-nique et les équipements en libre accès permettent une sortie sans frais d'entrée. Le domaine borde la Seine et la forêt de Fontainebleau.

Hors été, renseignez-vous sur les créneaux de tennis, de golf et d'équitation. Le site annonce actuellement la fermeture de la baignade et affiche également des horaires d'accrobranche et de location de matériel de mini-golf ou disc golf; confirmez leur fonctionnement le jour choisi.

En été, la baignade aménagée et surveillée est gratuite. Les activités supplémentaires étaient proposées en 2026 aux tarifs suivants:

- Canoë, kayak, paddle ou barque: 10 € les 30 minutes.
- Mini-accrobranche de 4 à 8 ans: 8 €.
- Grand parcours à partir de 9 ans: 14 €.

Deux enfants de 4 à 8 ans faisant chacun le mini-parcours représentaient ainsi 16 € d'activités, hors repas. Les feux et barbecues sont interdits: prévoyez un pique-nique froid.

## Jablines-Annet: une grande plage, avec entrée payante en saison

Le domaine de Jablines-Annet accueille les visiteurs toute l'année. Pour une promenade hors saison, vérifiez les conditions d'accès et les horaires avant de partir: ne supposez pas que tous les équipements sont ouverts ou gratuits.

En 2026, la baignade surveillée était programmée les 23 et 24 mai, du 30 mai au 31 août, puis les 5, 6, 12 et 13 septembre. Pendant les périodes payantes, les [tarifs particuliers](https://jablines-annet.iledeloisirs.fr/tarifs-entrees-particuliers.html) étaient de 8 € dès 12 ans, 5 € de 3 à 11 ans et gratuits avant 3 ans.

Deux adultes et deux enfants de 6 et 10 ans payaient donc **26 € d'entrée**, avant restauration ou activité supplémentaire. Les entrées piétons et véhicules étaient annoncées de 10 h à 18 h pendant les périodes payantes. La baignade est réservée aux zones aménagées pendant la surveillance.

Le calendrier hivernal détaillé et les tarifs de la prochaine saison doivent être confirmés auprès du domaine.

## Vaires-Torcy: choisir le bon secteur avant de partir

Le [domaine de Vaires-Torcy](https://vaires-torcy.iledeloisirs.fr/) accueille les familles toute l'année. Il offre des espaces de promenade et de pique-nique, mais aussi des activités sportives selon leurs calendriers propres.

Attention aux deux secteurs: le stade nautique olympique se situe route de Torcy à Vaires-sur-Marne; la plage, le golf et le centre équestre se trouvent du côté de Torcy, route de Lagny. Vérifiez le point d'accès correspondant à votre activité, notamment en transports en commun.

L'accès général au domaine ne doit pas être confondu avec celui de la [baignade de Torcy](https://vaires-torcy.iledeloisirs.fr/project/acces-espace-baignade/), payante et saisonnière. En 2026, les tarifs affichés étaient de 6,35 € en plein tarif, 4,25 € en tarif réduit et 12 € pour l'Aquapark.

La plage était annoncée du 3 juin au 31 août, les mercredis et week-ends en juin, puis quotidiennement en juillet et août. Les horaires estivaux étaient de 11 h à 18 h en semaine et de 10 h à 19 h le week-end, avec évacuation 30 minutes avant la fermeture.

Les conditions publiées pour cette saison indiquaient un accès à partir de 3 ans, une sortie définitive de l'espace baignade et un accompagnement obligatoire des mineurs. Le site précise également **deux mineurs maximum par adulte**. Vérifiez ces règles et les conditions propres à l'Aquapark avant votre prochaine visite estivale.

## Buthiers: des activités même lorsque la piscine est fermée

À [Buthiers](https://www.buthiers.iledeloisirs.fr/nos-activites/), les familles peuvent choisir entre forêt, jeux sportifs et installations couvertes. En décembre 2026, le domaine affiche notamment:

- Randonnée en libre accès, gratuite.
- Course d'orientation: 4 € la carte.
- Disc golf: à partir de 4 €.
- Escalade accessible toute l'année: à partir de 7,50 €.
- Surf en salle: à partir de 17,50 €, sur créneaux.
- Fun wall: 12 € l'heure, sur créneaux.

Avant de réserver une activité sportive, contrôlez les âges, tailles, équipements et conditions d'accompagnement propres à la séance. Les tarifs de départ ne correspondent pas nécessairement à toutes les catégories de participants.

L'accrobranche, annoncé entre 12 et 26 €, doit rouvrir en mars ou avril 2027; le mini-golf et le parcours pieds nus sont annoncés pour avril 2027.

La piscine, les toboggans et les jeux d'eau sont fermés actuellement. En 2026, la piscine était ouverte jusqu'au 30 août, de 10 h 30 à 19 h, avec évacuation du bassin entre 18 h 30 et 18 h 45 selon l'affluence. Les tarifs de cette saison allaient de 4,60 à 10,50 €. Le catalogue affiche désormais une fourchette de 4,70 à 10,90 €, sans calendrier de réouverture confirmé: vérifiez le tarif applicable à votre date.

## Prolonger la sortie à Bois-le-Roi

Pour un week-end près de Fontainebleau, les [Roulottes de Bois le roi](https://www.booking.com/hotel/fr/roulottes-de-bois-le-roi.fr.html), rue de Tournézy, proposent des logements de 20 m² avec deux chambres, kitchenette, douche et stationnement gratuit.

La fiche présente un lit double et des lits superposés, mais la capacité proposée dépend de la composition du groupe: renseignez précisément le nombre et l'âge des enfants. Les lits bébé sont soumis à disponibilité et aucun lit d'appoint n'est annoncé. Les animaux ne sont pas admis.

La fiche indique une caution remboursable de 150 € et un supplément de 15 € pour certaines arrivées tardives, soumises à confirmation. Vérifiez le prix total, les couchages autorisés et les conditions d'annulation pour vos dates.

## Préparer le budget et vérifier les ouvertures

Pour comparer les quatre sites, additionnez le droit d'entrée, le parking, une activité prioritaire par enfant, le trajet et le repas. Une promenade à Bois-le-Roi peut rester gratuite hors transport et repas; à Buthiers, une course d'orientation avec une carte partagée représente 4 € si le parcours convient à toute la famille.

Avant le départ, vérifiez les horaires du jour, les réservations, les restrictions d'âge et de taille, les règles de pique-nique et le dernier transport de retour. Avec une poussette, contrôlez les distances entre l'arrêt, le parking, les sanitaires et l'activité. Adaptez les vêtements et emportez de l'eau.

## Près de l'eau, même hors saison

Respectez les fermetures et ne vous baignez que dans les zones autorisées et surveillées. La météo, la qualité de l'eau ou un incident peuvent entraîner une fermeture temporaire.

Le [ministère chargé de la Santé](https://sante.gouv.fr/prevention-en-sante/risques-de-la-vie-courante/baignades) recommande une surveillance active et permanente des jeunes enfants, y compris au bord de l'eau. Baignez-vous avec eux et désignez clairement l'adulte responsable de chaque enfant. Les brassards et bouées ne remplacent pas cette surveillance.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(07)/choisir-ile-loisirs-ile-de-france-famille/index.md

---
title: "Îles de loisirs d’Île-de-France: comment choisir une sortie adaptée aux enfants"
subtitle: "Baignade gratuite ou payante, jeux d’eau, activités sportives et accès: les repères 2026 pour comparer avant de partir"
summary: "Comparez Bois-le-Roi, Jablines-Annet, Vaires-Torcy et Buthiers selon l’âge des enfants, le budget, la baignade et les activités payantes."
slug: "choisir-ile-loisirs-ile-de-france-famille"
status: "published"
publishedAt: "2026-07-19T13:18:00+02:00"
updatedAt: "2026-09-10T08:30:45+02:00"
category: "sorties"
readingTime: 7

image:
  src: "/images/articles/2026/07/choisir-ile-loisirs-ile-de-france-famille.webp"
  alt: "Une base de loisirs francilienne réunit lac, plage, jeux et activités nautiques pour une journée d'été"

topic:
  key: "sorties|ile-de-france|iles-de-loisirs|2026"
  keywords:
    - "île de loisirs Île-de-France famille"
    - "base de loisirs avec enfants"
    - "baignade surveillée près de Paris"
    - "sortie famille Île-de-France été 2026"
    - "jeux d’eau enfants Île-de-France"

sources:
  - title: "Les 11 îles de loisirs de la Région Île-de-France"
    url: "https://www.iledefrance.fr/franciliens-vivre-en-ile-de-france/sport-et-loisirs/les-11-iles-de-loisirs-de-la-region-ile-de-france"
    accessedAt: "2026-09-10"
  - title: "Île de loisirs de Bois-le-Roi"
    url: "https://www.bois-le-roi.iledeloisirs.fr/"
    accessedAt: "2026-09-10"
  - title: "Tarifs d'entrée de Jablines-Annet"
    url: "https://jablines-annet.iledeloisirs.fr/tarifs-entrees-particuliers.html"
    accessedAt: "2026-09-10"
  - title: "Espace baignade de Vaires-Torcy"
    url: "https://vaires-torcy.iledeloisirs.fr/project/acces-espace-baignade/"
    accessedAt: "2026-09-10"
  - title: "Piscine et jeux d'eau de Buthiers"
    url: "https://www.buthiers.iledeloisirs.fr/activites/piscine-et-jeux-deau/"
    accessedAt: "2026-09-10"
  - title: "Baignades et activités nautiques: attention aux noyades"
    url: "https://sante.gouv.fr/prevention-en-sante/risques-de-la-vie-courante/baignades"
    accessedAt: "2026-09-10"
---

Les 11 îles de loisirs franciliennes ne proposent pas la même journée. Certaines permettent de venir presque sans budget pour une baignade et un pique-nique, tandis que d’autres facturent l’accès à la plage, la piscine ou les activités. Le bon choix dépend donc moins du nom du site que de l’âge des enfants, de ce qu’ils veulent vraiment faire et du coût total de la journée.

Quatre exemples permettent de comprendre rapidement les différences en 2026: Bois-le-Roi pour une journée très économique, Jablines-Annet pour une grande plage payante en saison, Vaires-Torcy pour combiner baignade et activités, et Buthiers pour un espace aquatique plus structuré.

## Bois-le-Roi: le choix le plus simple pour limiter le budget

À [Bois-le-Roi](https://www.bois-le-roi.iledeloisirs.fr/), l’accès au domaine est libre et gratuit. Le site annonce également un parking gratuit, une baignade estivale gratuite et surveillée, des aires de jeux, des tables de pique-nique et plusieurs équipements en libre accès.

Pour une famille qui veut surtout se baigner, jouer et déjeuner sur place, il est donc possible de rester à **0 € d’entrée et de stationnement**.

Les activités avec matériel sont en revanche payantes. Les tarifs actuellement affichés sont notamment:

- 10 € les 30 minutes pour un canoë, un kayak, un paddle ou une barque;
- 8 € pour le mini parcours accrobranche de 4 à 8 ans;
- 14 € pour le grand parcours accrobranche à partir de 9 ans.

Cette distinction est importante: Bois-le-Roi peut être une journée gratuite si vous restez sur la plage et les équipements libres, ou devenir une sortie payante si plusieurs enfants veulent chacun une activité.

Le site précise aussi que les feux et barbecues sont interdits. Un pique-nique froid reste donc le choix le plus simple.

## Jablines-Annet: prévoir le prix d’entrée pendant la baignade surveillée

À [Jablines-Annet](https://jablines-annet.iledeloisirs.fr/tarifs-entrees-particuliers.html), l’île de loisirs est ouverte toute l’année mais l’accès devient payant pendant une grande partie de la saison de baignade surveillée.

En 2026, la baignade est annoncée comme surveillée les 23 et 24 mai, du **30 mai au 31 août**, puis les 5, 6, 12 et 13 septembre. La dernière période de baignade surveillée annoncée pour 2026 est donc le week-end des **12 et 13 septembre**. Pendant les périodes payantes, les tarifs particuliers sont:

- 8 € à partir de 12 ans;
- 5 € de 3 à 11 ans;
- gratuit avant 3 ans.

Pour **2 adultes et 2 enfants de 6 et 10 ans**, l’entrée revient donc à **26 €** avant toute activité supplémentaire ou restauration.

L’entrée des véhicules et des piétons est annoncée de 10h à 18h lorsque l’accès est payant. La baignade n’est autorisée que dans les zones aménagées pendant les heures de surveillance.

Jablines-Annet reste donc intéressant pour une vraie journée plage, mais il faut intégrer le prix d’accès dès le départ plutôt que de considérer la base comme une sortie gratuite.

## Vaires-Torcy: attention, la baignade de Torcy est payante

C’est le point qui prête le plus facilement à confusion. L’accès général à l’île de loisirs et certains espaces peuvent être libres, mais **l’espace baignade de Torcy est payant**.

La page officielle [Espace Baignade](https://vaires-torcy.iledeloisirs.fr/project/acces-espace-baignade/) affiche actuellement:

- 6,35 € en plein tarif;
- 4,25 € en tarif réduit;
- 12 € pour l’Aquapark.

L’espace plage est accessible à partir de 3 ans. Toute personne de moins de 18 ans doit être accompagnée d’un adulte, et toute sortie de l’espace baignade est définitive.

Pour la saison 2026, la plage de Torcy a rouvert le 3 juin et la baignade est annoncée jusqu’au **31 août**. En juillet et août, les horaires affichés étaient de 11h à 18h du lundi au vendredi et de 10h à 19h le week-end, avec évacuation 30 minutes avant la fermeture.

Pour une famille qui veut seulement se promener, le site peut donc rester peu coûteux. Pour une journée centrée sur la baignade ou l’Aquapark, il faut au contraire budgéter ces accès séparément et vérifier que la saison de baignade est ouverte à la date prévue.

## Buthiers: choisir le site si la piscine est l’activité principale

À [Buthiers](https://www.buthiers.iledeloisirs.fr/nos-activites/), l’intérêt principal pour de jeunes enfants est l’espace aquatique avec piscine, toboggans et jeux d’eau.

La saison estivale 2026 de la piscine était annoncée jusqu’au **30 août**. La fiche officielle indique une entrée journée de **10h30 à 19h**, avec évacuation du bassin entre **18h30 et 18h45 selon l’affluence**, et des tarifs de **4,60 € à 10,50 €** selon l’âge et le jour.

L’accrobranche était également annoncé jusqu’au 30 août, avec des tarifs de 12 € à 26 €.

Buthiers convient donc mieux à une famille qui veut faire de la piscine ou une activité payante le cœur de sa journée pendant la saison d’ouverture. Si votre objectif est uniquement de pique-niquer et de laisser les enfants jouer, Bois-le-Roi est généralement plus simple à budgéter.

## Quel site choisir selon votre priorité?

Pour une journée très économique, **Bois-le-Roi** est le choix le plus évident parmi ces quatre exemples grâce à l’accès, au parking et à la baignade gratuits.

Pour une grande journée plage avec des services et des jeux d’eau, **Jablines-Annet** est facile à comprendre mais il faut ajouter le prix d’entrée en saison.

Pour combiner promenade, baignade et activités sur un grand site, **Vaires-Torcy** offre plusieurs possibilités, à condition de bien distinguer l’accès général de l’espace plage payant.

Pour des enfants qui veulent surtout une piscine, des toboggans et des activités structurées, **Buthiers** est plus cohérent, mais le budget augmente plus vite.

## Comparer le coût avant de promettre plusieurs activités

Le meilleur moyen d’éviter une mauvaise surprise est de calculer le coût de la journée avant le départ.

Prenez quatre lignes:

1. entrée ou accès à la plage;
2. stationnement;
3. une seule activité prioritaire par enfant;
4. repas ou pique-nique.

Par exemple, à Bois-le-Roi, 2 adultes et 2 enfants peuvent passer la journée sur les espaces gratuits sans payer d’entrée. Si les deux enfants font chacun un mini parcours accrobranche à 8 €, le budget d’activités passe simplement à **16 €**.

À Jablines-Annet, la même famille avec deux enfants de 6 et 10 ans commence déjà à **26 € d’entrée** avant toute activité payante.

Cette comparaison est plus utile qu’un classement général des îles de loisirs, car elle tient compte de ce que votre famille fera réellement.

## Baignade avec des enfants: la surveillance reste indispensable

Même dans une zone surveillée, un maître-nageur ne remplace pas la surveillance parentale. Le [ministère chargé de la Santé](https://sante.gouv.fr/prevention-en-sante/risques-de-la-vie-courante/baignades) recommande de surveiller activement et en permanence les jeunes enfants, de ne jamais les quitter des yeux au bord de l’eau et de se baigner avec eux.

Si plusieurs adultes sont présents, désignez **un adulte référent par enfant** pendant la baignade. Le ministère recommande également de privilégier les zones surveillées et de respecter les interdictions ou fermetures locales.

Les brassards, bouées et jeux gonflables ne remplacent pas cette surveillance. Une zone peu profonde ou un espace de jeux d’eau ne rend pas non plus un enfant autonome dans l’eau.

## Vérifier les conditions le jour du départ

Une baignade estivale peut être fermée temporairement pour des raisons de qualité de l’eau, de météo, de sécurité ou de fonctionnement. Les horaires d’une activité peuvent aussi varier selon la saison.

Le matin du départ, vérifiez donc directement le site officiel de l’île de loisirs choisie, puis contrôlez:

- l’ouverture de la baignade;
- les horaires de surveillance;
- le tarif du jour;
- les restrictions d’âge ou de taille;
- la disponibilité des activités payantes;
- les règles de pique-nique;
- le dernier trajet de retour si vous venez en transports en commun.

Avec une poussette ou de jeunes enfants, vérifiez aussi la distance réelle entre l’arrêt, le parking, la plage et les sanitaires. Un site très complet peut devenir moins pratique qu’un site plus simple si la journée comporte trop de marche et de matériel à transporter.

## La checklist avant de partir

- Choisir une seule activité prioritaire pour la famille.
- Calculer le coût de l’entrée avant d’ajouter les activités.
- Vérifier l’ouverture de la baignade le jour même.
- Contrôler les âges, tailles et conditions d’accompagnement.
- Préparer le trajet aller et retour.
- Emporter eau, protection solaire et tenue sèche.
- Vérifier les règles de pique-nique et de barbecue.
- Désigner clairement l’adulte qui surveille chaque enfant dans l’eau.

Le meilleur choix n’est donc pas forcément l’île de loisirs qui propose le plus d’activités. Pour une famille, c’est celle dont le prix, les distances, les horaires et les contraintes correspondent réellement à l’âge des enfants et au programme prévu.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/journees-europeennes-patrimoine-2026-en-famille/ | Journées du patrimoine 2026: choisir une visite adaptée aux enfants | evenements
- /articles/activites/voies-vertes-a-velo-en-famille-comment-choisir-une-balade-adaptee-aux-enfants/ | Voies vertes à vélo en famille: comment choisir une balade adaptée aux enfants | activites
- /articles/sorties/sortie-ferme-pedagogique-en-famille/ | Ferme pédagogique en famille: comment choisir une visite adaptée aux enfants | sorties
- /articles/vie-pratique/choisir-baignade-famille-qualite-eau/ | Baignade en famille: comment choisir un lieu sûr et vérifier la qualité de l’eau | vie-pratique
- /articles/evenements/jardins-ouverts-2026-ile-de-france-en-famille/ | Jardins ouverts 2026: choisir une animation pour les enfants en Île-de-France | evenements
- /articles/evenements/semaine-du-gout-2026-comment-trouver-une-activite-adaptee-aux-enfants/ | Semaine du Goût 2026: comment trouver une activité adaptée aux enfants | evenements
- /articles/sorties/l-aquarium-tropical-de-la-porte-doree-en-famille/ | L’Aquarium tropical de la Porte Dorée en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/randonnee-famille-ete-parcours-enfants/ | Randonnée en famille cet été: choisir un parcours adapté aux enfants | activites
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/pressoria-en-famille-a-ay-champagne-de-la-vigne-aux-bulles/ | Pressoria en famille à Aÿ-Champagne: de la vigne aux bulles | sorties | Aÿ-Champagne, Marne, Grand Est
- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/sorties/tunnels-de-lave-a-sainte-rose-quelle-exploration-choisir-avec-des-enfants/ | Tunnels de lave à Sainte-Rose: quelle exploration choisir avec des enfants ? | sorties | Sainte-Rose, La Réunion, La Réunion
- /articles/sorties/la-ferme-aux-crocodiles-en-famille-une-sortie-d-hiver-a-pierrelatte/ | La Ferme aux Crocodiles en famille: une sortie d’hiver à Pierrelatte | sorties | Pierrelatte, Drôme, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/evenements/semaine-du-gout-2026-comment-trouver-une-activite-adaptee-aux-enfants/ | 2026-10-05T17:45:59.640Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
