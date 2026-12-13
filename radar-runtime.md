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
title: "Manger local dans le Val-d'Oise: paniers, fermes et repas de saison"
subtitle: Où acheter directement aux producteurs et comment cuisiner leurs produits en famille
summary: De Cergy au Vexin, découvrez des paniers, des fermes et un dispositif solidaire pour acheter local et préparer des repas simples de saison.
slug: manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison
status: published
publishedAt: 2026-11-19T00:06:54+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: ""
  department: Val-d'Oise
  region: Île-de-France
topic:
  key: cuisine|val-d-oise|manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison|2026
  keywords:
    - producteurs locaux Val-d'Oise
    - panier légumes Cergy
    - vente directe ferme Val-d'Oise
    - cuisine de saison en famille
image:
  src: /images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison.webp
  alt: Champ de salades à Sarcelles-Saint-Brice dans le Val-d'Oise, photographie historique de 1930
sources:
  - title: La Récolte du Val-d'Oise, fonctionnement et distributions
    url: https://larecolte.sauvegarde-95.fr/
  - title: Val-d'Oise Tourisme, annuaire des producteurs locaux
    url: https://www.valdoise-tourisme.com/les-producteurs-locaux/
  - title: Cergy-Pontoise Tourisme, La Rivoise
    url: https://tourisme.cergypontoise.fr/offres/la-rivoise-cergy-fr-6316744/
  - title: Val-d'Oise Tourisme, Les Plaisirs du Jardin
    url: https://www.valdoise-tourisme.com/fiches/les-plaisirs-du-jardin/
  - title: Ferme des Sablons, présentation et vente directe
    url: https://www.lafermedessablons.com/presentation/
  - title: Val-d'Oise Tourisme, Cueillette de Cergy
    url: https://www.valdoise-tourisme.com/fiches/la-cueillette-de-cergy/
  - title: La Récolte du Val-d'Oise, modalités d'inscription et de commande
    url: https://larecolte.sauvegarde-95.fr/page/a-propos
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/index.md
  targetSha: 3d7c4b9d6d85718856bc26d6a57946df699631fe
  targetUrl: /articles/cuisine/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/
  decision: Choisir entre La Récolte et les ventes directes selon son quartier, son budget réel, les frais d'adhésion, les délais de commande et la possibilité de retirer ses produits.
  affiliationPotential: "Aucune affiliation naturelle: distributions alimentaires locales et achats directs à la ferme, sans réservation commerciale partenaire pertinente."
  gsc:
    retrievedAt: 2026-12-13T07:27:52.740Z
    dataThrough: 2026-12-10
    signal: needs_query_check
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 3 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-29
    peakEnd: 2026-12-01
    recentStart: 2026-12-08
    recentEnd: 2026-12-10
    peakImpressions: 22
    recentImpressions: 3
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - producteurs locaux Val-d'Oise
      - panier légumes Cergy
      - vente directe ferme Val-d'Oise
      - cuisine de saison en famille
---

Dans le Val-d'Oise, plusieurs solutions permettent d'acheter des fruits, légumes et autres produits directement auprès des producteurs. À Cergy, on peut choisir un panier maraîcher ou acheter à la ferme. Dans plusieurs quartiers de Cergy-Pontoise, un dispositif solidaire organise aussi des commandes groupées. Voici des adresses concrètes et des idées pour cuisiner les produits de saison en famille.

## La Récolte du Val-d'Oise: commander dans son quartier

[La Récolte du Val-d'Oise](https://larecolte.sauvegarde-95.fr/) travaille avec une quinzaine de producteurs locaux. Elle propose des produits alimentaires, mais aussi quelques produits d'entretien et cosmétiques, revendus sans marge sur leur prix d'achat.

Pour s'inscrire, choisissez le groupe correspondant à votre situation lors de la création du compte et envoyez par courriel un justificatif de domicile de moins de trois mois. **Si vous habitez hors d'un quartier prioritaire, une cotisation annuelle de 35 € est demandée**, en plus du prix des courses. Le service indique comment vérifier votre quartier sur le site gouvernemental. Cette cotisation contribue notamment au financement de bons de réduction pour les habitants les plus démunis.

Une fois le compte validé, vous choisissez librement vos produits: aucun panier hebdomadaire imposé. Selon les [modalités d'inscription et de commande](https://larecolte.sauvegarde-95.fr/page/a-propos), consultées le 13 décembre 2026:

- La boutique ouvre les commandes 15 jours avant chaque distribution et les clôture le samedi soir qui la précède.
- Dans les quartiers prioritaires, le règlement peut se faire par carte en ligne, ou sur place par carte ou en espèces. Hors de ces quartiers, le paiement se fait en ligne par carte. Les chèques ne sont pas acceptés.
- Le retrait se fait entre 16 h et 19 h lors de l'événement. Si une autre personne récupère vos achats, signalez-le lors de la commande.

Les distributions sont organisées généralement une à deux fois par mois à Cergy (Genottes et Hauts de Gency), Pontoise (Hauts de Marcouville), Vauréal (place des Marchands) et Éragny (Dix-Arpents). Le calendrier annoncé couvre mars à juillet et septembre à décembre. Consultez les dates avant de commander. Le dispositif ne propose ni viande fraîche ni produits laitiers.

Pour comparer avec une ferme, tenez compte du prix au kilo, du déplacement et de l'éventuelle cotisation: répartie sur dix commandes, celle de 35 € représente 3,50 € par commande. Ce calcul est un exemple, pas une estimation des économies réalisées.

## Trois fermes où acheter directement

**La Rivoise, à Cergy.** Au [42 chemin des Voies](https://tourisme.cergypontoise.fr/offres/la-rivoise-cergy-fr-6316744/), cette exploitation maraîchère vend fruits et légumes à la ferme. Elle propose des paniers ponctuels ou sur abonnement, à retirer lors des ventes du vendredi et du samedi. Selon la fiche de Cergy-Pontoise Tourisme, la vente est aussi ouverte le mercredi de 9 h à 12 h, le vendredi de 9 h à 12 h et de 14 h à 19 h, et le samedi de 9 h à 12 h. Certains produits complémentaires viennent d'autres exploitations, parfois hors du département: renseignez-vous sur leur origine si c'est votre critère principal.

**Les Plaisirs du Jardin, à Cergy.** Au [8 chemin des Pâtis](https://www.valdoise-tourisme.com/fiches/les-plaisirs-du-jardin/), cette exploitation cultive des fruits et légumes certifiés en agriculture biologique. Vente à la propriété et paniers sont proposés. La fiche touristique indique une ouverture le mercredi et le vendredi de 9 h 30 à 19 h, le jeudi de 16 h à 19 h et le samedi de 9 h 30 à 12 h 30.

**La Ferme des Sablons, à Génicourt.** Au [6 rue des Fossettes](https://www.lafermedessablons.com/presentation/), la boutique vend notamment pommes de terre, œufs, oignons, échalotes et produits céréaliers. Elle ouvre le mercredi de 9 h à 12 h, le vendredi de 16 h à 19 h et le samedi de 9 h à 13 h, hors jours fériés. Un distributeur automatique permet d'acheter certains produits en dehors de ces horaires, selon les stocks. Les colis de bœuf ou de veau se commandent à l'avance pour des ventes spécifiques.

**Avant de partir**, revérifiez les horaires et les produits disponibles. La vente directe ne garantit pas toujours un prix inférieur: comparez le prix au kilo, les quantités et le trajet nécessaire.

## Trouver un producteur près de chez soi

L'[annuaire de Val-d'Oise Tourisme](https://www.valdoise-tourisme.com/les-producteurs-locaux/) recense des fermes, potagers et vergers, avec des filtres et des fiches pratiques. C'est utile pour trouver une ferme plus proche de chez soi, notamment si l'on habite loin de Cergy.

Autre possibilité, la [Cueillette de Cergy](https://www.valdoise-tourisme.com/fiches/la-cueillette-de-cergy/), à Puiseux-Pontoise, permet de récolter soi-même des fruits et légumes en saison. La cueillette est annoncée de mi-mai à mi-novembre, distinctement du marché de produits locaux ouvert toute l'année: vérifiez les dates d'ouverture et les cultures disponibles avant de prévoir une visite avec les enfants.

## Trois repas faciles avec les produits d'automne et d'hiver

<!-- article-image-body:02 -->

![Bol de soupe de poireaux et pommes de terre préparée pour un repas](/images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison-body-02.webp)

*Photo: [Vegan Feast Catering](https://commons.wikimedia.org/wiki/File:Potato_Leek_Soup_(4258747258).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Plat de légumes rôtis au four avec pommes de terre, patates douces, chou-fleur et oignons](/images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison-body-01.webp)

*Photo: [HaJunkiyada](https://commons.wikimedia.org/wiki/File:Liat_Portal_for_Foodie_Disorder_-_Roasted_Orange_Cauliflower_and_Root_Vegetables.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Selon les récoltes et les stocks, un panier de novembre peut contenir courges, carottes, poireaux, choux, pommes de terre ou pommes. Voici trois façons de les utiliser sans recette compliquée:

- **Légumes rôtis au four:** coupez courge, carottes et pommes de terre en morceaux de taille proche, ajoutez huile et herbes, puis faites cuire jusqu'à ce qu'ils soient tendres. Les enfants peuvent choisir les épices et mélanger les légumes avant cuisson.
- **Soupe poireaux-pommes de terre:** faites revenir les poireaux, ajoutez les pommes de terre et de l'eau, puis laissez cuire avant de mixer. Ajustez la texture selon les goûts de la famille.
- **Poêlée de chou et pommes de terre:** faites revenir du chou émincé avec des pommes de terre déjà cuites. Un œuf acheté à la ferme peut compléter le repas.

Pour limiter le gaspillage, cuisinez d'abord les légumes les plus fragiles. Un reste de légumes rôtis peut garnir une omelette ou une quiche le lendemain. Les fanes comestibles peuvent servir en soupe lorsqu'elles sont fraîches et bien lavées; écartez les parties moisies.

Pour tester les quantités sans souscrire un abonnement de paniers ni payer une adhésion annuelle, commencez par un achat ponctuel à la ferme. Vous saurez ensuite si un panier régulier correspond vraiment aux quantités consommées à la maison.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/index.md

---
title: "Manger local dans le Val-d'Oise: paniers, fermes et repas de saison"
subtitle: Où acheter directement aux producteurs et comment cuisiner leurs produits en famille
summary: De Cergy au Vexin, découvrez des paniers, des fermes et un dispositif solidaire pour acheter local et préparer des repas simples de saison.
slug: manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison
status: published
publishedAt: 2026-11-19T00:06:54+01:00
updatedAt: null
category: cuisine
readingTime: 4
location:
  city: ""
  department: Val-d'Oise
  region: Île-de-France
topic:
  key: cuisine|val-d-oise|manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison|2026
  keywords:
    - producteurs locaux Val-d'Oise
    - panier légumes Cergy
    - vente directe ferme Val-d'Oise
    - cuisine de saison en famille
image:
  src: "/images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison.webp"
  alt: "Champ de salades à Sarcelles-Saint-Brice dans le Val-d'Oise, photographie historique de 1930"
sources:
  - title: La Récolte du Val-d'Oise, fonctionnement et distributions
    url: https://larecolte.sauvegarde-95.fr/
  - title: Département du Val-d'Oise, producteurs locaux
    url: https://www.valdoise.fr/116-producteurs-locaux.htm
  - title: Cergy-Pontoise Tourisme, La Rivoise
    url: https://tourisme.cergypontoise.fr/offres/la-rivoise-cergy-fr-6316744/
  - title: Val-d'Oise Tourisme, Les Plaisirs du Jardin
    url: https://www.valdoise-tourisme.com/fiches/les-plaisirs-du-jardin/
  - title: Ferme des Sablons, présentation et vente directe
    url: https://www.lafermedessablons.com/presentation/
  - title: Val-d'Oise Tourisme, Cueillette de Cergy
    url: https://www.valdoise-tourisme.com/fiches/la-cueillette-de-cergy/
---

Dans le Val-d'Oise, plusieurs solutions permettent d'acheter des fruits, légumes et autres produits directement auprès des producteurs. À Cergy, on peut choisir un panier maraîcher ou acheter à la ferme. Dans plusieurs quartiers de Cergy-Pontoise, un dispositif solidaire organise aussi des commandes groupées. Voici des adresses concrètes et des idées pour cuisiner les produits de saison en famille.

## La Récolte du Val-d'Oise: commander dans son quartier

[La Récolte du Val-d'Oise](https://larecolte.sauvegarde-95.fr/) travaille avec une quinzaine de producteurs locaux. Elle propose des produits alimentaires, mais aussi quelques produits d'entretien et cosmétiques, revendus sans marge sur leur prix d'achat.

Pour commander, il faut créer un compte, rejoindre le groupe correspondant à sa situation et attendre la validation de l'inscription. On choisit ensuite ses produits dans la boutique en ligne. Ce n'est donc pas un panier imposé chaque semaine.

Les distributions sont organisées lors d'événements alimentaires, généralement une à deux fois par mois, à Cergy (Genottes et Hauts de Gency), Pontoise (Hauts de Marcouville), Vauréal (place des Marchands) et Éragny (Dix-Arpents). Le calendrier annoncé couvre les périodes de mars à juillet et de septembre à décembre. Consultez les dates et les conditions d'inscription avant de commander. Le dispositif ne propose ni viande fraîche ni produits laitiers.

## Trois fermes où acheter directement

**La Rivoise, à Cergy.** Au [42 chemin des Voies](https://tourisme.cergypontoise.fr/offres/la-rivoise-cergy-fr-6316744/), cette exploitation maraîchère vend fruits et légumes à la ferme. Elle propose des paniers ponctuels ou sur abonnement, à retirer lors des ventes du vendredi et du samedi. Selon la fiche de Cergy-Pontoise Tourisme, la vente est aussi ouverte le mercredi de 9 h à 12 h, le vendredi de 9 h à 12 h et de 14 h à 19 h, et le samedi de 9 h à 12 h. Certains produits complémentaires viennent d'autres exploitations, parfois hors du département: renseignez-vous sur leur origine si c'est votre critère principal.

**Les Plaisirs du Jardin, à Cergy.** Au [8 chemin des Pâtis](https://www.valdoise-tourisme.com/fiches/les-plaisirs-du-jardin/), cette exploitation cultive des fruits et légumes certifiés en agriculture biologique. Vente à la propriété et paniers sont proposés. La fiche touristique indique une ouverture le mercredi et le vendredi de 9 h 30 à 19 h, le jeudi de 16 h à 19 h et le samedi de 9 h 30 à 12 h 30.

**La Ferme des Sablons, à Génicourt.** Au [6 rue des Fossettes](https://www.lafermedessablons.com/presentation/), la boutique vend notamment pommes de terre, œufs, oignons, échalotes et produits céréaliers. Elle ouvre le mercredi de 9 h à 12 h, le vendredi de 16 h à 19 h et le samedi de 9 h à 13 h, hors jours fériés. Un distributeur automatique permet d'acheter certains produits en dehors de ces horaires, selon les stocks. Les colis de bœuf ou de veau se commandent à l'avance pour des ventes spécifiques.

**Avant de partir**, revérifiez les horaires et les produits disponibles. La vente directe ne garantit pas toujours un prix inférieur: comparez le prix au kilo, les quantités et le trajet nécessaire.

## Trouver un producteur près de chez soi

Le [Département du Val-d'Oise](https://www.valdoise.fr/116-producteurs-locaux.htm) propose une carte interactive et un guide recensant une soixantaine de bonnes adresses. C'est utile pour trouver une ferme plus proche de chez soi, notamment si l'on habite loin de Cergy.

Autre possibilité, la [Cueillette de Cergy](https://www.valdoise-tourisme.com/fiches/la-cueillette-de-cergy/), à Puiseux-Pontoise, permet de récolter soi-même des fruits et légumes en saison. Ce n'est pas une activité ouverte toute l'année: vérifiez les dates d'ouverture et les cultures disponibles avant de prévoir une visite avec les enfants.

## Trois repas faciles avec les produits d'automne et d'hiver

<!-- article-image-body:02 -->

![Bol de soupe de poireaux et pommes de terre préparée pour un repas](/images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison-body-02.webp)

*Photo: [Vegan Feast Catering](https://commons.wikimedia.org/wiki/File:Potato_Leek_Soup_(4258747258).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Plat de légumes rôtis au four avec pommes de terre, patates douces, chou-fleur et oignons](/images/articles/2026/11/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison-body-01.webp)

*Photo: [HaJunkiyada](https://commons.wikimedia.org/wiki/File:Liat_Portal_for_Foodie_Disorder_-_Roasted_Orange_Cauliflower_and_Root_Vegetables.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Selon les récoltes et les stocks, un panier de novembre peut contenir courges, carottes, poireaux, choux, pommes de terre ou pommes. Voici trois façons de les utiliser sans recette compliquée:

- **Légumes rôtis au four:** coupez courge, carottes et pommes de terre en morceaux de taille proche, ajoutez huile et herbes, puis faites cuire jusqu'à ce qu'ils soient tendres. Les enfants peuvent choisir les épices et mélanger les légumes avant cuisson.
- **Soupe poireaux-pommes de terre:** faites revenir les poireaux, ajoutez les pommes de terre et de l'eau, puis laissez cuire avant de mixer. Ajustez la texture selon les goûts de la famille.
- **Poêlée de chou et pommes de terre:** faites revenir du chou émincé avec des pommes de terre déjà cuites. Un œuf acheté à la ferme peut compléter le repas.

Pour limiter le gaspillage, cuisinez d'abord les légumes les plus fragiles. Un reste de légumes rôtis peut garnir une omelette ou une quiche le lendemain. Les fanes comestibles peuvent servir en soupe lorsqu'elles sont fraîches et bien lavées; écartez les parties moisies.

Pour tester la formule sans engagement, commencez par un achat ponctuel. Vous saurez ensuite si un panier régulier correspond vraiment aux quantités consommées à la maison.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/cuisiner-local-en-meurthe-et-moselle-producteurs-paniers-et-idees-de-repas/ | Cuisiner local en Meurthe-et-Moselle: producteurs, paniers et idées de repas | cuisine | Meurthe-et-Moselle, Grand Est
- /articles/evenements/festival-du-cirque-du-val-d-oise-2026-en-famille-tarifs-horaires-et-conseils/ | Festival du Cirque du Val d'Oise 2026 en famille: tarifs, horaires et conseils | evenements | Domont, Val-d'Oise, Île-de-France
- /articles/vie-pratique/transports-scolaires-dans-le-val-d-oise-imagine-r-csb-ou-scol-r-en-2026-2027/ | Transports scolaires dans le Val-d’Oise: Imagine R, CSB ou Scol’R en 2026-2027 ? | vie-pratique | Cergy, Val-d'Oise, Île-de-France
- /articles/cuisine/halles-de-tours-en-famille-un-panier-d-automne-deux-repas-simples/ | Halles de Tours en famille: un panier d’automne, deux repas simples | cuisine | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/maison/donner-acheter-d-occasion-ou-reparer-dans-le-val-d-oise-cinq-adresses-utiles/ | Donner, acheter d’occasion ou réparer dans le Val-d’Oise: cinq adresses utiles | maison | Cergy, Val-d'Oise, Île-de-France
- /articles/sorties/gardiens-temps-villarceaux-famille-2026/ | Les gardiens du temps à Villarceaux: une dernière visite-jeu le 24 octobre | sorties | Chaussy, Val-d'Oise, Île-de-France
- /articles/cuisine/pommes-de-normandie-du-panier-aux-repas-de-la-semaine/ | Pommes de Normandie: du panier aux repas de la semaine | cuisine | Normandie
- /articles/cuisine/ateliers-de-cuisine-en-famille-dans-le-loir-et-cher-chocolat-patisserie-ou-legumes/ | Ateliers de cuisine en famille dans le Loir-et-Cher: chocolat, pâtisserie ou légumes ? | cuisine | Loir-et-Cher, Centre-Val de Loire
- /articles/cuisine/manger-local-dans-le-val-d-oise-paniers-fermes-et-repas-de-saison/ | Manger local dans le Val-d'Oise: paniers, fermes et repas de saison | cuisine | Val-d'Oise, Île-de-France
- /articles/voyages/rejoindre-l-aeroport-paris-cdg-en-famille-rer-b-bus-9517-ou-taxi/ | Aéroport CDG en famille: RER B, bus 9517 ou taxi en 2026? | voyages | Roissy-en-France, Val-d'Oise, Île-de-France
- /articles/activites/sherwood-parc-avec-des-enfants-quel-billet-choisir-avant-de-reserver/ | Sherwood Parc avec des enfants: quel billet choisir avant de réserver? | activites | Viarmes, Val-d'Oise, Île-de-France
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/musee-du-chocolat-a-fecamp-decouvrir-la-fabrication-du-chocolat-en-famille/ | Musée du chocolat à Fécamp: découvrir la fabrication du chocolat en famille | cuisine | Fécamp, Seine-Maritime, Normandie
- /articles/cuisine/mont-d-or-du-haut-doubs-au-four-la-recette-sans-vin/ | Mont d’Or du Haut-Doubs au four: la recette sans vin | cuisine | Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/ravioles-du-dauphine-trois-facons-de-cuisiner-cette-specialite-dromoise-en-famille/ | Ravioles du Dauphiné: trois façons de cuisiner cette spécialité drômoise en famille | cuisine | Drôme, Auvergne-Rhône-Alpes
- /articles/cuisine/pilao-mahorais-au-poulet-une-recette-familiale-de-riz-aux-epices/ | Pilao mahorais au poulet: une recette familiale de riz aux épices | cuisine | Mayotte, Mayotte
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz du Finistère: recette familiale pour 4 à 10 personnes | cuisine | Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | 2026-12-12T14:33:58.421Z
- refresh | /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | 2026-12-06T13:34:20.545Z
- opportunity | /articles/voyages/rejoindre-l-aeroport-paris-cdg-en-famille-rer-b-bus-9517-ou-taxi/ | 2026-10-15T09:28:56.552Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
