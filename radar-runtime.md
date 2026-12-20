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
title: "Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille"
subtitle: Horaires annoncés, lieux du défilé, gratuité et accès avec des enfants
summary: "À Épinal, le cortège de Saint-Nicolas est prévu samedi 5 décembre 2026: spectacle à 17 h 30, départ des chars à 18 h et feu d'artifice annoncé à 20 h. Le marché de Noël se tient du 27 novembre au 1er janvier 2027. Voici les informations utiles pour préparer la sortie en famille."
category: evenements
location:
  city: Épinal
  department: Vosges
  region: Grand Est
image:
  src: /images/articles/2026/11/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel.webp
  alt: Basilique Saint-Maurice et centre-ville d’Épinal vus depuis le parc du château, hors festivités de Saint-Nicolas.
sources:
  - title: Épinal Tourisme - Cortège de Saint-Nicolas, 5 décembre 2026
    url: https://www.tourisme-epinal.com/sejourner/agenda/cortege-de-saint-nicolas-6217331
  - title: Ville d'Épinal - Marché de Noël du 27 novembre 2026 au 1er janvier 2027
    url: https://www.epinal.fr/actualites/marche-de-noel-chalet-disponible-pour-les-commercants/
  - title: Département des Vosges - Cortège de Saint-Nicolas, gratuit
    url: https://sortir.vosges.fr/fiches/778011790-cortege-de-saint-nicolas/
eventEndsAt: 2027-01-01
topic:
  key: evenements|epinal|saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel|2026
  keywords:
    - Saint-Nicolas Épinal 2026
    - cortège Saint-Nicolas Épinal 5 décembre
    - marché de Noël Épinal 2026
slug: saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel
status: published
publishedAt: 2026-11-01T21:31:28.086Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Épinal
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/index.md
  targetSha: 455032ac319f87b6e3c9a02aadbb865ffdf90ee5
  targetUrl: /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/
  decision: Choisir quel jour et à quelle heure venir au marché de Noël d'Épinal d'ici au 3 janvier 2027, en évitant le 25 décembre et en sachant quand rencontrer le Père Noël avec les enfants
  affiliationPotential: "Hébergement existant à conserver : Mercure Épinal Centre sur Expedia.fr, suite familiale quatre personnes (lit double et deux lits simples) corroborée par la fiche Accor, 13 place Émile-Stein ; tarifs et disponibilité à vérifier à la réservation, aucun tarif affirmé"
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-29
    peakEnd: 2026-12-05
    recentStart: 2026-12-12
    recentEnd: 2026-12-18
    peakImpressions: 125
    recentImpressions: 11
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Saint-Nicolas Épinal 2026
      - cortège Saint-Nicolas Épinal 5 décembre
      - marché de Noël Épinal 2026
---

## Mission retenue
Refresh de l'article Saint-Nicolas 2026 à Épinal, recentré sur ce qui reste à vivre : le marché de Noël autour de la basilique Saint-Maurice et place des Vosges, ouvert jusqu'au dimanche 3 janvier 2027.

## Pourquoi cette mission
Le cortège du 5 décembre est passé, mais l'article le présente encore au futur et annonce le marché jusqu'au 1er janvier seulement, sans horaires d'ouverture. Le programme officiel publié depuis donne les horaires par jour, la fermeture du 25 décembre, les lundis 21 et 28 décembre ouverts, les fermetures à 18 h les 24 et 31 décembre, l'ouverture à la convenance des commerçants les 1er, 2 et 3 janvier, et les rencontres avec le Père Noël les 21, 22 et 23 décembre de 14 h à 19 h place des Quatre-Nations. C'est l'information décisive pour les familles pendant les vacances scolaires. Les candidats en chute rapide placés avant ont déjà été rafraîchis les 19 et 20 décembre, ou revérifiés sans fait nouveau (Reims, Deauville) ; ÉduConnect et Mogettes ne présentent aucune lacune datée vérifiée.

## Décision du lecteur
Savoir quel jour venir au marché d'Épinal avec des enfants d'ici au 3 janvier, à quelle heure, quels jours éviter, et quand voir le Père Noël avant le 24 décembre.

## Faits à traiter
- Corriger la fin du marché : dimanche 3 janvier 2027, et non 1er janvier ; ouverture les 1er, 2 et 3 janvier à la convenance des commerçants, donc sans garantie.
- Ajouter les horaires vérifiés : lundi fermé sauf les 21 et 28 décembre de 11 h 30 à 19 h ; mardi, mercredi, jeudi 11 h 30 à 19 h ; vendredi et samedi 11 h à 21 h, jusqu'à 23 h pour les stands alimentaires ; dimanche 11 h à 19 h ; fermeture à 18 h les jeudis 24 et 31 décembre ; marché fermé le vendredi 25 décembre.
- Ajouter le Père Noël place des Quatre-Nations les 21, 22 et 23 décembre de 14 h à 19 h, en précisant que les dates antérieures sont passées.
- Passer le cortège du 5 décembre au passé, en résumé bref, sans supprimer les informations encore vraies sur les lieux.
- Ajouter le stationnement à 1 euro le samedi 26 décembre de 14 h à 19 h aux parkings Q-Park Saint-Nicolas et Gare, selon la Ville.
- Préserver : plus de quarante commerçants autour de la basilique et place des Vosges, achats et consommations à la charge des visiteurs, lien interne vers les festivités de Nancy, hébergement Mercure existant.
- Ne pas reprendre les horaires divergents d'annuaires non officiels ; retenir uniquement ceux de VosgesMag et de Tourisme Vosges, concordants.

## Sources de départ
- VosgesMag, magazine du Département des Vosges : https://www.vosgesmag.fr/toute-la-feerie-de-la-saint-nicolas-et-de-noel-a-epinal/
- Tourisme Vosges, mêmes horaires et exceptions : https://www.tourisme.vosges.fr/en/news/all-the-magic-of-saint-nicholas-and-christmas-in-epinal/
- Ville d'Épinal, stationnement à 1 euro les samedis de décembre : https://www.epinal.fr/actualites/stationnement-a-1-e-la-ville-soutient-le-commerce-local-pendant-les-fetes/
- Épinal Tourisme, cortège du 5 décembre, déjà en source de l'article : https://www.tourisme-epinal.com/sejourner/agenda/cortege-de-saint-nicolas-6217331

## Affiliation
Conserver le lien Expedia.fr existant vers le Mercure Épinal Centre, 13 place Émile-Stein, suite familiale pour quatre personnes avec lit double et deux lits simples, corroborée par la fiche Accor de l'hôtel. Reformuler sans référence au soir du cortège : nuit sur place pendant les vacances. Aucun tarif ni disponibilité affirmés, vérification à la réservation.

## Continuations internes
- Conserver le lien vers les fêtes de Saint-Nicolas 2026 à Nancy pour les familles qui cherchent un autre défilé en Lorraine.
- L'article Mer en vue à Épinal peut prendre le relais pour une sortie en intérieur pendant les vacances, sans le redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/index.md

---
title: "Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille"
subtitle: Horaires annoncés, lieux du défilé, gratuité et accès avec des enfants
summary: "À Épinal, le cortège de Saint-Nicolas est prévu samedi 5 décembre 2026: spectacle à 17 h 30, départ des chars à 18 h et feu d'artifice annoncé à 20 h. Le marché de Noël se tient du 27 novembre au 1er janvier 2027. Voici les informations utiles pour préparer la sortie en famille."
category: evenements
location:
  city: Épinal
  department: Vosges
  region: Grand Est
image:
  src: "/images/articles/2026/11/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel.webp"
  alt: "Basilique Saint-Maurice et centre-ville d’Épinal vus depuis le parc du château, hors festivités de Saint-Nicolas."
sources:
  - title: Épinal Tourisme - Cortège de Saint-Nicolas, 5 décembre 2026
    url: https://www.tourisme-epinal.com/sejourner/agenda/cortege-de-saint-nicolas-6217331
  - title: Ville d'Épinal - Marché de Noël du 27 novembre 2026 au 1er janvier 2027
    url: https://www.epinal.fr/actualites/marche-de-noel-chalet-disponible-pour-les-commercants/
  - title: Département des Vosges - Cortège de Saint-Nicolas, gratuit
    url: https://sortir.vosges.fr/fiches/778011790-cortege-de-saint-nicolas/
eventEndsAt: 2027-01-01
topic:
  key: evenements|epinal|saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel|2026
  keywords:
    - Saint-Nicolas Épinal 2026
    - cortège Saint-Nicolas Épinal 5 décembre
    - marché de Noël Épinal 2026
slug: saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel
status: published
publishedAt: 2026-11-01T21:31:28.086Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Épinal
---

À Épinal, le **samedi 5 décembre 2026** est consacré au cortège de Saint-Nicolas, avec des chars, des fanfares et un feu d'artifice en soirée. Si vous préférez une promenade sans attendre le passage du défilé, le **marché de Noël est annoncé du 27 novembre 2026 au 1er janvier 2027 inclus** dans le centre historique.

## Défilé du samedi 5 décembre: horaires et lieux

Le programme annoncé par Épinal Tourisme prévoit trois temps forts:

- **17 h 30:** « La légende de Saint-Nicolas », spectacle des Compagnons d'Eleusis devant le beffroi de la basilique Saint-Maurice.
- **18 h:** départ du cortège **place des Vieux-Moulins**, avec une soixantaine de chars et d'ensembles musicaux annoncés.
- **20 h:** disparition de Saint-Nicolas et **feu d'artifice au pont Sadi-Carnot**.

L'office de tourisme indique expressément que les **horaires ne sont pas garantis**. Les lieux de départ et de final étant différents, le choix d'un emplacement dépend du moment que vous voulez voir. Le parcours et les mesures de circulation propres à 2026 restent à vérifier avant le déplacement.

Le cortège est annoncé **gratuit** dans l'agenda du Département des Vosges. Il n'y a donc pas de billet à acheter pour assister au défilé.

## Avec de jeunes enfants: foule, bruit et poussette

Pour voir passer les chars sans suivre tout le cortège, repérez un point d'observation sur le parcours dès que sa version définitive est publiée. Les fanfares, la foule et les détonations du feu d'artifice peuvent gêner un enfant sensible au bruit. Une poussette risque aussi d'être difficile à manœuvrer dans les passages les plus fréquentés.

Le programme consulté ne confirme ni espace de change ni aménagement spécifique pour les poussettes. Si vous venez avec un bébé, ne comptez pas sur ces équipements sans vérification préalable.

## Marché de Noël: dates et animations

<!-- article-image-body:01 -->

![Arcades et façades historiques de la place des Vosges à Épinal, photographiées en 2011, hors marché de Noël.](/images/articles/2026/11/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel-body-01.webp)

*Photo: [Ji-Elle](https://commons.wikimedia.org/wiki/File:Epinal-Place_des_Vosges_(7).jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La Ville annonce des chalets dans le **centre historique, du vendredi 27 novembre 2026 au vendredi 1er janvier 2027 inclus**, ainsi que des **animations gratuites les week-ends**. Leur programme détaillé et les horaires quotidiens d'ouverture des chalets ne sont pas encore précisés dans l'annonce municipale consultée.

Vous pouvez donc prévoir une promenade plus courte qu'une soirée de défilé, mais pas encore garantir une animation particulière à une heure donnée. Les achats et consommations aux chalets restent à votre charge. Vérifiez spécialement les ouvertures du 25 décembre et du 1er janvier avant de venir.

## Circulation, transports et retour

<!-- article-image-body:02 -->

![Façade de la gare ferroviaire d’Épinal, photographiée en 2007, pour situer l’arrivée en train.](/images/articles/2026/11/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel-body-02.webp)

*Photo: [Tietienne](https://commons.wikimedia.org/wiki/File:Gare_d%27%C3%A9pinal.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le **5 décembre**, des restrictions de circulation ou de stationnement peuvent concerner le centre-ville, mais les arrêtés et déviations applicables à l'édition 2026 ne sont pas confirmés par les annonces consultées. Les horaires et éventuelles navettes spéciales du réseau de bus doivent également être contrôlés: les dispositifs de 2025 ne sont pas automatiquement reconduits.

Si vous arrivez en train, anticipez le trajet entre la gare, votre point d'observation et le retour après le feu d'artifice. Avec des enfants, vérifiez surtout que votre moyen de transport fonctionne encore à l'heure de départ envisagée.

## Une nuit sur place après le cortège

Pour prolonger la fête sans reprendre la route tard, le [Mercure Épinal Centre sur Expedia.fr](https://www.expedia.fr/Epinal-Hotel-Mercure-Epinal-Centre.h11641.Description-Hotel), au **13 place Émile-Stein**, référence une **suite familiale pour quatre personnes** avec un lit double et deux lits simples. Vérifiez le tarif total, les conditions d'annulation et la disponibilité aux dates choisies: la présence de cette catégorie de chambre ne garantit pas qu'elle soit libre le 5 décembre.

Pour une autre fête de Saint-Nicolas en Lorraine, notre guide des [festivités 2026 à Nancy](https://www.fam-space.fr/articles/evenements/fetes-de-saint-nicolas-2026-a-nancy-en-famille-defile-dates-et-visite/) présente le défilé, les villages et les animations de cette ville.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | Saint-Nicolas 2026 à Carcassonne: campements médiévaux et marche aux flambeaux en famille | evenements | Carcassonne, Aude, Occitanie
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/mer-en-vue-a-epinal-en-famille-preparer-la-visite/ | Mer en vue ! à Épinal en famille: préparer la visite | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | Noël d’autrefois 2026 à Villeneuve-d’Ascq: dates, ateliers et accès en famille | evenements | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/evenements/fetes-de-saint-nicolas-2026-a-nancy-en-famille-defile-dates-et-visite/ | Fêtes de Saint-Nicolas 2026 à Nancy en famille: défilé, villages et animations | evenements | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël de Saint-Étienne 2026 en famille: trois places, horaires et accès | evenements | Saint-Étienne, Loire, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | Noël à Bayeux 2026 en famille: marché et Galopades | evenements | Bayeux, Calvados, Normandie
- /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | Saint-Nicolas 2026 à Épinal: cortège du 5 décembre et marché de Noël en famille | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/activites/confiserie-des-hautes-vosges-a-plainfaing-une-visite-gratuite-en-famille/ | Confiserie des Hautes Vosges à Plainfaing: une visite gratuite en famille | activites | Plainfaing, Vosges, Grand Est
- /articles/voyages/gerardmer-ou-la-bresse-ou-poser-ses-valises-avec-des-enfants-dans-les-vosges/ | Gérardmer ou La Bresse: où poser ses valises avec des enfants dans les Vosges? | voyages | Gérardmer, Vosges, Grand Est
- /articles/sorties/fraispertuis-city-en-famille-tarifs-2026-tailles-et-conseils-de-visite/ | Fraispertuis City en famille: tarifs 2026, tailles et conseils de visite | sorties | Jeanménil, Vosges, Grand Est
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/fetes-de-saint-nicolas-2026-a-nancy-en-famille-defile-dates-et-visite/ | 2026-10-19T16:47:56.278Z
- refresh | /articles/evenements/fetes-de-saint-nicolas-2026-a-nancy-en-famille-defile-dates-et-visite/ | 2026-11-28T22:28:09.191Z
- opportunity | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T18:37:09.008Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-11-14T19:29:50.155Z
- refresh | /articles/evenements/marche-de-noel-de-saint-etienne-2026-en-famille-dates-horaires-et-acces/ | 2026-12-01T04:34:37.966Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-10-30T15:36:05.374Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-14T12:29:40.480Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-29T10:31:17.436Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
