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
title: "Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores"
subtitle: À Macouria, une promenade pour découvrir les plantes autrement, à son rythme ou avec un guide.
summary: "À Macouria, découvrez le Jardin botanique de Guyane en famille: plantes étonnantes, choix de visite, horaires et budget pour préparer la sortie."
slug: jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores
status: published
publishedAt: 2026-12-16T23:55:01+01:00
updatedAt: 2026-12-27T12:05:00+01:00
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Macouria
  department: Guyane
  region: Guyane
topic:
  key: sorties|macouria|jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores|2026
  keywords:
    - Jardin botanique de Guyane en famille
    - sortie famille Macouria
    - vanille et plantes carnivores
image:
  src: /images/articles/2026/12/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores.webp
  alt: Vue du Jardin botanique de Guyane à Macouria, dans l'espace consacré aux orchidées
sources:
  - title: "Jardin botanique de Guyane: présentation du jardin"
    url: https://jardinbotaniquedeguyane.com/
  - title: "Les vanilles: collection et culture"
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/les-vanilles/
  - title: Les plantes carnivores
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/les-plantes-carnivores/
  - title: La découverte des orchidées
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/la-decouverte-des-orchidees/
  - title: La Maison de la vanille
    url: https://jardinbotaniquedeguyane.com/la-maison-de-la-vanille/
  - title: Horaires, tarifs et conditions des visites
    url: https://jardinbotaniquedeguyane.com/horaires-tarifs/
  - title: Adresse et contact du jardin
    url: https://jardinbotaniquedeguyane.com/contact/
  - title: Actualités et fermetures exceptionnelles
    url: https://jardinbotaniquedeguyane.com/actualites/
affiliate:
  enabled: true
  type: travel
  destination: Macouria
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/index.md
  targetSha: 14e904d2b528f0dd91759ba8a2ec10958194bf62
  targetUrl: /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/
  decision: "Savoir ce que la famille verra réellement sur place, au-delà de la vanille et des orchidées: collections du parcours, animaux en liberté et espace dinosaures, pour décider de la visite et de sa durée"
  affiliationPotential: "Offre existante à conserver: maison Homerez à Macouria pour quatre personnes via Stay22/Abritel, déjà en place dans l'article; aucune nouvelle offre nécessaire"
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: uncertain
    basis: "Visibilité récente : 49 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-19
    peakEnd: 2026-12-21
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 49
    recentImpressions: 16
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.059
    focusQueries:
      - vanille guyane
      - maison de la vanille guyane
      - maison de la vanille macouria
      - jardin botanique macouria
      - orquidee
---

## Mission retenue
Refresh de l'article sur le Jardin botanique de Guyane à Macouria (sorties, publié le 16 décembre 2026).

## Pourquoi cette mission
Premier candidat en chute rapide du snapshot du jour: 49 impressions sur le pic des 19 au 21 décembre, puis 16 sur les 25 au 27 décembre, signal uncertain sans cause établie. La chute seule ne justifie rien, mais la relecture face au site officiel du jardin montre une lacune indépendante et vérifiée: l'article ne présente que la vanille, les orchidées et les plantes carnivores, alors que le jardin met en avant deux atouts majeurs pour des enfants, absents du texte. Les autres candidats en chute rapide (LAEP du Gard, LAEP de l'Yonne, Maison des premiers liens à Amiens) sont complets sur leur décision; les gros volumes de Noël (Vaux-le-Vicomte, Villandry) relèvent d'une fin de saison, le Grand Noël de Vaux se terminant le 3 janvier 2027.

## Décision du lecteur
Comprendre tout ce que la visite offre à une famille, y compris pour un enfant peu sensible aux plantes, afin de choisir la visite libre ou guidée et le temps à y consacrer.

## Faits à traiter
- Ajouter le Jardin du Crétacé, vérifié sur la page officielle dédiée: espace de 2 000 m² présenté comme unique en France, reconstitution de paysages du Mésozoïque, fougères arborescentes, cycas, palmiers rares, forêt de broméliacées géantes, panneaux pédagogiques et répliques de dinosaures à taille réelle intégrées au parcours (gueule de T. rex aux dents de plus de 20 cm, Pachycephalosaurus), exposition permanente appelée à s'étendre.
- Ajouter la faune libre du jardin, vérifiée sur la page officielle Explorations Faunistiques: présence quasi permanente de paresseux, d'écureuils et de singes (hurleurs et saïmiris), nombreux oiseaux résidents ou de passage, et caïmans parfois présents dans les criques en saison des pluies. Observation jamais garantie: le formuler comme une possibilité, pas une promesse.
- Mentionner brièvement l'Arboretum et le Palmetum, vérifiés sur la page officielle: plus de 400 espèces d'arbres et d'arbustes et 276 palmiers le long du parcours.
- Préserver tout ce qui fonctionne déjà: tarifs visite libre et guidée (12,50 € adulte, 6 € enfant de 4 à 12 ans, guidée 16,50 € et 9 €, groupe de huit adultes minimum), horaires mercredi au samedi 9 h à 12 h et 14 h à 17 h avec dernières admissions à 11 h et 16 h, Maison de la vanille gratuite à l'entrée, adresse PK32 RN1 à Macouria et téléphone, calcul du budget famille à 37 € et abonnement enfant à 17 €. Revérifier ces faits sur les pages officielles du jardin avant de les reprendre.
- Ne pas affirmer d'accessibilité poussette ou fauteuil: l'article actuel signale déjà qu'elle n'est pas précisée et renvoie au téléphone du jardin.

## Sources de départ
- Site officiel du Jardin botanique de Guyane, page Le jardin du Crétacé: https://jardinbotaniquedeguyane.com/explorations-botaniques/le-jardin-du-cretace/
- Site officiel, page Explorations Faunistiques: https://jardinbotaniquedeguyane.com/explorations-faunistiques/
- Site officiel, page Arboretum et Palmetum: https://jardinbotaniquedeguyane.com/explorations-botaniques/arboretum-et-palmetum/
- Site officiel, pages tarifs, horaires et actualités déjà citées dans l'article, pour la revérification des faits préservés.

## Affiliation
Offre existante à conserver: la maison Homerez à Macouria pour quatre personnes (deux chambres, cuisine, parking, lit bébé sur demande à confirmer), présentée via Stay22/Abritel dans la section Prolonger la sortie. Aucune nouvelle offre naturelle à ajouter pour ce refresh; revérifier l'identité de l'annonce si le lien est repris.

## Continuations internes
- Garder le lien existant vers le zoo-refuge de Guyane à Macouria pour l'autre journée de découverte dans la commune, sans redévelopper le zoo ici.
- La page destination Macouria peut reprendre en une phrase l'argument dinosaures et faune libre si elle ne le fait pas déjà, sans dupliquer le détail de l'article.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/index.md

---
title: "Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores"
subtitle: À Macouria, une promenade pour découvrir les plantes autrement, à son rythme ou avec un guide.
summary: "À Macouria, découvrez le Jardin botanique de Guyane en famille: plantes étonnantes, choix de visite, horaires et budget pour préparer la sortie."
slug: jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores
status: published
publishedAt: 2026-12-16T23:55:01+01:00
updatedAt: 2026-12-27T12:05:00+01:00
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Macouria
  department: Guyane
  region: Guyane
topic:
  key: sorties|macouria|jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores|2026
  keywords:
    - Jardin botanique de Guyane en famille
    - sortie famille Macouria
    - vanille et plantes carnivores
image:
  src: "/images/articles/2026/12/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores.webp"
  alt: "Vue du Jardin botanique de Guyane à Macouria, dans l'espace consacré aux orchidées"
sources:
  - title: "Jardin botanique de Guyane: présentation du jardin"
    url: https://jardinbotaniquedeguyane.com/
  - title: "Les vanilles: collection et culture"
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/les-vanilles/
  - title: Les plantes carnivores
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/les-plantes-carnivores/
  - title: La découverte des orchidées
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/la-decouverte-des-orchidees/
  - title: La Maison de la vanille
    url: https://jardinbotaniquedeguyane.com/la-maison-de-la-vanille/
  - title: Horaires, tarifs et conditions des visites
    url: https://jardinbotaniquedeguyane.com/horaires-tarifs/
  - title: Adresse et contact du jardin
    url: https://jardinbotaniquedeguyane.com/contact/
  - title: Actualités et fermetures exceptionnelles
    url: https://jardinbotaniquedeguyane.com/actualites/
affiliate:
  enabled: true
  type: travel
  destination: Macouria
---
<!-- article-image-credit -->
*Photo: [JBdeGuyane](https://commons.wikimedia.org/wiki/File:A_la_d%C3%A9couverte_des_orchid%C3%A9es.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Macouria, entre Cayenne et Kourou, le [Jardin botanique de Guyane](https://jardinbotaniquedeguyane.com/) rassemble sur trois hectares des orchidées, des vanilles, des palmiers, des arbres fruitiers et des plantes carnivores. Une sortie pour découvrir comment pousse un parfum familier, comparer d’étonnants pièges à insectes et observer les fleurs au fil de la promenade.

La visite peut se faire librement, avec des arrêts au gré de la curiosité des enfants, ou avec un guide, sur réservation et sous condition de groupe.

## La vanille, avant la gousse

<!-- article-image-body:01 -->

![Gousses vertes de vanille Vanilla planifolia sur leur liane, photographie botanique prise à La Réunion](/images/articles/2026/12/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores-body-01.webp)

*Photo: [B.navez](https://commons.wikimedia.org/wiki/File:Vanilla_planifolia_cluster_of_green_pods.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La vanille est une orchidée. Ce lien entre une fleur et un ingrédient de cuisine offre une bonne entrée dans la découverte du jardin.

L’espace consacré aux [vanilles de Guyane](https://jardinbotaniquedeguyane.com/explorations-botaniques/les-vanilles/) comprend une collection et une parcelle de démonstration. On y découvre leur culture, notamment la pollinisation, nécessaire à la formation du fruit. Le jardin cultive quatre espèces et prépare ses gousses par fermentation, séchage et affinage.

Avec les enfants, observez d’abord la plante entière: suivez une tige du regard, comparez les feuilles et cherchez une fleur ou un fruit s’il y en a. De quoi donner un visage à la vanille utilisée à la maison.

## Des plantes qui piègent des insectes

<!-- article-image-body:02 -->

![Dionée attrape-mouches avec ses pièges en forme de mâchoires, photographie botanique illustrative](/images/articles/2026/12/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores-body-02.webp)

<!-- /article-image-body:02 -->

Les [plantes carnivores](https://jardinbotaniquedeguyane.com/explorations-botaniques/les-plantes-carnivores/) sont présentées dans des jardinières hors sol. Le jardin réunit notamment des Nepenthes, des Drosera et des dionées, les plantes attrape-mouches aux feuilles bordées de dents.

Capturer de petits animaux leur permet d’obtenir des nutriments dans des milieux qui en sont souvent pauvres. Pour les enfants, les formes des pièges constituent déjà une découverte: certains évoquent un récipient, d’autres une mâchoire. Observez-les sans toucher les feuilles ni provoquer leur fermeture. Voir une capture reste une question de hasard.

## Des orchidées dans les serres et le long du parcours

La [collection d’orchidées](https://jardinbotaniquedeguyane.com/explorations-botaniques/la-decouverte-des-orchidees/) compte 750 espèces selon le jardin. Une partie est exposée dans les serres, notamment des espèces originaires de Guyane. D’autres se découvrent le long du parcours, selon les saisons.

Toutes ne sont donc pas en fleurs au même moment. Lorsqu’une fleur est présente, prenez le temps d’en regarder la forme et les détails. Avec les plus jeunes, chacun peut choisir une plante à dessiner au retour.

## Une halte à la Maison de la vanille

Située à l’entrée, la [Maison de la vanille](https://jardinbotaniquedeguyane.com/la-maison-de-la-vanille/) permet de sentir les gousses et de découvrir les produits élaborés sur place, proposés à la vente. **Son accès est gratuit**, aux mêmes horaires que le jardin.

La découverte des plants de vanille et la promenade parmi les collections font, elles, partie de la visite payante du jardin.

## Visite libre ou guidée: quel budget prévoir?

Pour deux adultes et deux enfants de 4 à 12 ans, une visite libre revient à **37 €**, soit 111 € pour trois visites. L'[abonnement enfant](https://jardinbotaniquedeguyane.com/horaires-tarifs/) est affiché à 17 €, en entrées illimitées. Vérifiez le tarif de l'abonnement adulte sur place avant de comparer.

Les [tarifs officiels](https://jardinbotaniquedeguyane.com/horaires-tarifs/) distinguent deux formules:

- **Visite libre:** 12,50 € par adulte et 6 € par enfant de 4 à 12 ans.
- **Visite guidée:** 16,50 € par adulte et 9 € par enfant de 4 à 12 ans, sur réservation, pour un groupe de huit adultes minimum.

Pour deux adultes et deux enfants de 4 à 12 ans, comptez **37 € en visite libre**. La gratuité est indiquée pour les enfants de 3 ans. Pour les moins de 3 ans, le tarif n’est pas précisé: confirmez-le auprès du jardin.

La visite guidée dure environ deux heures, avec des départs annoncés à 9 h 30 et à 15 h. Si vous venez en petit comité, contactez le jardin pour connaître les possibilités de rejoindre un groupe.

## Horaires et accès à Macouria

Le jardin ouvre **du mercredi au samedi, de 9 h à 12 h et de 14 h à 17 h**. Les dernières admissions ont lieu à **11 h et à 16 h**. Privilégiez le début de l’un de ces créneaux pour profiter de la promenade avant la fermeture.

L’[adresse officielle](https://jardinbotaniquedeguyane.com/contact/) est **PK32 RN1, 2805 Savane Césarée, 97355 Macouria**, sur l’axe Cayenne-Kourou. Prévoyez de l’eau, des chaussures de marche et une protection contre la pluie.

L’accessibilité des allées n’est pas précisée sur les pages pratiques consultées. Pour une poussette ou un fauteuil roulant, faites confirmer les conditions de circulation au **05 94 28 17 56**.

Avant de partir, consultez les [actualités du jardin](https://jardinbotaniquedeguyane.com/actualites/), où sont annoncées les fermetures exceptionnelles.

## Prolonger la sortie à Macouria

Pour intégrer le jardin à un séjour, la [maison Homerez à Macouria pour quatre personnes](https://www.abritel.fr/location-vacances/p2417143) dispose de deux chambres, avec un lit double et deux lits simples, d’une cuisine et d’un parking sur place. L’annonce accepte les enfants et mentionne un lit bébé sur demande, à faire confirmer avant la réservation.

Le ménage de fin de séjour est à effectuer vous-même. Vérifiez le prix total pour vos dates, les disponibilités, l’éventuel dépôt de garantie et les conditions d’annulation.

Pour une autre journée de découverte dans la commune, retrouvez nos conseils pour [visiter le zoo-refuge de Guyane en famille](/articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/voyages/jardin-botanique-de-deshaies-trois-decouvertes-a-faire-en-famille/ | Jardin botanique de Deshaies: trois découvertes à faire en famille | voyages | Deshaies, Guadeloupe, Guadeloupe
- /articles/cuisine/couac-ou-cassave-lequel-choisir-pour-un-repas-familial-en-guyane/ | Couac ou cassave: lequel choisir pour un repas familial en Guyane? | cuisine | Cayenne, Guyane, Guyane
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/activites/pripris-de-yiyi-en-famille-decouvrir-les-marais-de-sinnamary/ | Pripris de Yiyi en famille: découvrir les marais de Sinnamary | activites | Sinnamary, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/activites/marais-de-kaw-en-famille-sortie-de-jour-ou-nuit-des-caimans/ | Marais de Kaw en famille: sortie de jour ou nuit des caïmans ? | activites | Guyane, Guyane
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane
- /articles/voyages/saint-laurent-du-maroni-en-famille-deux-jours-entre-le-camp-de-la-transportation-et-le-maroni/ | Saint-Laurent-du-Maroni en famille: deux jours entre le camp de la Transportation et le Maroni | voyages | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage | sorties | Rémire-Montjoly, Guyane, Guyane
- /articles/voyages/saul-en-famille-preparer-un-sejour-au-coeur-de-la-foret-guyanaise/ | Saül en famille: préparer un séjour au cœur de la forêt guyanaise | voyages | Saül, Guyane, Guyane
- /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | Centre spatial guyanais à Kourou: 3 expériences gratuites et un musée en famille | bons-plans | Kourou, Guyane, Guyane
- /articles/parentalite/aide-a-domicile-caf-en-guyane-qui-peut-la-demander-et-combien-reste-t-il-a-payer/ | Aide à domicile Caf en Guyane: qui peut la demander et combien reste-t-il à payer? | parentalite | Cayenne, Guyane, Guyane
- /articles/sorties/historial-jeanne-d-arc-a-rouen-en-famille-parcours-age-des-enfants-et-billet-ou-rouen-pass/ | Historial Jeanne d'Arc à Rouen en famille: parcours, âge des enfants et billet ou Rouen Pass | sorties | Rouen, Seine-Maritime, Normandie
- /articles/sorties/sentier-des-ocres-de-roussillon-en-famille-court-ou-long-que-choisir-avec-les-enfants/ | Sentier des Ocres de Roussillon en famille: court ou long, que choisir avec les enfants ? | sorties | Roussillon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/zoo-de-mulhouse-en-famille-organiser-la-visite-selon-l-age-et-la-saison/ | Zoo de Mulhouse en famille: organiser la visite selon l'âge et la saison | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/sorties/palais-des-beaux-arts-de-lille-en-famille-le-musee-des-enfants-gratuit-puis-les-collections-pendant-les-travaux/ | Palais des Beaux-Arts de Lille en famille: le Musée des enfants gratuit, puis les collections pendant les travaux | sorties | Lille, Nord, Hauts-de-France

### Historique Radar lié

- refresh | /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | 2026-12-22T04:23:43.625Z
- refresh | /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | 2026-12-07T20:52:00.912Z
- refresh | /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | 2026-11-30T14:33:51.725Z
- refresh | /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | 2026-11-09T09:37:08.464Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
