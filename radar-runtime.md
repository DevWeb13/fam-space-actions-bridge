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

## Candidat validé de la phase précédente

---
title: "Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ?"
subtitle: "Les 16 et 17 janvier: marché primé, cavage, dégustations et hébergements selon l'âge des enfants."
summary: "Préparez la Fête de la Truffe 2027 à Sarlat: horaires provisoires, marchés, animations, budget et logements adaptés aux jeunes enfants."
slug: fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter
status: published
publishedAt: 2026-11-09T02:03:08+01:00
updatedAt: null
eventEndsAt: 2027-01-17
category: cuisine
readingTime: 4
location:
  city: Sarlat-la-Canéda
  department: Dordogne
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|sarlat-la-caneda|fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter|2026
  keywords:
    - Fête de la Truffe Sarlat 2027
    - Sarlat en famille janvier
    - truffe noire du Périgord
image:
  src: /images/articles/2026/11/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter.webp
  alt: Place de la Liberté dans le centre historique de Sarlat-la-Canéda, lieu de la Fête de la Truffe
sources:
  - title: "Office de tourisme de Sarlat: Fête de la Truffe"
    url: https://www.sarlat-tourisme.com/je-decouvre-sarlat-et-le-perigord/les-grands-evenements-de-sarlat-des-animations-toute-lannee/fete-de-la-truffe-a-sarlat-et-academie-culinaire-du-foie-gras/
  - title: "Dordogne Périgord Tourisme: Fête de la Truffe 2027"
    url: https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/
  - title: "Dordogne Périgord Tourisme: marchés aux truffes"
    url: https://www.dordogne-perigord-tourisme.fr/preparer-son-sejour/agenda-des-animations/a-ne-pas-manquer/marches-aux-truffes/
  - title: "Les produits de Nouvelle-Aquitaine: horaires provisoires de la fête"
    url: https://www.produits-de-nouvelle-aquitaine.fr/rendez-vous-gourmand/fete-de-la-truffe-a-sarlat/
  - title: "Hôtel Le Compostelle: chambres et suites familiales"
    url: https://www.hotel-compostelle-sarlat.com/fr/chambres
affiliate:
  enabled: true
  type: travel
  destination: Sarlat-la-Canéda
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/index.md
  targetSha: defdb7c8fa02530b90ee7025756e019c40888fc8
  targetUrl: /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/
  decision: Organiser une demi-journée gourmande avec les enfants, distinguer les animations confirmées des horaires encore inconnus et choisir un hébergement compatible avec leur âge.
  affiliationPotential: "Booking.com FRANRÉAL vérifié : deux appartements pour quatre personnes, mais enfants acceptés seulement dès 4 ans ; corriger cette omission et chercher une alternative pour les plus petits."
  gsc:
    retrievedAt: 2026-12-03T10:45:23.799Z
    dataThrough: 2026-12-01
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-10
    peakEnd: 2026-11-16
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 127
    recentImpressions: 77
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.182
    focusQueries:
      - fete de la truffe sarlat 2027
      - marché de la truffe sarlat 2027
      - fete de la truffe 2027 sarlat
      - fête de la truffe sarlat 2026
      - la truff hivernale 2027
---

<!-- article-image-credit -->
*Photo: [Benjamin Smith](https://commons.wikimedia.org/wiki/File:Sarlat-la-Can%C3%A9da_-_Place_de_la_Libert%C3%A9_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les **samedi 16 et dimanche 17 janvier 2027**, Sarlat-la-Canéda célèbre la truffe noire du Périgord. Pour une première découverte avec des enfants, une demi-journée autour du marché primé, des dégustations et des démonstrations suffit, sans devoir réserver un repas gastronomique.

Le rendez-vous principal est **place de la Liberté**. Les [horaires annoncés par Les produits de Nouvelle-Aquitaine](https://www.produits-de-nouvelle-aquitaine.fr/rendez-vous-gourmand/fete-de-la-truffe-a-sarlat/) sont de **10h à 19h les deux jours**, à titre provisoire.

## Que découvrir avec les enfants ?

<!-- article-image-body:01 -->

![Panier de truffes noires Tuber melanosporum photographié en 2011](/images/articles/2026/11/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter-body-01.webp)

*Photo: [Véronique PAGNIER](https://commons.wikimedia.org/wiki/File:Panier_de_truffes.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Rencontrer les producteurs.** Au marché primé, les enfants peuvent découvrir le parfum et la forme irrégulière de la truffe noire (*Tuber melanosporum*), un champignon qui pousse sous terre en association avec les racines de certains arbres. Posez des questions aux producteurs sans obligation d'achat et demandez leur permission avant de toucher une truffe.

**Observer les chiens truffiers.** Le cavage consiste à rechercher les truffes enfouies dans le sol. L'[office de tourisme de Sarlat](https://www.sarlat-tourisme.com/je-decouvre-sarlat-et-le-perigord/les-grands-evenements-de-sarlat-des-animations-toute-lannee/fete-de-la-truffe-a-sarlat-et-academie-culinaire-du-foie-gras/) situe habituellement les démonstrations place du Peyrou. C'est une animation particulièrement intéressante pour les jeunes enfants, mais les heures précises de janvier 2027 restent à confirmer.

**Goûter les croustous.** Ces petites bouchées, notamment à base de truffe et de foie gras, sont annoncées pour 2027. Elles permettent de découvrir les spécialités locales sans acheter une truffe entière. Leur composition, leur prix et leur disponibilité peuvent varier.

**Observer les cuisiniers.** Les démonstrations de chefs se prêtent à une découverte spontanée selon le programme. Pour les stages culinaires, prévoyez davantage de temps et vérifiez les modalités d'inscription, les places et l'âge minimum accepté avant d'inscrire un enfant.

## Quel marché choisir le samedi matin ?

En plus du marché primé de la fête, le [calendrier des marchés aux truffes de Dordogne](https://www.dordogne-perigord-tourisme.fr/preparer-son-sejour/agenda-des-animations/a-ne-pas-manquer/marches-aux-truffes/) distingue deux rendez-vous habituels à Sarlat:

- Le marché de détail, le samedi de **9h à 12h**, rue Fénelon, face à la mairie, de décembre à mi-mars. Vérifiez son organisation particulière pendant la fête.
- Le marché de gros, le mercredi à partir de **14h30**, place de la Liberté, réservé aux professionnels.

Avec les enfants, privilégiez le marché primé de la fête et une démonstration de cavage selon les horaires définitifs. Gardez du temps pour les dégustations et les pauses.

## Quel budget prévoir et faut-il réserver ?

La [fiche de l'édition 2027](https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/) annonce un dîner prestige préparé par **trois chefs étoilés du Périgord**, le samedi soir au Centre culturel, sur réservation obligatoire.

Ce dîner est facultatif. Pour maîtriser votre budget, distinguez les achats et dégustations des stages culinaires et du repas gastronomique. Les tarifs détaillés, les horaires définitifs des animations et les conditions d'accueil des mineurs ne sont pas encore confirmés dans les informations consultées. Renseignez-vous auprès de l'office de tourisme au **05 53 31 45 45** avant de réserver. N'utilisez pas les prix de 2026 pour calculer votre budget 2027.

Les ruelles du centre ancien sont pavées. Avec une poussette, anticipez les passages étroits et l'affluence près des stands. Les sources ne garantissent pas un parcours intégralement accessible. Prévoyez des vêtements chauds et une solution de repli en cas de pluie.

## Acheter une truffe sans se tromper

La truffe fraîche se vend selon son poids, sa qualité et sa maturité. Demandez l'espèce, l'origine, le prix et les conseils de conservation. Pour un produit « à la truffe », regardez la liste des ingrédients et la quantité réelle de truffe: une partie du parfum peut provenir d'arômes.

Demandez au producteur comment conserver votre achat au froid et utilisez-le rapidement.

## Trois recettes faciles à essayer à la maison

**Œufs brouillés à la truffe.** Faites cuire les œufs doucement et ajoutez un peu de truffe râpée hors du feu pour conserver son parfum.

**Purée de pommes de terre.** Incorporez du beurre et quelques copeaux de truffe à une purée chaude, sans multiplier les épices.

**Pâtes au beurre.** Mélangez les pâtes chaudes avec une noisette de beurre et terminez par une petite quantité de truffe fraîche.

Les enfants peuvent sentir les ingrédients et comparer les parfums. Un adulte garde la main sur la râpe, les couteaux et les préparations chaudes.

## Où dormir selon l'âge des enfants ?

Les [appartements FRANRÉAL sur Booking.com](https://www.booking.com/hotel/fr/franreal-appartements.fr.html), dans le centre historique, disposent d'une cuisine équipée. L'appartement avec vue sur la ville et l'appartement supérieur accueillent chacun jusqu'à quatre personnes. **Attention: les enfants doivent avoir au moins 4 ans et aucun lit bébé ou d'appoint n'est proposé.** Vérifiez également les conditions d'accès.

Avec un bébé ou un enfant de moins de 4 ans, privilégiez plutôt [l'hôtel de Compostelle sur Booking.com](https://www.booking.com/hotel/fr/de-compostelle-sarlat.fr.html), avenue de Selves, près du centre historique. Il propose des suites familiales et accepte les enfants de tous âges. Un lit bébé gratuit est annoncé sur demande de 0 à 3 ans selon la chambre choisie; les enfants dès 4 ans sont facturés comme des adultes selon les conditions affichées. Vérifiez la capacité exacte, le prix, l'ouverture et les disponibilités pour votre séjour de janvier avant de réserver.

Pour préparer votre arrivée en train et les déplacements à pied, consultez notre guide [Sarlat sans voiture avec des enfants](/articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/index.md

---
title: "Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ?"
subtitle: "Marché, dégustations et cuisine: préparer une découverte gourmande avec les enfants les 16 et 17 janvier."
summary: La Fête de la Truffe se tient à Sarlat les 16 et 17 janvier 2027. Animations, dégustations, ateliers et conseils pour une sortie en famille.
slug: fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter
status: published
publishedAt: 2026-11-09T02:03:08+01:00
updatedAt: null
eventEndsAt: 2027-01-17
category: cuisine
readingTime: 4
location:
  city: Sarlat-la-Canéda
  department: Dordogne
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|sarlat-la-caneda|fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter|2026
  keywords:
    - Fête de la Truffe Sarlat 2027
    - Sarlat en famille janvier
    - truffe noire du Périgord
image:
  src: "/images/articles/2026/11/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter.webp"
  alt: "Place de la Liberté dans le centre historique de Sarlat-la-Canéda, lieu de la Fête de la Truffe"
sources:
  - title: "Office de tourisme de Sarlat: Fête de la Truffe"
    url: https://www.sarlat-tourisme.com/je-decouvre-sarlat-et-le-perigord/les-grands-evenements-de-sarlat-des-animations-toute-lannee/fete-de-la-truffe-a-sarlat-et-academie-culinaire-du-foie-gras/
  - title: "Dordogne Périgord Tourisme: Fête de la Truffe 2027"
    url: https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/
  - title: "Dordogne Périgord Tourisme: marchés aux truffes"
    url: https://www.dordogne-perigord-tourisme.fr/preparer-son-sejour/agenda-des-animations/a-ne-pas-manquer/marches-aux-truffes/
affiliate:
  enabled: true
  type: travel
  destination: Sarlat-la-Canéda
---
<!-- article-image-credit -->
*Photo: [Benjamin Smith](https://commons.wikimedia.org/wiki/File:Sarlat-la-Can%C3%A9da_-_Place_de_la_Libert%C3%A9_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les **samedi 16 et dimanche 17 janvier 2027**, Sarlat-la-Canéda, en Dordogne, célèbre la truffe noire du Périgord. Entre les étals des producteurs, les bouchées à goûter et les démonstrations de cuisine, les enfants peuvent découvrir ce champignon mystérieux sans qu'il soit nécessaire de s'offrir un repas gastronomique.

La [fiche de la Fête de la Truffe 2027](https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/) confirme les dates et le rendez-vous place de la Liberté. **Les horaires détaillés, les tarifs des stages et les conditions d'admission des enfants restent à vérifier auprès de l'organisateur avant toute réservation.**

## Que découvrir avec les enfants ?

<!-- article-image-body:01 -->

![Panier de truffes noires Tuber melanosporum photographié en 2011](/images/articles/2026/11/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter-body-01.webp)

*Photo: [Véronique PAGNIER](https://commons.wikimedia.org/wiki/File:Panier_de_truffes.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Rencontrer les producteurs.** Au marché, les enfants découvrent la forme irrégulière et le parfum de la truffe noire (*Tuber melanosporum*), qui se développe sous terre en association avec les racines de certains arbres. On peut poser des questions aux vendeurs et observer les produits sans obligation d'achat. Demandez la permission avant de toucher une truffe.

**Goûter les croustous.** Ces petites bouchées, notamment à base de truffe et de foie gras, figurent dans la [présentation de l'événement 2027](https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/). Elles permettent de découvrir les saveurs locales sans acheter une truffe entière. Leur composition, leur prix et leur disponibilité peuvent varier.

**Observer les cuisiniers.** Des démonstrations de chefs et des stages culinaires sont annoncés. Une démonstration se prête à une visite spontanée, tandis qu'un stage nécessite de vérifier les places, les horaires et les modalités de réservation. La fiche 2027 ne précise pas l'âge minimum des participants: renseignez-vous avant d'inscrire un enfant.

**Découvrir le cavage, si une démonstration est programmée.** Le cavage consiste à chercher des truffes dans le sol, souvent avec l'aide d'un chien dressé. L'[office de tourisme de Sarlat](https://www.sarlat-tourisme.com/je-decouvre-sarlat-et-le-perigord/les-grands-evenements-de-sarlat-des-animations-toute-lannee/fete-de-la-truffe-a-sarlat-et-academie-culinaire-du-foie-gras/) présente cette activité parmi les animations de la fête. Ne considérez toutefois pas les horaires des éditions précédentes comme acquis pour 2027.

## Organiser une visite en famille

Pour une première découverte, une demi-journée peut suffire: parcourir le marché, échanger avec les producteurs, goûter une bouchée et assister à une animation selon le programme du jour. Les familles qui souhaitent participer à un stage de cuisine devront prévoir davantage de temps et réserver si nécessaire.

Les ruelles du centre ancien sont pavées. Avec une poussette, anticipez les passages étroits et l'affluence près des stands; les sources consultées ne garantissent pas un parcours intégralement accessible. En janvier, prévoyez des vêtements chauds et une solution de repli en cas de pluie.

## Quel budget prévoir ?

Aucun tarif général fiable pour les activités de l'édition 2027 ne permet encore de calculer un budget familial précis. Séparez les dépenses éventuelles de dégustation et d'achat de truffe de celles d'un stage culinaire ou du dîner gastronomique.

La fiche 2027 annonce notamment un **menu prestige le samedi soir au Centre culturel, sur réservation obligatoire**. Ce dîner n'est pas indispensable pour profiter des découvertes proposées en journée. Avant de vous déplacer, vérifiez les horaires, les tarifs et l'accueil des mineurs auprès de l'office de tourisme de Sarlat au **05 53 31 45 45**. Ne vous fiez pas aux prix de 2026 pour réserver en 2027.

## Acheter une truffe sans se tromper

La truffe fraîche se vend selon son poids, sa qualité et sa maturité. Demandez l'espèce, l'origine, le prix et les conseils de conservation. Dans un produit « à la truffe », regardez la liste des ingrédients et la quantité réelle de truffe: une partie du parfum peut provenir d'arômes.

Attention à ne pas confondre la fête avec les marchés habituels. La [présentation des marchés aux truffes de Dordogne](https://www.dordogne-perigord-tourisme.fr/preparer-son-sejour/agenda-des-animations/a-ne-pas-manquer/marches-aux-truffes/) distingue le marché de gros de Sarlat, destiné aux professionnels le mercredi, du marché de détail du samedi matin rue Fénelon.

Pour une truffe fraîche achetée sur place, demandez au producteur comment la conserver au froid et utilisez-la rapidement.

## Trois recettes faciles à essayer à la maison

**Œufs brouillés à la truffe.** Faites cuire les œufs doucement et ajoutez un peu de truffe râpée hors du feu pour conserver son parfum.

**Purée de pommes de terre.** Incorporez du beurre et quelques copeaux de truffe à une purée chaude, sans multiplier les épices.

**Pâtes au beurre.** Mélangez les pâtes chaudes avec une noisette de beurre et terminez par une petite quantité de truffe fraîche.

Les enfants peuvent sentir les ingrédients et comparer les parfums. Un adulte garde la main sur la râpe, les couteaux et les préparations chaudes.

## Rester une nuit au cœur de Sarlat

Pour découvrir la fête sur deux jours, les [appartements FRANRÉAL sur Booking.com](https://www.booking.com/hotel/fr/franreal-appartements.fr.html) sont situés dans le centre de Sarlat et disposent d'une kitchenette. Certains logements peuvent accueillir quatre personnes, mais il faut sélectionner l'appartement adapté à la composition de la famille. **Les prix et les disponibilités des 16 et 17 janvier 2027 ne sont pas garantis.** Vérifiez aussi les conditions d'accès, notamment avec une poussette.

Si vous arrivez sans voiture, le guide Fam Space [Sarlat sans voiture avec des enfants](https://www.fam-space.fr/articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/) aide à préparer le trajet et les déplacements sur place.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/ | Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ? | evenements | Menton, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/chartres-en-famille-quelles-specialites-gourmandes-gouter-et-ou-les-trouver/ | Chartres en famille: quelles spécialités gourmandes goûter et où les trouver ? | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/maison/fissures-et-secheresse-en-dordogne-proteger-sa-maison-et-demander-l-aide-argile/ | Fissures et sécheresse en Dordogne: protéger sa maison et demander l’aide argile | maison | Dordogne, Nouvelle-Aquitaine
- /articles/vie-pratique/perigueux-en-famille-ou-se-garer-pour-visiter-le-centre/ | Périgueux en famille: où se garer pour visiter le centre ? | vie-pratique | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/activites/chateau-de-biron-avec-des-enfants-tarifs-et-conseils-pour-la-visite/ | Château de Biron avec des enfants: tarifs et conseils pour la visite | activites | Biron, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-castelnaud-avec-des-enfants-est-ce-une-bonne-sortie-selon-leur-age/ | Château de Castelnaud avec des enfants: est-ce une bonne sortie selon leur âge? | sorties | Castelnaud-la-Chapelle, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/pass-aventure-2026-en-dordogne-le-carnet-a-1-qui-peut-reduire-vos-sorties-en-famille/ | Pass'Aventure 2026 en Dordogne: le carnet à 1 € qui peut réduire vos sorties en famille | bons-plans | Terrasson-Lavilledieu, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/lascaux-en-famille-quel-billet-choisir-et-quel-budget-prevoir-en-2026/ | Lascaux en famille: quel billet choisir et quel budget prévoir en 2026 | voyages | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/cuisine/ficelle-picarde-la-recette-familiale-des-crepes-gratinees-d-amiens/ | Ficelle picarde: la recette familiale des crêpes gratinées d'Amiens | cuisine | Amiens, Somme, Hauts-de-France
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/cuisine/ravioles-du-dauphine-trois-repas-simples-en-famille/ | Ravioles du Dauphiné: trois repas simples en famille | cuisine | Auvergne-Rhône-Alpes

### Historique Radar lié

- opportunity | /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | 2026-10-25T07:29:47.050Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
