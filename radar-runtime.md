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
title: "Muséum de Toulouse en famille: des cristaux aux squelettes"
subtitle: Une sortie scientifique pour découvrir les minéraux et la diversité du vivant
summary: Explorez les cristaux, les fossiles et les animaux au Muséum de Toulouse. Préparez votre visite en famille avec les horaires, tarifs et bons plans.
slug: museum-de-toulouse-en-famille-des-cristaux-aux-squelettes
status: published
publishedAt: 2026-12-08T13:04:12+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: sorties|toulouse|museum-de-toulouse-en-famille-des-cristaux-aux-squelettes|2026
  keywords:
    - Muséum de Toulouse
    - exposition minéraux Toulouse
    - sortie famille Haute-Garonne
    - musée histoire naturelle Toulouse
image:
  src: /images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes.webp
  alt: Mur des squelettes d'animaux exposés au Muséum de Toulouse
sources:
  - title: "Muséum de Toulouse: exposition Minéraux"
    url: https://museum.toulouse-metropole.fr/mineraux/
  - title: "Muséum de Toulouse: parcours permanent"
    url: https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/
  - title: "Muséum de Toulouse: horaires, tarifs et accès"
    url: https://museum.toulouse-metropole.fr/horaires-tarifs-acces/
  - title: "Muséum de Toulouse: informations pratiques"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/
  - title: "Muséum de Toulouse: foire aux questions"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/foire-aux-questions/
affiliate:
  enabled: true
  type: travel
  destination: Toulouse
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/index.md
  targetSha: 4262c142391a7b766653c372af9753e2a82cd063
  targetUrl: /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/
  decision: Choisir au Muséum de Toulouse un parcours et une activité adaptés à l'âge des enfants (3-6 ans ou dès 7 ans), savoir quand s'inscrire sur place et quel billet prévoir pour la visite pendant les vacances.
  affiliationPotential: Conserver le Toulouse City Pass Tiqets comme option pour un séjour comprenant plusieurs visites et le Lagrange Aparthotel Toulouse Saint-Michel sur Booking.com pour les familles qui restent à Toulouse; aucune vente distincte à pousser pour les animations déjà incluses dans l'entrée.
  gsc:
    retrievedAt: 2026-12-19T02:46:38.381Z
    dataThrough: 2026-12-17
    signal: uncertain
    basis: "Visibilité récente : 28 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-11
    peakEnd: 2026-12-13
    recentStart: 2026-12-15
    recentEnd: 2026-12-17
    peakImpressions: 28
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - d'autres encore
---

## Mission retenue
Refresh ciblé du guide « Muséum de Toulouse en famille: des cristaux aux squelettes ». Ajouter les activités familiales autour de l'exposition « Minéraux, bien plus que des cailloux » pendant les vacances de Noël 2026-2027, sans transformer le guide en agenda exhaustif.

## Pourquoi cette mission
L'article présente déjà les collections, l'exposition, les durées, les tarifs et les accès, mais omet des ateliers et visites guidées officiels qui changent réellement le choix des parents selon l'âge. Le Muséum annonce des activités pendant les vacances du 18 décembre 2026 au 3 janvier 2027. Le snapshot GSC signale 28 puis 8 impressions sur deux fenêtres de trois jours, avec cause « uncertain » : ne pas prétendre avoir prouvé une perte de classement. Les articles prioritaires du Puy-de-Dôme et du compostage au Havre répondent déjà à leurs démarches principales, et La Cité de la Mer vient d'être actualisée.

## Décision du lecteur
Identifier une activité pertinente pour son enfant et savoir si elle exige une inscription à l'arrivée, combien de temps consacrer au musée et quand venir pour ne pas manquer la séance.

## Faits à traiter
- Pour les **3-6 ans**, l'« Atelier des p'tits cailloux » est annoncé jusqu'au 31 janvier 2027 : séances à 10 h 40, 11 h 30, 14 h 20, 15 h 10 et 16 h, plus 16 h 50 certains jours des vacances de Noël ; les 24 et 31 décembre, seulement les trois premières. L'inscription se fait **uniquement sur place le jour même** ; atelier inclus dans le billet. Vérifier les dates précises sur le calendrier officiel avant de conseiller un déplacement.
- « Tout ce qui brille ! » : visite de la Réserve réservée aux **3-6 ans**, annoncée du 12 décembre 2026 au 31 janvier 2027, certains jours à 11 h (40 min), incluse dans l'entrée, inscription sur place le jour même. Ne pas promettre une séance quotidienne.
- Dès **7 ans**, visite guidée de l'exposition « Minéraux » en cinq arrêts, du 1er novembre 2026 au 31 janvier 2027 selon calendrier, incluse dans le billet, inscription le jour même sur place. Ne pas la présenter comme une activité pour les 3-6 ans.
- Préserver la distinction entre collections permanentes et exposition temporaire, la date de fin de l'exposition (4 juillet 2027), la durée d'une heure pour les minéraux et d'environ deux heures pour le permanent, les restrictions de poussettes au sous-sol, les tarifs/gratuités et la différence du premier dimanche (collection permanente gratuite, exposition temporaire payante sauf droit spécifique). Confirmer sur le calendrier les fermetures du 25 décembre et du 1er janvier et les fermetures anticipées du 24 et du 31 décembre.
- Éviter les affirmations de places disponibles, de réservation anticipée en ligne pour ces animations ou de tarif supplémentaire non prévu.

## Sources de départ
- Muséum, agenda des vacances : https://museum.toulouse-metropole.fr/agenda/?date-end=03%2F01%2F2027&date-start=19%2F12%2F2026&period=interval
- Muséum, Atelier des p'tits cailloux : https://museum.toulouse-metropole.fr/latelier-des-ptits-cailloux/
- Muséum, Tout ce qui brille : https://museum.toulouse-metropole.fr/visite-de-la-reserve-du-museum-pour-les-tout-petits-tout-ce-qui-brille/
- Muséum, visite guidée de Minéraux : https://museum.toulouse-metropole.fr/visite-guidee-de-lexposition-mineraux-bien-plus-que-des-cailloux/
- Muséum, exposition et tarifs : https://museum.toulouse-metropole.fr/mineraux/ ; https://museum.toulouse-metropole.fr/horaires-tarifs-acces/

## Affiliation
Conserver le lien Tiqets vers le Toulouse City Pass pour une famille qui programme plusieurs visites, mais expliquer qu'un billet individuel est plus simple pour le seul Muséum. Le lien Booking.com existant mène bien au Lagrange Aparthotel Toulouse Saint-Michel, 36 Grande Rue Saint-Michel, à environ dix minutes à pied du Muséum. Vérification par repli web Booking.com et recoupement auprès de Lagrange et Toulouse Tourisme : appartement pour quatre avec lit double et canapé-lit, kitchenette, parking privé payant. Ne pas garantir prix, disponibilité, caution ni annulation aux dates futures. Source complémentaire : https://www.lagrange-aparthotel.com/toulouse

## Continuations internes
- Laisser la page Destination Toulouse prendre le relais pour les autres activités d'un séjour, sans recréer un itinéraire de la ville.
- Conserver les sections existantes et insérer un repère compact « selon l'âge et la date », pas une copie de tout le calendrier; un contrôle du programme officiel doit précéder les horaires annoncés.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/index.md

---
title: "Muséum de Toulouse en famille: des cristaux aux squelettes"
subtitle: Une sortie scientifique pour découvrir les minéraux et la diversité du vivant
summary: Explorez les cristaux, les fossiles et les animaux au Muséum de Toulouse. Préparez votre visite en famille avec les horaires, tarifs et bons plans.
slug: museum-de-toulouse-en-famille-des-cristaux-aux-squelettes
status: published
publishedAt: 2026-12-08T13:04:12+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: sorties|toulouse|museum-de-toulouse-en-famille-des-cristaux-aux-squelettes|2026
  keywords:
    - Muséum de Toulouse
    - exposition minéraux Toulouse
    - sortie famille Haute-Garonne
    - musée histoire naturelle Toulouse
image:
  src: "/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes.webp"
  alt: "Mur des squelettes d'animaux exposés au Muséum de Toulouse"
sources:
  - title: "Muséum de Toulouse: exposition Minéraux"
    url: https://museum.toulouse-metropole.fr/mineraux/
  - title: "Muséum de Toulouse: parcours permanent"
    url: https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/
  - title: "Muséum de Toulouse: horaires, tarifs et accès"
    url: https://museum.toulouse-metropole.fr/horaires-tarifs-acces/
  - title: "Muséum de Toulouse: informations pratiques"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/
  - title: "Muséum de Toulouse: foire aux questions"
    url: https://museum.toulouse-metropole.fr/infos-pratiques/foire-aux-questions/
affiliate:
  enabled: true
  type: travel
  destination: Toulouse
---
<!-- article-image-credit -->
*Photo: [Didier Descouens](https://commons.wikimedia.org/wiki/File:MHNT_Mur_des_squelettes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Près du Jardin des Plantes, le Muséum d'histoire naturelle de Toulouse propose aux familles un voyage entre les profondeurs de la Terre et la diversité du vivant. Jusqu'au **4 juillet 2027**, l'exposition « Minéraux, bien plus que des cailloux » invite à observer cristaux et roches. Les collections permanentes, avec leurs fossiles et leurs squelettes d'animaux, offrent une autre découverte, accessible toute l'année hors fermetures annoncées.

## Des cristaux aux objets du quotidien

<!-- article-image-body:01 -->

![Quartz hyalin provenant de Chine, conservé dans les collections du Muséum de Toulouse](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-01.webp)

*Photo: [Pymouss](https://commons.wikimedia.org/wiki/File:Mus%C3%A9um_Toulouse_-_quartz_hyalin.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans l'[exposition Minéraux](https://museum.toulouse-metropole.fr/mineraux/), les enfants découvrent notamment le quartz, la malachite et l'azurite. Leurs couleurs et leurs formes permettent de comparer des spécimens avant de s'intéresser à leur composition.

Le parcours raconte ensuite comment les humains ont exploité les minéraux, des outils préhistoriques aux composants de téléphones et de batteries. Avec les plus grands, c'est l'occasion de discuter de leur utilité et des conséquences environnementales de leur extraction.

L'exposition temporaire demande environ **une heure**. Elle est accessible aux personnes à mobilité réduite. **Attention aux poussettes:** le musée demande de les laisser dans l'espace prévu à cet effet avant d'accéder à l'exposition située au sous-sol. Des porte-bébés peuvent être prêtés à l'accueil, sur demande et contre une pièce d'identité.

## Des fossiles et un mur de squelettes

Le [parcours permanent](https://museum.toulouse-metropole.fr/nos-expositions/exposition-permanente/) permet de comparer des animaux grâce à leurs squelettes. Pourquoi certains os sont-ils allongés, d'autres massifs? Observer la structure des corps donne aux enfants une autre manière de reconnaître les espèces.

Les fossiles racontent des environnements disparus. D'autres espaces abordent la biodiversité et les relations entre les organismes vivants. Avec de jeunes enfants, mieux vaut choisir quelques salles selon leurs centres d'intérêt que chercher à tout voir.

## Combien de temps prévoir?

Le Muséum estime à **environ deux heures** la visite des collections permanentes; l'exposition sur les minéraux nécessite environ une heure supplémentaire. Selon l'âge des enfants et les salles choisies, prévoyez donc une visite plus courte et ciblée, ou une bonne partie de la demi-journée pour parcourir les deux ensembles.

Le musée signale une affluence souvent plus forte autour de 15h les week-ends et pendant les vacances scolaires. Les matinées sont une option plus calme. Selon ses [informations pratiques](https://museum.toulouse-metropole.fr/infos-pratiques/), le billet est valable toute la journée: vous pouvez quitter le musée pour déjeuner, puis y revenir.

## Tarifs et gratuités: quel billet choisir?

Pendant une exposition temporaire, les [tarifs officiels](https://museum.toulouse-metropole.fr/horaires-tarifs-acces/) affichés en décembre 2026 sont de **12 € au plein tarif** et **8 € au tarif réduit**, notamment pour les 6-17 ans. L'entrée est gratuite pour les moins de 6 ans. Ces billets donnent accès aux collections permanentes et à l'exposition temporaire. Hors période d'exposition temporaire, les tarifs annoncés sont de **9 € et 5 €**.

Le **premier dimanche du mois**, la collection permanente est gratuite avec un billet à retirer sur place le jour même. L'exposition temporaire reste payante au **tarif réduit de 8 €**, sauf autre motif de gratuité. Une famille peut ainsi choisir de découvrir uniquement les salles permanentes sans payer d'entrée ce jour-là.

Le musée accepte aussi le **Pass Tourisme** et le **Pass Explorateurs** parmi ses dispositifs de gratuité. Pour un séjour comprenant plusieurs visites, le [Toulouse City Pass vendu sur Tiqets](https://www.tiqets.com/fr/activites-attractions-toulouse-c66619/billets-pour-toulouse-city-pass-p1006751/) inclut l'accès au Muséum, d'autres lieux et un carnet de dix trajets en transports publics. Il est valable 72 heures après activation. Comparez les visites réellement prévues: pour le Muséum seul, le billet individuel reste généralement le choix le plus simple.

## Horaires et accès au Muséum

<!-- article-image-body:02 -->

![Entrée du Jardin des Plantes et du Muséum de Toulouse, allées Jules-Guesde](/images/articles/2026/12/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes-body-02.webp)

*Photo: [Traumrune](https://commons.wikimedia.org/wiki/File:Jardin-Plantes-entree_02.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le Muséum se trouve au **35 allées Jules-Guesde, 31000 Toulouse**, près des stations **Carmes** et **Palais-de-Justice** (ligne B du métro). Les salles d'exposition sont ouvertes **du mardi au dimanche, de 10h à 18h**.

Elles sont fermées les lundis, le **1er janvier**, le **1er mai**, le **25 décembre** et **du 1er au 14 septembre**. Les **24 et 31 décembre**, la fermeture est avancée à **16h**. La réservation en ligne est conseillée, en particulier pendant les vacances. Vérifiez les éventuelles modifications d'horaires avant votre visite.

Après le musée, le Jardin des Plantes voisin permet de prolonger la sortie dehors si le temps le permet.

Pour un week-end à Toulouse, le [Lagrange Aparthotel Toulouse Saint-Michel](https://www.booking.com/hotel/fr/privila-ge-appart-guillaumet.fr.html) propose notamment des appartements équipés d'une kitchenette, dont certaines configurations peuvent accueillir quatre personnes, à proximité du Muséum. Vérifiez la capacité et la disponibilité pour vos dates. Vous trouverez d'autres propositions sur notre page [Toulouse en famille](https://www.fam-space.fr/destinations/occitanie/haute-garonne/toulouse/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/pass-explorateurs-toulouse-en-famille-quand-est-il-vraiment-rentable/ | Pass Explorateurs Toulouse en famille: quand est-il vraiment rentable? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/un-ete-au-bord-du-lac-toulouse-2026-famille/ | Un été au bord du lac à Toulouse: activités gratuites en famille à la Reynerie | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-en-famille-quels-avions-visiter-avec-les-enfants/ | Aeroscopia en famille: quels avions visiter avec les enfants? | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | Festival BD Colomiers 2026 en famille: programme, tarifs et accès | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/evenements/festival-cite-en-jeux-2026-a-colomiers-quel-jour-choisir-avec-des-enfants/ | Festival Cité en Jeux 2026 à Colomiers: quel jour choisir avec des enfants | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/voyages/saint-bertrand-de-comminges-avec-des-enfants-village-seul-ou-grande-boucle-a-pied/ | Saint-Bertrand-de-Comminges avec des enfants: village seul ou grande boucle à pied? | voyages | Saint-Bertrand-de-Comminges, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-a-blagnac-en-famille-tarifs-avions-et-conseils-de-visite/ | Aeroscopia à Blagnac en famille: tarifs, avions et conseils de visite | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/sorties/tsingoni-en-famille-decouvrir-mayotte-au-temps-des-sultans/ | Tsingoni en famille: découvrir Mayotte au temps des sultans | sorties | Tsingoni, Mayotte, Mayotte
- /articles/sorties/observer-les-dauphins-en-famille-en-martinique/ | Observer les dauphins en famille en Martinique | sorties | Martinique
- /articles/sorties/jardin-botanique-de-guyane-en-famille-vanille-orchidees-et-plantes-carnivores/ | Jardin botanique de Guyane en famille: vanille, orchidées et plantes carnivores | sorties | Macouria, Guyane, Guyane
- /articles/sorties/montclar-en-famille-en-hiver-ski-luge-et-activites-pour-decouvrir-la-neige/ | Montclar en famille en hiver: ski, luge et activités pour découvrir la neige | sorties | Montclar, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur
- /articles/sorties/ardelaine-a-saint-pierreville-decouvrir-la-laine-en-famille/ | Ardelaine à Saint-Pierreville: découvrir la laine en famille | sorties | Saint-Pierreville, Ardèche, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-11T05:36:32.395Z
- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-26T20:35:41.449Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- opportunity | /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | 2026-10-29T23:28:55.064Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
