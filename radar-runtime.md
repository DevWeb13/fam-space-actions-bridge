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
title: "Garbure landaise: la recette familiale traditionnelle"
subtitle: Une grande marmite de légumes, haricots et confit de canard à préparer sans se presser
summary: Découvrez comment préparer une garbure landaise familiale avec légumes, haricots blancs, jambon et confit de canard, selon la recette locale.
slug: garbure-landaise-la-recette-familiale-traditionnelle
status: published
publishedAt: 2026-08-14T06:00:52+02:00
updatedAt: 2026-09-02T20:29:17+02:00
category: cuisine
readingTime: 5
image:
  src: /images/articles/2026/08/garbure-landaise-la-recette-familiale-traditionnelle.webp
  alt: Garbure landaise aux légumes, haricots blancs et confit de canard dans une grande marmite
location:
  city: Mont-de-Marsan
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|mont-de-marsan|garbure-landaise-la-recette-familiale-traditionnelle|2026
  keywords:
    - garbure landaise recette
    - cuisine traditionnelle Landes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/cuisine/(2026)/(08)/garbure-landaise-la-recette-familiale-traditionnelle/index.md
  targetSha: c9356b3dffdebde95a8c932bf8cb9c97b0b06b54
  targetUrl: /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/
  decision: Savoir pour combien de personnes la marmite est prévue, adapter les quantités à sa famille et organiser trempage, cuisson et restes sans se tromper
  affiliationPotential: "Aucune affiliation naturelle: recette à préparer à la maison, sans achat ni réservation liés au sujet"
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-09
    peakEnd: 2026-12-15
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 221
    recentImpressions: 63
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - garbure landaise recette
      - cuisine traditionnelle Landes
---

## Mission retenue
Refresh de la garbure landaise familiale traditionnelle, recette de Tourisme Landes déjà publiée, en gardant sa base légumes, haricots blancs, jambon de Bayonne et confit de canard ajouté en fin de cuisson.

## Pourquoi cette mission
Le snapshot du jour signale une baisse d'impressions (221 sur le pic de sept jours, 63 sur les sept derniers jours consolidés), cause non établie. La lacune indépendante est concrète: l'article donne les ingrédients d'une « grande marmite » sans jamais dire pour combien de personnes, alors que la recette de référence sert une demi-cuisse de confit, un manchon et un morceau de jambon par assiette, soit six personnes avec 3 cuisses et 6 manchons. Une famille ne peut donc ni doser ni adapter les quantités. Les autres candidats du passage n'offraient pas d'amélioration aussi nette: programme détaillé de la Fête de la Truffe 2027 toujours non publié par les offices de tourisme, articles récents d'Avignon, de Fécamp, de l'Yonne et de Deauville déjà à jour sur leurs faits datés.

## Décision du lecteur
Le lecteur doit pouvoir décider si la marmite convient à sa famille, réduire ou garder les quantités en connaissance de cause, prévoir le trempage des haricots secs la veille, et conserver les restes en sécurité.

## Faits à traiter
- Annoncer six personnes, déduit du service officiel: une demi-cuisse, un manchon et un morceau de jambon par assiette. Préciser ce service au lieu du vague « un morceau de confit ».
- Donner l'adaptation pour une famille plus petite (par exemple la moitié pour trois personnes) en gardant les proportions de légumes, d'eau et de garniture, sans inventer une autre recette.
- Préciser le trempage des haricots blancs secs: une nuit, 8 à 12 heures dans un grand volume d'eau froide, eau de trempage jetée et rinçage avant cuisson. L'article actuel dit seulement de les faire tremper.
- Ajouter la congélation des restes selon le ministère de l'Agriculture: éviter en principe, sinon petites portions peu épaisses et étanches, étiquetées avec la date, le plus près possible de la préparation, jamais après plusieurs jours au réfrigérateur, décongélation au réfrigérateur ou par cuisson directe, jamais recongeler.
- Reprendre le conseil de la recette de référence: plat complet, seulement une entrée légère ou une salade et un fromage autour.
- Préserver tout le reste, déjà juste: ingrédients, revenir 10 minutes, 3 à 4 litres d'eau, frémissement environ 2 heures prolongeable, confit ajouté pour les 15 dernières minutes, salage prudent, participation des enfants aux étapes froides, refroidissement des restes en moins de 2 heures et consommation sous 48 heures au réfrigérateur.

## Sources de départ
- Tourisme Landes, recette de la garbure landaise (ingrédients, service par assiette, conseil d'accompagnement): https://www.tourismelandes.com/recette-de-la-garbure-landaise/
- Ministère de l'Agriculture, cuisiner fait maison et conservation des restes, congélation comprise: https://agriculture.gouv.fr/cuisiner-fait-maison-comment-eviter-les-intoxications-alimentaires
- Ministère de l'Agriculture, les bonnes pratiques de la congélation: https://agriculture.gouv.fr/les-bonnes-pratiques-de-la-congelation

## Affiliation
Aucune affiliation naturelle. Ne pas forcer d'hébergement ni de produit: c'est une recette maison.

## Continuations internes
- La garbure béarnaise déjà publiée prend le relais sur la variante béarnaise pour six personnes: ne pas la redévelopper ici, un lien interne suffit si utile.
- Ne pas transformer l'article en comparatif des garbures du Sud-Ouest: garder l'angle landais, jambon de Bayonne et manchons de confit.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/cuisine/(2026)/(08)/garbure-landaise-la-recette-familiale-traditionnelle/index.md

---
title: "Garbure landaise: la recette familiale traditionnelle"
subtitle: Une grande marmite de légumes, haricots et confit de canard à préparer sans se presser
summary: Découvrez comment préparer une garbure landaise familiale avec légumes, haricots blancs, jambon et confit de canard, selon la recette locale.
slug: garbure-landaise-la-recette-familiale-traditionnelle
status: published
publishedAt: 2026-08-14T06:00:52+02:00
updatedAt: 2026-09-02T20:29:17+02:00
category: cuisine
readingTime: 5
image:
  src: "/images/articles/2026/08/garbure-landaise-la-recette-familiale-traditionnelle.webp"
  alt: "Garbure landaise aux légumes, haricots blancs et confit de canard dans une grande marmite"
location:
  city: Mont-de-Marsan
  department: Landes
  region: Nouvelle-Aquitaine
topic:
  key: cuisine|mont-de-marsan|garbure-landaise-la-recette-familiale-traditionnelle|2026
  keywords:
    - garbure landaise recette
    - cuisine traditionnelle Landes
---

La garbure landaise est l'un de ces plats qui résument bien une cuisine familiale: une grande marmite, beaucoup de légumes, des haricots blancs et du confit de canard ajouté en fin de cuisson. Elle demande du temps, mais très peu de gestes compliqués.

La [recette traditionnelle publiée par Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/) rappelle qu'il n'existe pas une seule garbure figée. Les versions changent selon les foyers et les saisons. La base reste une soupe très généreuse, suffisamment complète pour constituer le plat principal du repas.

## Les ingrédients pour une grande marmite

Pour rester proche de cette recette landaise, prévoyez:

- 3 poireaux;
- 1 oignon;
- 3 gousses d'ail;
- 1 chou vert, ou à défaut un chou blanc;
- 3 grosses carottes;
- 1 navet;
- 6 pommes de terre, de préférence adaptées à la purée;
- 200 g de haricots blancs, frais ou secs;
- 2 branches de céleri;
- 2 branches de persil;
- 4 cuillères à soupe de graisse de canard ou d'huile;
- du sel et un peu de piment en poudre.

Pour la garniture carnée, la recette de référence utilise 3 cuisses de confit de canard, 6 manchons de confit et un talon de jambon de Bayonne avec sa couenne, ou une belle tranche épaisse.

Si vous utilisez des haricots blancs secs, pensez à les faire tremper dans de l'eau froide avant la cuisson. C'est le seul point qui demande réellement d'anticiper avant de commencer la recette.

## Préparer la base de légumes

Commencez par faire fondre doucement les cuisses et les manchons de confit dans une sauteuse. Réservez la viande et récupérez la graisse si vous souhaitez l'utiliser pour la soupe.

Nettoyez ensuite tous les légumes. Émincez les poireaux, l'oignon et l'ail. Faites-les revenir doucement environ 10 minutes dans la graisse de canard ou dans l'huile, en remuant régulièrement pour éviter qu'ils colorent trop.

Pendant ce temps, coupez le chou, les carottes, le navet et les pommes de terre en morceaux assez généreux. La garbure n'a pas besoin d'une découpe très fine: les légumes doivent pouvoir cuire longtemps sans disparaître complètement dès le début.

## Une cuisson lente d'environ deux heures

Ajoutez 3 à 4 litres d'eau dans la marmite, selon la quantité de soupe souhaitée. Quand l'eau arrive à ébullition, ajoutez les légumes, les haricots blancs, le céleri, le persil et le jambon.

Salez avec prudence, car le jambon et le confit apportent déjà du sel. Ajoutez un peu de piment, puis laissez frémir environ 2 heures.

La cuisson lente est importante. La recette traditionnelle conseille même de la prolonger jusqu'à ce que certains légumes deviennent très fondants. Vous pouvez retirer un peu de graisse en surface au cours de la cuisson si la soupe vous paraît trop riche.

Gardez toutefois la marmite sous surveillance pendant le mijotage, surtout en présence d'enfants, et vérifiez régulièrement que le liquide ne réduit pas excessivement.

## Ajouter le confit seulement à la fin

Les cuisses et les manchons de confit n'ont pas besoin de cuire pendant deux heures avec les légumes. Ajoutez-les lorsque la soupe est presque prête, ramenez à frémissement et poursuivez la cuisson environ 15 minutes, comme l'indique la [préparation détaillée de Tourisme Landes](https://www.tourismelandes.com/recette-de-la-garbure-landaise/).

Cette dernière étape permet aux légumes de prendre le goût du confit sans dessécher inutilement la viande.

Au moment de servir, répartissez la garbure dans des assiettes creuses avec un morceau de confit et de jambon. Une tranche de pain suffit pour accompagner ce plat très complet.

## Ce que les enfants peuvent faire en cuisine

La garbure se prête bien à une préparation familiale parce qu'une grande partie du travail consiste à laver, trier et assembler les ingrédients. Selon leur âge, les enfants peuvent laver les légumes, effeuiller le persil, compter les pommes de terre ou verser les ingrédients froids dans un récipient.

La découpe, la manipulation du confit chaud, la plaque de cuisson et la grande marmite restent à la charge d'un adulte. Pour les plus jeunes, mieux vaut limiter leur participation aux étapes froides et les éloigner du récipient pendant les deux heures de mijotage.

## Peut-on la préparer à l'avance?

Oui. Tourisme Landes présente la garbure comme un plat qui peut être préparé à l'avance puis réchauffé. C'est pratique pour un déjeuner familial, mais une grande marmite demande un peu d'organisation après la cuisson.

Le [ministère de l'Agriculture recommande pour les restes faits maison](https://agriculture.gouv.fr/cuisiner-fait-maison-comment-eviter-les-intoxications-alimentaires) de ne pas les laisser refroidir plus de 2 heures à température ambiante, de les répartir au besoin en petites quantités pour accélérer le refroidissement, puis de les conserver au réfrigérateur et de les consommer rapidement, au maximum dans les 48 heures.

Si vous préparez la garbure la veille, répartissez donc les portions que vous souhaitez conserver dans des récipients adaptés plutôt que d'attendre le refroidissement complet de toute la marmite sur le plan de travail. Réchauffez ensuite seulement la quantité nécessaire jusqu'à ce qu'elle soit bien chaude à coeur.

Elle est particulièrement adaptée aux mois frais, mais rien n'empêche de la cuisiner dès que l'on a envie d'un plat complet et réconfortant.

## À retenir

- C'est un plat complet à base de légumes, haricots blancs, jambon et confit de canard.
- Comptez environ 2 heures de cuisson lente, puis 15 minutes après l'ajout du confit.
- Les haricots secs doivent être trempés à l'avance.
- Salez peu au départ, car le jambon et le confit sont déjà salés.
- Pour une préparation à l'avance, refroidissez et réfrigérez les portions rapidement, sans dépasser 2 heures à température ambiante.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/basket-landes-avec-des-enfants-quel-match-choisir-a-mont-de-marsan/ | Basket Landes avec des enfants: quel match choisir à Mont-de-Marsan ? | evenements | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/cuisine/garbure-bearnaise-en-famille-recette-et-astuces-pour-reussir-cette-soupe-repas/ | Garbure béarnaise en famille: recette et astuces pour réussir cette soupe-repas | cuisine | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/louer-une-maison-dans-les-landes-en-famille-ocean-lac-ou-foret/ | Louer une maison dans les Landes en famille: océan, lac ou forêt? | maison | Landes, Nouvelle-Aquitaine
- /articles/sorties/zoo-de-labenne-avec-des-enfants-quelle-duree-prevoir-et-quel-billet-choisir/ | Zoo de Labenne avec des enfants: quelle durée prévoir et quel billet choisir ? | sorties | Labenne, Landes, Nouvelle-Aquitaine
- /articles/activites/prehistosite-de-brassempouy-en-famille-horaires-ateliers-et-budget-2026/ | PréhistoSite de Brassempouy en famille: horaires, ateliers et budget 2026 | activites | Brassempouy, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/vira-vasa-a-hossegor-quelle-chasse-au-tresor-gratuite-choisir/ | Vira & Vasa à Hossegor: quelle chasse au trésor gratuite choisir? | bons-plans | Soorts-Hossegor, Landes, Nouvelle-Aquitaine
- /articles/cuisine/pastis-landais-maison-la-recette-du-gouter-sans-alcool-ajoute/ | Pastis landais maison: la recette du goûter sans alcool ajouté | cuisine | Landes, Nouvelle-Aquitaine
- /articles/cuisine/huile-de-noix-du-perigord-du-moulin-de-neuvic-a-la-cuisine-familiale/ | Huile de noix du Périgord: du moulin de Neuvic à la cuisine familiale | cuisine | Neuvic, Dordogne, Nouvelle-Aquitaine
- /articles/cuisine/garbure-landaise-la-recette-familiale-traditionnelle/ | Garbure landaise: la recette familiale traditionnelle | cuisine | Mont-de-Marsan, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/vie-pratique/sud-des-landes-sans-voiture-en-famille-quel-train-et-quel-bus-prendre/ | Sud des Landes sans voiture en famille: quel train et quel bus prendre ? | vie-pratique | Landes, Nouvelle-Aquitaine
- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/voyages/biscarrosse-avec-des-enfants-ou-dormir-et-comment-organiser-une-journee-autour-du-lac/ | Biscarrosse avec des enfants: où dormir et comment organiser une journée autour du lac | voyages | Biscarrosse, Landes, Nouvelle-Aquitaine
- /articles/parentalite/premier-week-end-a-hossegor-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Hossegor avec un bébé: lac ou océan, quelles plages choisir ? | parentalite | Hossegor, Landes, Nouvelle-Aquitaine
- /articles/cuisine/cours-de-cuisine-parent-enfant-a-la-rochelle-classe-des-gourmets-ou-atelier-gourmand/ | Cours de cuisine parent-enfant à La Rochelle: Classe des Gourmets ou Atelier Gourmand ? | cuisine | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/cuisine/ravioles-du-dauphine-en-isere-bien-les-choisir-et-reussir-leur-cuisson/ | Ravioles du Dauphiné en Isère: bien les choisir et réussir leur cuisson | cuisine | Isère, Auvergne-Rhône-Alpes
- /articles/cuisine/cuisiner-local-dans-l-aisne-des-producteurs-aux-repas-de-famille/ | Cuisiner local dans l'Aisne: des producteurs aux repas de famille | cuisine | Aisne, Hauts-de-France
- /articles/cuisine/croustade-gasconne-aux-pommes-une-recette-familiale-sans-alcool/ | Croustade gasconne aux pommes: une recette familiale sans alcool | cuisine | Gers, Occitanie
- /articles/cuisine/poires-tapees-de-rivarennes-deux-recettes-familiales-sans-alcool/ | Poires tapées de Rivarennes: deux recettes familiales sans alcool | cuisine | Rivarennes, Indre-et-Loire, Centre-Val de Loire
- /articles/cuisine/tourtons-du-champsaur-maison-la-recette-des-petits-chaussons-croustillants/ | Tourtons du Champsaur maison: la recette des petits chaussons croustillants | cuisine | Hautes-Alpes, Provence-Alpes-Côte d’Azur

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
