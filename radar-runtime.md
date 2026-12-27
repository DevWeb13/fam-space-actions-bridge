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
title: "Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ?"
subtitle: "Les 16 et 17 janvier: marché primé, cavage, dégustations et hébergements selon l'âge des enfants."
summary: "Préparez la Fête de la Truffe 2027 à Sarlat: horaires provisoires, marchés, animations, budget et logements adaptés aux jeunes enfants."
slug: fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter
status: published
publishedAt: 2026-11-09T02:03:08+01:00
updatedAt: 2026-12-04T06:31:34.959Z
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
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(11)/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/index.md
  targetSha: 4e818574c12d43b902c93fb3fdc90153809e84a9
  targetUrl: /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/
  decision: "Choisir comment vivre la Fête de la Truffe de Sarlat les 16 et 17 janvier 2027 en famille: demi-journée libre autour du marché, du cavage et des croustous, atelier pour apprendre à reconnaître une truffe, ou stage culinaire en petit groupe, selon l'âge des enfants et le temps sur place."
  affiliationPotential: "Conserver les deux hébergements Booking.com déjà présents et revérifier leurs fiches exactes: appartements FRANRÉAL dans le centre historique (cuisine équipée, capacité et âge minimal des enfants à reconfirmer) et hôtel de Compostelle avenue de Selves (suites familiales, lit bébé à reconfirmer). Aucune nouvelle offre sans vérification."
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-09
    peakEnd: 2026-12-15
    recentStart: 2026-12-19
    recentEnd: 2026-12-25
    peakImpressions: 335
    recentImpressions: 60
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Fête de la Truffe Sarlat 2027
      - Sarlat en famille janvier
      - truffe noire du Périgord
---

## Mission retenue
Refresh de l'article Fête de la Truffe 2027 à Sarlat (16 et 17 janvier 2027, place de la Liberté), à trois semaines de l'événement, quand les familles réservent leur week-end.

## Pourquoi cette mission
Le snapshot montre la plus forte baisse absolue hors marché de Noël qui se termine: 335 impressions sur la fenêtre pic contre 60 sur la fenêtre récente, cause non établie. L'article, rafraîchi le 4 décembre, reste au provisoire et ne mentionne pas plusieurs éléments que l'office de tourisme de Sarlat publie pour l'édition 2027: ateliers découvertes pour identifier et savoir acheter une truffe, stages culinaires en petit groupe de 15 personnes avec un grand chef, cours d'œnologie, démonstrations de cavage deux fois par jour place du Peyrou. Les autres candidats en chute rapide ont été écartés: Pass'Alsace Hiver déjà mis à jour le 26 décembre, médiathèques de Strasbourg, LAEP de l'Yonne, de Limoges et des Landes, composteur en Charente et gaufres de Dunkerque déjà complets et récents sans lacune vérifiée, festival de l'illusion de Deauville sans information nouvelle sur la durée ou l'âge.

## Décision du lecteur
Choisir entre une demi-journée libre (marché primé, cavage, croustous), un atelier d'identification de la truffe et un stage culinaire en petit groupe, selon l'âge des enfants, puis réserver un hébergement adapté.

## Faits à traiter
- Ajouter, depuis la page officielle de l'office de tourisme de Sarlat: ateliers découvertes pour identifier et savoir acheter une truffe du Périgord; stages culinaires en petit groupe de 15 personnes; cours d'œnologie (public adulte, à présenter comme tel); cavage deux fois par jour place du Peyrou, sans inventer les heures.
- Ne pas inventer le programme détaillé: au 27 décembre 2026, les horaires définitifs des animations, les tarifs des stages et du dîner prestige du samedi soir au Centre culturel (trois chefs étoilés, réservation obligatoire) ne sont pas publiés sur les sources officielles consultées. Garder le cadrage provisoire existant (10 h à 19 h annoncés à titre provisoire) et le renvoi à l'office de tourisme au 05 53 31 45 45. Ne pas reprendre les prix de 2026 comme prix 2027.
- Préserver tout l'existant encore vrai: marché de détail du samedi 9 h à 12 h rue Fénelon et marché de gros du mercredi réservé aux professionnels, croustous, conseils d'achat et de conservation, recettes, poussette et ruelles pavées, maillage vers Sarlat sans voiture.
- Revérifier les deux hébergements Booking.com déjà présents selon la procédure du runtime (fiche exacte, repli recherche web si blocage, sans retirer un hébergement pertinent pour un simple refus d'accès): FRANRÉAL centre historique, cuisine équipée, capacité quatre personnes et âge minimal de 4 ans sans lit bébé à reconfirmer; hôtel de Compostelle, 66 avenue de Selves, suites familiales quatre ou six personnes et lit bébé à reconfirmer. Disponibilités et conditions d'annulation en formulation conditionnelle si non établies par une consultation actuelle.

## Sources de départ
- Office de tourisme de Sarlat, Fête de la Truffe: https://www.sarlat-tourisme.com/je-decouvre-sarlat-et-le-perigord/les-grands-evenements-de-sarlat-des-animations-toute-lannee/fete-de-la-truffe-a-sarlat-et-academie-culinaire-du-foie-gras/
- Dordogne Périgord Tourisme, fiche 2027: https://www.dordogne-perigord-tourisme.fr/offres/fete-de-la-truffe-sarlat-la-caneda-sarlat-la-caneda-fr-3397010/
- Dordogne Périgord Tourisme, marchés aux truffes: https://www.dordogne-perigord-tourisme.fr/preparer-son-sejour/agenda-des-animations/a-ne-pas-manquer/marches-aux-truffes/
- Les produits de Nouvelle-Aquitaine, horaires provisoires: https://www.produits-de-nouvelle-aquitaine.fr/rendez-vous-gourmand/fete-de-la-truffe-a-sarlat/

## Affiliation
Offres existantes à conserver: les deux liens Booking.com de la section hébergement, revérifiés comme ci-dessus. Aucun lien de réservation officiel concurrent dans le corps. Pas d'autre piste vérifiée à ce stade.

## Continuations internes
- Le guide Sarlat sans voiture prend le relais sur l'arrivée en train et les déplacements à pied: ne pas le redévelopper.
- Si le programme détaillé 2027 paraît début janvier, il justifiera une relecture ciblée des horaires et tarifs, sans réécrire le reste.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(11)/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/index.md

---
title: "Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ?"
subtitle: "Les 16 et 17 janvier: marché primé, cavage, dégustations et hébergements selon l'âge des enfants."
summary: "Préparez la Fête de la Truffe 2027 à Sarlat: horaires provisoires, marchés, animations, budget et logements adaptés aux jeunes enfants."
slug: fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter
status: published
publishedAt: 2026-11-09T02:03:08+01:00
updatedAt: 2026-12-04T06:31:34.959Z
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
---

<!-- article-image-credit -->
*Photo: [Benjamin Smith](https://commons.wikimedia.org/wiki/File:Sarlat-la-Can%C3%A9da_-_Place_de_la_Libert%C3%A9_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les **samedi 16 et dimanche 17 janvier 2027**, Sarlat-la-Canéda, en Dordogne, célèbre la truffe noire du Périgord. Pour une première découverte avec des enfants, une demi-journée autour du marché primé, des dégustations et des démonstrations suffit, sans devoir réserver un repas gastronomique.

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

Avec un bébé ou un enfant de moins de 4 ans, privilégiez plutôt [l'hôtel de Compostelle sur Booking.com](https://www.booking.com/hotel/fr/de-compostelle-sarlat.fr.html), avenue de Selves, près du centre historique. L'établissement propose des suites adaptées aux jeunes enfants, pour quatre ou six personnes selon la configuration. Vérifiez les conditions de lit bébé, la capacité exacte, le prix, l'ouverture et les disponibilités pour votre séjour de janvier avant de réserver.

Pour préparer votre arrivée en train et les déplacements à pied, consultez notre guide [Sarlat sans voiture avec des enfants](/articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/l-ours-et-la-louve-a-sarlat-faut-il-reserver-pour-ce-spectacle-gratuit-des-3-ans/ | L'Ours et la Louve à Sarlat: faut-il réserver pour ce spectacle gratuit dès 3 ans? | evenements | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/ | Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ? | evenements | Menton, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: illuminations et fête foraine en famille jusqu'au 6 janvier | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/cuisine/chartres-en-famille-quelles-specialites-gourmandes-gouter-et-ou-les-trouver/ | Chartres en famille: quelles spécialités gourmandes goûter et où les trouver ? | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | Fête de la Truffe 2027 à Sarlat en famille: que faire et que goûter ? | cuisine | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-beynac-en-famille-gratuit-avant-10-ans-mais-pas-sans-monter/ | Château de Beynac en famille: gratuit avant 10 ans, mais pas sans monter | sorties | Beynac-et-Cazenac, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/gouffre-de-proumeyssac-avec-des-enfants-visite-classique-ou-descente-en-nacelle/ | Gouffre de Proumeyssac avec des enfants: visite classique ou descente en nacelle ? | sorties | Audrix, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: où jouer et échanger ensemble? | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/maison/fissures-et-secheresse-en-dordogne-proteger-sa-maison-et-demander-l-aide-argile/ | Fissures et sécheresse en Dordogne: protéger sa maison et demander l’aide argile | maison | Dordogne, Nouvelle-Aquitaine
- /articles/vie-pratique/perigueux-en-famille-ou-se-garer-pour-visiter-le-centre/ | Périgueux en famille: où se garer pour visiter le centre ? | vie-pratique | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/activites/chateau-de-biron-avec-des-enfants-tarifs-et-conseils-pour-la-visite/ | Château de Biron avec des enfants: tarifs et conseils pour la visite | activites | Biron, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-castelnaud-avec-des-enfants-est-ce-une-bonne-sortie-selon-leur-age/ | Château de Castelnaud avec des enfants: est-ce une bonne sortie selon leur âge? | sorties | Castelnaud-la-Chapelle, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/cuisine/confiserie-du-tech-a-cabestany-en-famille-voir-naitre-rousquilles-tourons-et-chocolats/ | Confiserie du Tech à Cabestany en famille: voir naître rousquilles, tourons et chocolats | cuisine | Cabestany, Pyrénées-Orientales, Occitanie
- /articles/cuisine/atelier-chocolat-a-arras-en-famille-deguster-ou-fabriquer-sa-tablette-aux-douceurs-de-louis/ | Atelier chocolat à Arras en famille: déguster ou fabriquer sa tablette aux Douceurs de Louis ? | cuisine | Arras, Pas-de-Calais, Hauts-de-France
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-25T07:23:03.209Z
- refresh | /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | 2026-12-14T12:29:47.911Z
- refresh | /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | 2026-12-10T15:31:02.072Z
- refresh | /articles/cuisine/fete-de-la-truffe-2027-a-sarlat-en-famille-que-faire-et-que-gouter/ | 2026-12-04T06:31:35.038Z
- opportunity | /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | 2026-10-25T07:29:47.050Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
