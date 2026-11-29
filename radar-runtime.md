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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Noël à Pau 2026 en famille: marchés, village et illuminations"
subtitle: Les lieux à découvrir au centre-ville et les animations à confirmer avant de venir avec des enfants.
summary: "Village du Père Noël, chalets, grande roue et promenade illuminée: comment préparer une sortie familiale à Pau sans confondre les programmes 2025 et 2026."
slug: noel-a-pau-2026-en-famille-marches-village-et-illuminations
status: published
publishedAt: 2026-10-19T11:02:20+02:00
updatedAt: null
category: evenements
readingTime: 4
location:
  city: Pau
  department: Pyrénées-Atlantiques
  region: Nouvelle-Aquitaine
topic:
  key: evenements|pau|noel-a-pau-2026-en-famille-marches-village-et-illuminations|2026
  keywords:
    - Noël à Pau 2026 en famille
    - marché de Noël Pau enfants
image:
  src: /images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations.webp
  alt: Galerie du Palais des Pyrénées à Pau décorée de guirlandes lumineuses pour Noël en 2007.
sources:
  - title: Pau Pyrénées Tourisme - Noël à Pau
    url: https://www.tourismepau.com/a-voir-a-faire/pau-pole-culturel/grands-rendez-vous/noel-a-pau/
  - title: Pau Pyrénées Tourisme - Mes vacances de Noël à Pau
    url: https://www.tourismepau.com/a-voir-a-faire/pau-selon-mes-envies/les-enfants-vont-adorer-en-famille/mes-vacances-de-noel-a-pau/
  - title: Pau Pyrénées Tourisme - Navette gratuite Coxitis
    url: https://www.tourismepau.com/offres/coxitis-la-navette-gratuite-du-centre-ville-de-pau-pau-fr-4904848/
  - title: Pau Pyrénées Tourisme - Venir et se déplacer
    url: https://www.tourismepau.com/preparez-votre-sejour/comment-venir/
affiliate:
  enabled: true
  type: travel
  destination: Pau
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-a-pau-2026-en-famille-marches-village-et-illuminations/index.md
  targetSha: 116a499f68496c069771fb20f8ae79ddd77aa1fd
  targetUrl: /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/
  decision: Choisir les dates et lieux de Noël 2026 à Pau selon l'âge des enfants et le budget, en distinguant marchés, village gratuit, petit train, grande roue, Fête des lumières et feu d'artifice.
  affiliationPotential: Conserver l'hébergement familial Appart'City Confort Pau Centre via Booking.com sous réserve de revérifier capacités, dépôt et conditions. Marchés et animations publiques gratuits sans billetterie partenaire pertinente; grande roue et manèges locaux sans offre partenaire équivalente vérifiée.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-10
    peakEnd: 2026-11-16
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 99
    recentImpressions: 49
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël à Pau 2026 en famille
      - marché de Noël Pau enfants
---

## Mission retenue
Actualiser « Noël à Pau 2026 en famille: marchés, village et illuminations », article existant encore construit autour de l'édition 2025, avec le programme 2026 officiel désormais publié.

## Pourquoi cette mission
Le snapshot GSC signale 99 puis 49 impressions sur les périodes comparées, sans cause établie: ne pas attribuer cette baisse à un défaut de classement. En revanche, la lacune éditoriale est certaine et indépendante: la page actuelle, rédigée le 19 octobre, présente encore les animations 2026 comme non confirmées, alors que Pau Agglomération a publié et actualisé les horaires et le programme (dont une synthèse du 29 novembre). Les articles mieux classés dans la liste ont déjà été actualisés très récemment ou comportent des informations hivernales toujours fiables.

## Décision du lecteur
Identifier une sortie réellement ouverte le jour choisi, avec des horaires fiables et un budget distinguant clairement les activités gratuites des attractions payantes, puis prévoir un parcours familial sans déplacement inutile.

## Faits à traiter
- Marchés du 27 novembre 2026 au 3 janvier 2027: place Clemenceau, allées Aragon, square George V, place Royale et place d'Espagne; accès libre; horaires généraux 11 h-21 h du dimanche au jeudi, 11 h-22 h vendredi/samedi, 11 h-18 h les 24 et 31 décembre; fermés les 25 décembre et 1er janvier.
- Village place Royale dès le 4 décembre à 19 h: décors, petit train de Noël gratuit du 4 décembre au 3 janvier, créneaux variables et fermetures les 25 décembre/1er janvier; rencontres avec le Père Noël aux dates et horaires officiels; spectacle lumineux du grand sapin à 18 h, 19 h et 20 h.
- Distinguer strictement le petit train gratuit du Village du Père Noël et le train touristique avec le Père Noël au départ de l'esplanade de Vigny, 2 € le trajet les 9, 11, 16 et 18 décembre. Ne pas les fusionner.
- Grande roue square George V du 27 novembre au 3 janvier: tarif public annoncé de 5 €, horaires officiels, conditions météo; manège Sapin place de la Déportation à partir du 4 décembre, sans inventer de tarif.
- Fête des Lumières samedi 12 décembre; feu d'artifice dimanche 13 décembre à 18 h 15, depuis le boulevard des Pyrénées. Conserver les précisions utiles pour enfants et poussettes, notamment la zone apaisée.
- Préserver les images, crédits, conseils de déplacement, navette Coxitis, éventuelle gratuité des bus le samedi à confirmer, et l'hébergement déjà proposé. Retirer les paragraphes spéculatifs consacrés à 2025 lorsqu'ils sont remplacés par des faits 2026; éviter de répéter le programme exhaustif.

## Sources de départ
- Ville de Pau, programme actualisé au 29 novembre: https://www.pau.fr/actualites/tout-savoir-sur-noel-pau-2025
- Ville de Pau, marchés: https://www.pau.fr/actualites/les-marches-de-noel-ouvrent-vendredi-28-novembre
- Office de tourisme, dates, horaires et gratuité: https://www.tourismepau.com/offres/noel-a-pau-2026-marches-de-noel-pau-fr-6914164/
- Ville de Pau, petit train et Père Noël: https://www.pau.fr/actualites/le-village-de-noel-place-royale-et-les-permanences-du-pere-noel
- Ville de Pau, grande roue: https://www.pau.fr/actualites/la-grande-roue-lincontournable-attraction-de-noel
- Ville de Pau, Fête des Lumières et feu d'artifice: https://www.pau.fr/actualites/la-nouvelle-fete-des-lumieres-et-le-feu-dartifice-samedi-14-decembre
- Office de tourisme, détail des transports: https://www.tourismepau.com/a-voir-a-faire/pau-pole-culturel/grands-rendez-vous/noel-a-pau/

## Affiliation
L'entrée des marchés et les animations gratuites n'appellent pas de billetterie partenaire. Garder l'offre Booking.com existante pour une famille prolongeant son séjour, sans modifier arbitrairement les conditions ni promouvoir une nuit pour une simple visite. Vérifier la fiche avant toute affirmation nouvelle.

## Continuations internes
- Conserver le lien vers la destination Pyrénées-Atlantiques pour d'autres visites, sans détailler de nouveau toutes les excursions.
- Veiller à garder un seul guide Noël à Pau, sans créer de doublon avec Publication/Destination.
- Relire le calendrier 2026 entier et les fermetures exceptionnelles lors de la rédaction, sans reprendre les horaires 2025.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-a-pau-2026-en-famille-marches-village-et-illuminations/index.md

---
title: "Noël à Pau 2026 en famille: marchés, village et illuminations"
subtitle: Les lieux à découvrir au centre-ville et les animations à confirmer avant de venir avec des enfants.
summary: "Village du Père Noël, chalets, grande roue et promenade illuminée: comment préparer une sortie familiale à Pau sans confondre les programmes 2025 et 2026."
slug: noel-a-pau-2026-en-famille-marches-village-et-illuminations
status: published
publishedAt: 2026-10-19T11:02:20+02:00
updatedAt: null
category: evenements
readingTime: 4
location:
  city: Pau
  department: Pyrénées-Atlantiques
  region: Nouvelle-Aquitaine
topic:
  key: evenements|pau|noel-a-pau-2026-en-famille-marches-village-et-illuminations|2026
  keywords:
    - Noël à Pau 2026 en famille
    - marché de Noël Pau enfants
image:
  src: "/images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations.webp"
  alt: "Galerie du Palais des Pyrénées à Pau décorée de guirlandes lumineuses pour Noël en 2007."
sources:
  - title: Pau Pyrénées Tourisme - Noël à Pau
    url: https://www.tourismepau.com/a-voir-a-faire/pau-pole-culturel/grands-rendez-vous/noel-a-pau/
  - title: Pau Pyrénées Tourisme - Mes vacances de Noël à Pau
    url: https://www.tourismepau.com/a-voir-a-faire/pau-selon-mes-envies/les-enfants-vont-adorer-en-famille/mes-vacances-de-noel-a-pau/
  - title: Pau Pyrénées Tourisme - Navette gratuite Coxitis
    url: https://www.tourismepau.com/offres/coxitis-la-navette-gratuite-du-centre-ville-de-pau-pau-fr-4904848/
  - title: Pau Pyrénées Tourisme - Venir et se déplacer
    url: https://www.tourismepau.com/preparez-votre-sejour/comment-venir/
affiliate:
  enabled: true
  type: travel
  destination: Pau
---
<!-- article-image-credit -->
*Photo: [Kaprixo](https://commons.wikimedia.org/wiki/File:Palais_des_py.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Pau, dans les Pyrénées-Atlantiques, les fêtes de Noël ne se résument pas à un marché: les éditions précédentes associaient chalets gourmands, village du Père Noël, grande roue et illuminations dans plusieurs lieux proches du centre-ville. Pour une sortie avec des enfants, l'intérêt est de choisir les bonnes étapes plutôt que de chercher à tout faire.

**Ce qui est confirmé pour 2026:** au 19 octobre, la [page officielle de Noël à Pau](https://www.tourismepau.com/a-voir-a-faire/pau-pole-culturel/grands-rendez-vous/noel-a-pau/) présente encore **les animations et les dates de l'édition 2025**. Quelques événements de décembre 2026 figurent déjà à l'agenda touristique, mais le calendrier détaillé des marchés, du village et des attractions n'est pas encore publié sur cette page. Les lieux décrits ici sont ceux des éditions passées: vérifiez leur reconduction et leurs horaires avant de venir.

## Place Royale: le village du Père Noël

<!-- article-image-body:01 -->

![Vue de la place Royale à Pau en 2019, lieu des décors et animations de Noël des éditions précédentes.](/images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations-body-01.webp)

*Photo: [Superchilum](https://commons.wikimedia.org/wiki/File:Place_Royale,_Pau_02.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

En 2025, la **place Royale**, près de l'hôtel de ville et du boulevard des Pyrénées, se transformait en jardin enchanté avec un grand sapin, des décors lumineux, des bulles magiques et un petit train électrique. La maison du Père Noël permettait aussi des rencontres à certaines dates.

Cette partie du centre-ville est particulièrement intéressante pour les jeunes enfants qui préfèrent regarder les décors et profiter de l'ambiance plutôt que parcourir les étals. Les rencontres et le petit train n'étaient toutefois pas accessibles à toute heure. Leur éventuel retour en 2026, ainsi que les créneaux, restent à confirmer.

## Chalets, grande roue et illuminations

<!-- article-image-body:02 -->

![Vue de la place Clemenceau à Pau en été, emplacement de chalets lors des précédents marchés de Noël.](/images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations-body-02.webp)

*Photo: [Flo641](https://commons.wikimedia.org/wiki/File:Place_Clemenceau_-_Pau.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Autour de la **place Clemenceau** et dans les rues voisines, les marchés de Noël précédents proposaient créations artisanales, douceurs de saison et idées cadeaux. On peut y passer un moment agréable sans obligation d'achat, même si les consommations sont à prévoir dans le budget.

La **grande roue**, installée lors de l'édition précédente sur le boulevard des Pyrénées, offrait un point de vue sur la ville et, lorsque le ciel était dégagé, sur les montagnes. C'est une option à envisager avec des enfants qui aiment les attractions en hauteur, sans la considérer comme automatiquement reconduite en 2026. Son prix et ses conditions d'accès devront être confirmés.

Le quartier du **Hédas**, en contrebas du centre historique, avait également accueilli une expérience immersive payante en 2025. Quant à la Fête des Lumières et au feu d'artifice, ils avaient lieu à des dates particulières: il serait trompeur de reprendre celles de l'année dernière pour cette édition. Les événements familiaux mis en avant figurent dans la sélection [« Mes vacances de Noël à Pau »](https://www.tourismepau.com/a-voir-a-faire/pau-selon-mes-envies/les-enfants-vont-adorer-en-famille/mes-vacances-de-noel-a-pau/), à consulter en vérifiant bien l'année annoncée.

## Une promenade simple avec les enfants

<!-- article-image-body:03 -->

![Promenade sur le boulevard des Pyrénées à Pau, photographiée en février 2019.](/images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations-body-03.webp)

*Photo: [Superchilum](https://commons.wikimedia.org/wiki/File:Boulevard_des_Pyr%C3%A9n%C3%A9es_Pau_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Si les installations habituelles sont reconduites, un parcours pratique consiste à démarrer **place Clemenceau**, à rejoindre **la place Royale**, puis à suivre **le boulevard des Pyrénées**. On passe ainsi des chalets aux décors du village, puis aux illuminations, sans multiplier les trajets.

Pour les plus jeunes, arriver en fin d'après-midi permet de profiter un peu du jour et de voir ensuite les lumières. La balade peut rester courte; pour assister à une rencontre avec le Père Noël ou à un spectacle, choisissez surtout la date en fonction du programme effectivement publié.

## Venir à Pau et prévoir le budget

<!-- article-image-body:04 -->

![Navette gratuite Coxitis du réseau IDELIS à Pau, photographiée en 2010 au terminus Foch.](/images/articles/2026/10/noel-a-pau-2026-en-famille-marches-village-et-illuminations-body-04.webp)

*Photo: [Jérémy-Jean](https://commons.wikimedia.org/wiki/File:La_Coxitis_IDELIS_Terminus_Foch_1.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

La [navette électrique gratuite Coxitis](https://www.tourismepau.com/offres/coxitis-la-navette-gratuite-du-centre-ville-de-pau-pau-fr-4904848/) dessert notamment la place de Verdun, le château et la mairie. Son service habituel est indiqué **du lundi au samedi, de 7 h 10 à 20 h 10**, à raison d'un passage environ toutes les douze minutes. Les horaires peuvent changer pendant les fêtes: vérifiez-les auprès du transporteur avant le départ. Si vous venez en voiture, des [parkings en centre-ville et des parkings-relais](https://www.tourismepau.com/preparez-votre-sejour/comment-venir/) permettent de rejoindre les rues commerçantes sans chercher nécessairement une place au pied des chalets.

Distinguez l'accès aux espaces publics des dépenses facultatives: achats aux chalets, tours de manège ou animations payantes. L'accès aux marchés était libre lors de la précédente édition, mais **aucun tarif d'attraction pour 2026 n'est à présumer**. Pour éviter une mauvaise surprise, consultez les informations municipales actualisées avant de fixer une sortie autour d'une activité précise.

## Et si vous passez un week-end à Pau ?

Pour une famille venue de plus loin et souhaitant visiter aussi le château ou le centre historique, [l'Appart'City Confort Pau Centre sur Booking.com](https://www.booking.com/hotel/fr/appart-city-pau-centre.fr.html) propose des appartements équipés d'une cuisine, à proximité des lieux de promenade. Certaines catégories peuvent accueillir jusqu'à six personnes. La fiche mentionne aussi **un dépôt de garantie remboursable de 250 € à l'arrivée**: vérifiez cette condition, la capacité exacte, les disponibilités et les tarifs aux dates de votre séjour. Pour une simple balade de Noël, une nuit sur place n'est pas nécessaire.

Vous trouverez d'autres idées de visites sur la page [Pyrénées-Atlantiques en famille](https://www.fam-space.fr/destinations/nouvelle-aquitaine/pyrenees-atlantiques/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | Noël 2026 à Cannes en famille: marché du centre et Palm Beach | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/voyages/pau-en-famille-un-week-end-entre-chateau-jardins-et-pyrenees/ | Pau en famille: un week-end entre château, jardins et Pyrénées | voyages | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/parentalite/pipa-a-pau-quand-venir-pour-parler-parentalite-et-trouver-le-bon-interlocuteur/ | PIPA à Pau: quand venir pour parler parentalité et trouver le bon interlocuteur? | parentalite | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/vie-pratique/transport-scolaire-dans-les-pyrenees-atlantiques-txik-txak-ou-region-en-2026-2027/ | Transport scolaire dans les Pyrénées-Atlantiques: TXIK TXAK ou Région en 2026-2027? | vie-pratique | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/activites/grottes-de-sare-en-famille-visite-tarifs-et-conseils-pratiques/ | Grottes de Sare en famille: visite, tarifs et conseils pratiques | activites | Sare, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/tissage-moutet-a-orthez-choisir-son-linge-de-table-en-famille/ | Tissage Moutet à Orthez: choisir son linge de table en famille | maison | Orthez, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/voyages/train-de-la-rhune-avec-des-enfants-billets-duree-et-conseils-en-2026/ | Train de la Rhune avec des enfants: billets, durée et conseils en 2026 | voyages | Sare, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/sorties/grottes-d-isturitz-et-d-oxocelhaya-avec-des-enfants-les-contraintes-a-connaitre-avant-la-visite/ | Grottes d'Isturitz et d'Oxocelhaya avec des enfants: les contraintes à connaître avant la visite | sorties | Saint-Martin-d'Arberoue, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/bons-plans/aquarium-cite-de-l-ocean-a-biarritz-quand-le-billet-combine-fait-vraiment-economiser/ | Aquarium + Cité de l'Océan à Biarritz: quand le billet combiné fait vraiment économiser | bons-plans | Biarritz, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- refresh | /articles/activites/grottes-de-sare-en-famille-visite-tarifs-et-conseils-pratiques/ | 2026-11-15T15:27:23.815Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | 2026-10-19T06:36:34.978Z
- opportunity | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-10-31T22:36:58.800Z
- refresh | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-11-17T13:33:26.086Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
