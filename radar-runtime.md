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
title: "Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores"
subtitle: À Macouria, dinosaures du Crétacé, animaux en liberté et plantes étonnantes, à son rythme ou avec un guide.
summary: "À Macouria, découvrez le Jardin botanique de Guyane en famille: dinosaures à taille réelle, animaux en liberté, vanille et orchidées, horaires et budget pour préparer la sortie."
slug: jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores
status: published
publishedAt: 2026-12-16T23:55:01+01:00
updatedAt: 2026-12-27T12:05:00+01:00
category: sorties
readingTime: 5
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
  - title: Le jardin du Crétacé
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/le-jardin-du-cretace/
  - title: Explorations faunistiques
    url: https://jardinbotaniquedeguyane.com/explorations-faunistiques/
  - title: Arboretum et Palmetum
    url: https://jardinbotaniquedeguyane.com/explorations-botaniques/arboretum-et-palmetum/
affiliate:
  enabled: true
  type: travel
  destination: Macouria
radar:
  schemaVersion: 1
  phase: 2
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

<!-- article-image-credit -->
*Photo: [JBdeGuyane](https://commons.wikimedia.org/wiki/File:A_la_d%C3%A9couverte_des_orchid%C3%A9es.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Macouria, entre Cayenne et Kourou, le [Jardin botanique de Guyane](https://jardinbotaniquedeguyane.com/) rassemble sur trois hectares des orchidées, des vanilles, des palmiers, des arbres fruitiers et des plantes carnivores. Une sortie pour découvrir comment pousse un parfum familier, comparer d’étonnants pièges à insectes et observer les fleurs au fil de la promenade.

La visite réserve aussi deux surprises aux enfants moins sensibles aux plantes: un espace consacré aux dinosaures et des animaux qui vivent librement dans le jardin.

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

Le long du parcours, l’[Arboretum et le Palmetum](https://jardinbotaniquedeguyane.com/explorations-botaniques/arboretum-et-palmetum/) réunissent plus de 400 espèces d’arbres et d’arbustes et une collection de 276 palmiers, dont certains rares et à croissance lente.

## Des dinosaures au milieu des plantes anciennes

Le [Jardin du Crétacé](https://jardinbotaniquedeguyane.com/explorations-botaniques/le-jardin-du-cretace/) occupe 2 000 m², un espace présenté par le jardin comme unique en France. Il reconstitue des paysages végétaux du Mésozoïque, entre fougères arborescentes, cycas, palmiers rares et une forêt de broméliacées géantes. Des panneaux pédagogiques expliquent l’évolution des espèces et cette période où les plantes à fleurs ont commencé à dominer les paysages.

Au milieu de ces plantes, le jardin a intégré des répliques de dinosaures à taille réelle. On y croise notamment la gueule d’un T. rex, aux dents de plus de 20 cm, et un Pachycephalosaurus vers la fin du parcours. Cette exposition permanente est appelée à s’étendre au fil des années. Pour un enfant peu attiré par les fleurs, c’est souvent ce détour qui donne envie de rester plus longtemps.

## Des animaux en liberté, sans promesse

Le jardin est aussi un refuge pour la faune, comme le raconte sa page [Explorations faunistiques](https://jardinbotaniquedeguyane.com/explorations-faunistiques/). La présence d’écureuils, de paresseux et de singes, notamment des hurleurs et des saïmiris, y est décrite comme quasi permanente. De nombreux oiseaux, résidents ou de passage, fréquentent également les arbres et les criques.

En saison des pluies, des caïmans remontent parfois les cours d’eau du jardin. Ces rencontres restent celles d’animaux libres: elles sont possibles, jamais garanties. Levez la tête et écoutez, sans chercher à approcher les animaux.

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
- /articles/sorties/musee-de-l-illusion-a-marseille-en-famille-pack-famille-ou-billets-a-l-unite-et-combien-de-temps-prevoir/ | Musée de l'Illusion à Marseille en famille: pack famille ou billets à l'unité, et combien de temps prévoir ? | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/historial-jeanne-d-arc-a-rouen-en-famille-parcours-age-des-enfants-et-billet-ou-rouen-pass/ | Historial Jeanne d'Arc à Rouen en famille: parcours, âge des enfants et billet ou Rouen Pass | sorties | Rouen, Seine-Maritime, Normandie
- /articles/sorties/sentier-des-ocres-de-roussillon-en-famille-court-ou-long-que-choisir-avec-les-enfants/ | Sentier des Ocres de Roussillon en famille: court ou long, que choisir avec les enfants ? | sorties | Roussillon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/zoo-de-mulhouse-en-famille-organiser-la-visite-selon-l-age-et-la-saison/ | Zoo de Mulhouse en famille: organiser la visite selon l'âge et la saison | sorties | Mulhouse, Haut-Rhin, Grand Est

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
