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
title: "Médiévales de Provins 2027 en famille: dates, billets et conseils"
subtitle: Deux jours de fête dans la cité médiévale, avec une nocturne le samedi
summary: Les Médiévales de Provins reviennent les 29 et 30 mai 2027. Animations, tarifs, accès et conseils pour organiser une journée ou un week-end avec les enfants.
slug: medievales-de-provins-2027-en-famille-dates-billets-et-conseils
status: published
publishedAt: 2026-11-28T22:58:03+01:00
updatedAt: null
eventEndsAt: 2027-05-30
category: evenements
readingTime: 5
location:
  city: Provins
  department: Seine-et-Marne
  region: Île-de-France
topic:
  key: evenements|provins|medievales-de-provins-2027-en-famille-dates-billets-et-conseils|2026
  keywords:
    - Médiévales de Provins 2027 en famille
    - fête médiévale Provins 2027
    - sortie enfants Seine-et-Marne mai 2027
image:
  src: /images/articles/2026/11/medievales-de-provins-2027-en-famille-dates-billets-et-conseils.webp
  alt: Vue d’ensemble des rues et des stands de la fête médiévale de Provins en juin 2009
sources:
  - title: "Médiévales de Provins: FAQ officielle en anglais"
    url: https://provins-medievales.com/en/practical-information/
  - title: "Provins Tourisme: 42e Médiévales de Provins"
    url: https://provins.net/agenda/fete-medievale-provins/
  - title: "Médiévales de Provins: informations pratiques et FAQ"
    url: https://provins-medievales.com/informations-pratiques/
  - title: "Seine-et-Marne Tourisme: Médiévales de Provins"
    url: https://www.tourisme-seine-et-marne.fr/agenda/757573-medievales-provins/
affiliate:
  enabled: true
  type: travel
  destination: Provins
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/index.md
  targetSha: 7ebd9a8e05aeace27780a980fd869981173ff53f
  targetUrl: /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/
  decision: Choisir, pour les Médiévales de Provins des 29 et 30 mai 2027, entre la fête seule et l'ajout d'un ou des deux spectacles permanents payants, en sachant à quelles heures ils jouent pendant la fête et comment les enchaîner sans courir avec les enfants.
  affiliationPotential: Conserver l'hébergement partenaire existant, Hôtel Aux Vieux Remparts à Provins, chambre familiale pour quatre personnes vérifiée par repli web; ne pas ajouter de billet partenaire pour les spectacles, vendus par les organisateurs.
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-10
    peakEnd: 2026-12-16
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 652
    recentImpressions: 467
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Médiévales de Provins 2027 en famille
      - fête médiévale Provins 2027
      - sortie enfants Seine-et-Marne mai 2027
---

## Mission retenue
Refresh de l'article sur les Médiévales de Provins 2027, centré sur les deux spectacles permanents pendant le week-end de la fête: La Légende des Chevaliers et Les Aigles des Remparts.

## Pourquoi cette mission
Candidat du snapshot du jour, le plus gros volume des candidats restants (652 impressions au pic, 467 sur les sept derniers jours consolidés, cause de la baisse non établie). Les chutes rapides examinées d'abord ont déjà été écartées aujourd'hui comme à jour (Fécamp, LAEP de l'Yonne, musées gratuits d'Avignon, Deauville), le programme détaillé de la Fête de la Truffe de Sarlat n'est toujours pas publié, et le Forum des Sciences vient d'être rafraîchi. En revanche, l'article de Provins dit encore que les spectacles permanents sont payants en supplément, sans donner leurs horaires pendant la fête, alors que la brochure officielle 2027 de Provins Tourisme les publie désormais pour les 29 et 30 mai. C'est l'information qui permet à une famille de décider si elle ajoute un spectacle, et lequel.

## Décision du lecteur
Décider si la journée de fête suffit, ou s'il vaut la peine de payer un spectacle en plus, choisir entre les chevaliers et les rapaces selon l'âge et les goûts des enfants, et placer la séance dans la journée sans rater la nocturne du samedi ni le retour du dimanche.

## Faits à traiter
- Ajouter les horaires 2027 des deux spectacles pendant les Médiévales, d'après la brochure officielle Groupes Enfants 2027 de Provins Tourisme: La Légende des Chevaliers et Les Aigles des Remparts jouent tous les deux le samedi 29 mai à 14 h, 16 h et 18 h, et le dimanche 30 mai à 13 h, 15 h et 17 h. Chaque spectacle dure environ 45 minutes.
- Dire clairement la conséquence pratique: les deux spectacles jouent aux mêmes heures, on ne peut pas les voir en même temps; pour voir les deux le même jour, il faut enchaîner deux créneaux, par exemple 14 h puis 16 h le samedi, ce qui laisse peu de temps pour la fête entre les deux. Avec de jeunes enfants, un seul spectacle suffit souvent.
- Signaler que Les Aigles des Remparts est annoncé comme un nouveau spectacle de fauconnerie, en plein air au Théâtre des Remparts, avec visite de la volerie à l'issue de la représentation; La Légende des Chevaliers se joue en tribunes couvertes au pied des remparts, ce qui compte en cas de pluie ou de soleil fort.
- Ne pas reprendre les tarifs de la brochure groupes (6,50 € par enfant à partir de 15 enfants): ce sont des tarifs scolaires, pas les tarifs familles. Vérifier les tarifs individuels 2027 sur les billetteries officielles des organisateurs (Equestrio pour les chevaliers, Vol Libre pour les aigles) avant d'affirmer un prix; à défaut de tarif 2027 confirmé, dire que le billet spectacle s'achète en supplément et inviter à vérifier le tarif du jour, sans recopier le tarif 2026 comme s'il valait pour 2027.
- Garder la prudence existante: le programme détaillé des animations de rue 2027 reste annoncé « à venir » sur la page officielle de Provins Tourisme; ne pas présenter les horaires des spectacles comme le programme complet de la fête.
- Conserver sans les affaiblir: dates des 29 et 30 mai 2027, nocturne du samedi jusqu'à minuit, tarifs de la fête (12 € un jour et 16 € deux jours en ligne, 13 € et 18 € sur place, gratuit pour les moins de 12 ans et les personnes en situation de handicap avec un accompagnateur, 9 € en costume médiéval sur place), absence de billet combiné fête et spectacles, accès train ligne P depuis Paris-Est, parkings et navettes gratuits, tampon pour sortir et revenir, animaux non admis, conseils poussette et affluence à partir de 11 h 30.
- Ne rien supprimer d'encore vrai pour raccourcir; la longueur n'est pas un objectif.

## Sources de départ
- Provins Tourisme, les 42e Médiévales de Provins, dates, tarifs et programme à venir: https://provins.net/agenda/fete-medievale-provins/
- Provins Tourisme, brochure officielle Groupes Enfants 2027, horaires des spectacles pendant les Médiévales, pages spectacles médiévaux: https://provins.net/wp-content/uploads/2026/09/BATWEB_Brochure-Groupes-Enfants-2027_32-pages_A4_compressed.pdf
- Billetteries officielles des spectacles à revérifier pour les tarifs individuels 2027: Equestrio et Vol Libre, via les pages spectacles de Provins Tourisme.

## Affiliation
Conserver l'hébergement partenaire existant: Hôtel Aux Vieux Remparts, 3 rue Couverte dans la cité médiévale. Identité et chambre familiale Deluxe pour quatre personnes, un grand lit et deux lits simples, revérifiées par repli web, parking privé gratuit signalé par l'hôtel; tarifs, disponibilités et conditions d'annulation pour la nuit du 29 au 30 mai 2027 à vérifier à la réservation, sans les affirmer. Aucun billet partenaire pour la fête ni les spectacles: ils sont vendus par les organisateurs, ne pas ajouter de lien concurrent dans le corps.

## Continuations internes
- L'article existant sur La Légende des Chevaliers à Provins prend le relais pour le détail de ce spectacle hors week-end de fête; ne pas le redévelopper ici.
- Les articles Noël à Provins et Fête de la Moisson restent les relais pour les autres rendez-vous provinois en famille.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/index.md

---
title: "Médiévales de Provins 2027 en famille: dates, billets et conseils"
subtitle: Deux jours de fête dans la cité médiévale, avec une nocturne le samedi
summary: Les Médiévales de Provins reviennent les 29 et 30 mai 2027. Animations, tarifs, accès et conseils pour organiser une journée ou un week-end avec les enfants.
slug: medievales-de-provins-2027-en-famille-dates-billets-et-conseils
status: published
publishedAt: 2026-11-28T22:58:03+01:00
updatedAt: null
eventEndsAt: 2027-05-30
category: evenements
readingTime: 5
location:
  city: Provins
  department: Seine-et-Marne
  region: Île-de-France
topic:
  key: evenements|provins|medievales-de-provins-2027-en-famille-dates-billets-et-conseils|2026
  keywords:
    - Médiévales de Provins 2027 en famille
    - fête médiévale Provins 2027
    - sortie enfants Seine-et-Marne mai 2027
image:
  src: "/images/articles/2026/11/medievales-de-provins-2027-en-famille-dates-billets-et-conseils.webp"
  alt: "Vue d’ensemble des rues et des stands de la fête médiévale de Provins en juin 2009"
sources:
  - title: "Médiévales de Provins: FAQ officielle en anglais"
    url: https://provins-medievales.com/en/practical-information/
  - title: "Provins Tourisme: 42e Médiévales de Provins"
    url: https://provins.net/agenda/fete-medievale-provins/
  - title: "Médiévales de Provins: informations pratiques et FAQ"
    url: https://provins-medievales.com/informations-pratiques/
  - title: "Seine-et-Marne Tourisme: Médiévales de Provins"
    url: https://www.tourisme-seine-et-marne.fr/agenda/757573-medievales-provins/
affiliate:
  enabled: true
  type: travel
  destination: Provins
---
<!-- article-image-credit -->
*Photo: [Thesupermat](https://commons.wikimedia.org/wiki/File:2009_-_f%C3%AAte_m%C3%A9di%C3%A9vale_-_Provins_-_vue_d%27ensemble.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les **29 et 30 mai 2027**, la cité médiévale de Provins, en Seine-et-Marne, se transforme en fête à ciel ouvert. Artisans, musiciens, jongleurs et spectacles de rue prennent place au milieu des remparts et des ruelles historiques. Pour les enfants, c'est l'occasion de découvrir le Moyen Âge autrement qu'au musée, au rythme des animations et des rencontres.

Cette **42e édition des Médiévales de Provins** fait revivre l'ambiance des grandes Foires de Champagne, qui ont marqué la ville aux XIIe et XIIIe siècles. Le rendez-vous est confirmé, mais **le programme détaillé de 2027 n'est pas encore publié**. Les animations précises, leurs horaires et leurs emplacements devront donc être vérifiés avant le départ sur la [page de l'événement de Provins Tourisme](https://provins.net/agenda/fete-medievale-provins/).

## Que peut-on faire avec des enfants aux Médiévales?

<!-- article-image-body:01 -->

![Forgeron au travail pendant la fête médiévale de Provins en juin 2009](/images/articles/2026/11/medievales-de-provins-2027-en-famille-dates-billets-et-conseils-body-01.webp)

*Photo: [Thesupermat](https://commons.wikimedia.org/wiki/File:2009_-_f%C3%AAte_m%C3%A9di%C3%A9vale_-_Provins_-_un_forgeron.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'intérêt de la fête tient à la diversité de ce que l'on rencontre en se promenant: métiers d'art, artisans au travail, personnages costumés, jeux, théâtre de rue et musiques médiévales. L'édition 2027 annonce ces grandes familles d'animations, mais leur répartition exacte dans la ville reste à préciser.

Avec de jeunes enfants, privilégiez les découvertes courtes et visuelles: regarder un artisan fabriquer un objet, écouter quelques morceaux, puis changer d'endroit si l'attention baisse. Les plus grands pourront s'intéresser aux reconstitutions et aux savoir-faire présentés, ou suivre plusieurs animations au fil de la journée.

La fête se déploie dans la **ville haute**, le quartier historique de Provins. Ce n'est pas un spectacle unique avec un début et une fin: on peut explorer les rues et choisir les étapes qui attirent la famille. Gardez donc une certaine souplesse plutôt que de vouloir enchaîner toutes les représentations.

## Samedi ou dimanche: quelle formule choisir?

**Le samedi 29 mai**, les festivités sont annoncées de **9 h à minuit environ**, avec une nocturne. C'est le choix le plus intéressant pour les familles qui souhaitent découvrir l'ambiance de fin de journée, à condition de prévoir une pause ou un retour à l'hébergement pour les enfants qui fatiguent vite.

**Le dimanche 30 mai**, les horaires annoncés dans la [FAQ de l'organisateur](https://provins-medievales.com/en/practical-information/) vont de **9 h à 17 h environ**. La journée plus courte se prête bien à une visite concentrée sur quelques animations, notamment avec de jeunes enfants ou pour ceux qui rentrent chez eux le soir.

Dans les deux cas, **arriver tôt** facilite les déplacements. L'organisateur signale que les passages deviennent particulièrement chargés à partir d'environ **11 h 30**. Une poussette n'est pas interdite, mais un porte-bébé peut être plus pratique dans les rues fréquentées. Horaires et dispositions restent susceptibles d'évoluer.

## Quel budget prévoir, et que comprend le billet?

Pour 2027, [Provins Tourisme annonce](https://provins.net/agenda/fete-medievale-provins/) les tarifs suivants:

- **Billet un jour:** 12 € en ligne ou 13 € sur place.
- **Billet deux jours:** 16 € en ligne ou 18 € sur place.
- **Enfants de moins de 12 ans:** entrée gratuite, également confirmée par [Seine-et-Marne Tourisme](https://www.tourisme-seine-et-marne.fr/agenda/757573-medievales-provins/).
- **Visiteurs en costume médiéval complet:** tarif réduit de 9 € pour un jour, annoncé sur place, avec des conditions vestimentaires précises.

L'organisateur affiche encore des documents de 2026. Vérifiez les conditions définitives avant de réserver. L'office de tourisme annonce également la gratuité pour les personnes en situation de handicap et un accompagnateur.

Le billet de la fête permet de profiter des animations intégrées aux Médiévales. En revanche, les visites de monuments et les spectacles permanents de Provins, notamment **La Légende des Chevaliers** et **Les Aigles des Remparts**, sont **payants en supplément**. L'organisateur précise qu'il n'existe pas de billet combinant l'entrée aux Médiévales avec ces prestations. Une journée consacrée uniquement à la fête permet donc d'éviter ces dépenses additionnelles.

## Venir à Provins et circuler pendant la fête

<!-- article-image-body:02 -->

![Porte Saint-Jean à Provins pendant la fête médiévale de juin 2009](/images/articles/2026/11/medievales-de-provins-2027-en-famille-dates-billets-et-conseils-body-02.webp)

*Photo: [Thesupermat](https://commons.wikimedia.org/wiki/File:2009_-_f%C3%AAte_m%C3%A9di%C3%A9vale_-_Provins_-_la_porte_Saint-Jean.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

**Depuis Paris en transport en commun**, la solution directe indiquée par l'organisateur est le **train de la ligne P au départ de Paris-Est, direction Provins**. Consultez les horaires de retour pour le jour choisi, en particulier si vous comptez rester à la nocturne. Des petits trains touristiques payants sont également annoncés pour rejoindre les abords de la fête depuis la gare; leurs horaires et tarifs doivent être reconfirmés pour l'édition 2027.

**En voiture**, des parkings gratuits sont prévus autour de Provins, avec des **navettes gratuites** vers la fête. Suivez le plan d'accès actualisé à l'approche du week-end: les plans actuellement téléchargeables sur le site peuvent encore porter la date de 2026.

**Pour les personnes en fauteuil roulant**, les navettes gratuites annoncées ne sont pas adaptées. L'organisateur recommande de préparer le déplacement avec son équipe au **01 64 00 39 39**.

Toutes ces informations d'accès, ainsi que les consignes mises à jour, sont réunies dans les [informations pratiques officielles des Médiévales](https://provins-medievales.com/informations-pratiques/).

## Repas, pauses et quelques règles à connaître

Des restaurants et des stands de restauration sont prévus pendant la fête. Il n'y a pas d'aire de pique-nique dédiée dans l'enceinte de l'événement, mais il est possible de pique-niquer dans la cité médiévale. Comme certains achats auprès des exposants se règlent plus facilement en espèces et qu'il y a peu de distributeurs dans le périmètre, prévoir un peu de liquide évite un détour.

Après une première entrée, les sorties et retours dans la fête sont autorisés grâce à un système de tampon, avec un nouveau contrôle de sécurité à chaque passage. C'est utile pour faire une pause hors de l'agitation. Les animaux domestiques ne sont pas admis, et les répliques d'armes sont interdites, même pour compléter un costume.

## Rester sur place après la nocturne

Pour profiter de l'ambiance du samedi soir sans prévoir un long trajet de retour, l'[Hôtel Aux Vieux Remparts](https://www.booking.com/hotel/fr/aux-vieux-remparts.fr.html), situé rue Couverte dans la cité médiévale, propose notamment une chambre familiale Deluxe avec un lit double et deux lits simples. Vérifiez les disponibilités pour la nuit du 29 au 30 mai et la capacité adaptée à votre famille.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/fete-moisson-provins-2026-famille/ | Fête de la Moisson 2026 à Provins: chars de blé et traditions en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/la-legende-des-chevaliers-a-provins-en-famille-tarifs-horaires-et-conseils-2026/ | La Légende des Chevaliers à Provins en famille: tarifs, horaires et conseils 2026 | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/fete-saint-louis-fontainebleau-2026-famille/ | Fête de la Saint-Louis 2026 à Fontainebleau: une journée gratuite en famille au Grand Canal | evenements | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/activites/chateau-de-fontainebleau-en-famille-decouvrir-la-vie-des-souverains/ | Château de Fontainebleau en famille: découvrir la vie des souverains | activites | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/activites/musee-de-la-gendarmerie-nationale-a-melun-que-decouvrir-en-famille/ | Musée de la Gendarmerie nationale à Melun: que découvrir en famille? | activites | Melun, Seine-et-Marne, Île-de-France
- /articles/vie-pratique/scol-r-ou-imagine-r-en-seine-et-marne-quel-titre-choisir-pour-la-rentree-2026/ | Scol'R ou imagine R en Seine-et-Marne: quel titre choisir pour la rentrée 2026? | vie-pratique | Melun, Seine-et-Marne, Île-de-France
- /articles/bons-plans/chateau-de-champs-sur-marne-en-famille-gratuites-tarifs-et-dates-a-eviter/ | Château de Champs-sur-Marne en famille: gratuités, tarifs et dates à éviter | bons-plans | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/voyages/moret-sur-loing-en-famille-sans-voiture-une-journee-entre-remparts-et-riviere/ | Moret-sur-Loing en famille sans voiture: une journée entre remparts et rivière | voyages | Moret-sur-Loing, Seine-et-Marne, Île-de-France
- /articles/sorties/musee-de-la-grande-guerre-a-meaux-avec-des-enfants-que-voir-selon-leur-age/ | Musée de la Grande Guerre à Meaux avec des enfants: que voir selon leur âge ? | sorties | Meaux, Seine-et-Marne, Île-de-France
- /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | Château de Fontainebleau depuis Paris en famille: train R, bus 3401 et budget | voyages | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | Disneyland Paris en RER A avec des enfants: trajet et tarifs 2026 | voyages | Chessy, Seine-et-Marne, Île-de-France
- /articles/evenements/marie-antoinette-a-fontainebleau-2026-2027-exposition-ou-visite-guidee-avec-les-enfants/ | Marie-Antoinette à Fontainebleau 2026-2027: exposition, visites et tarifs en famille | evenements | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte: quel billet choisir en famille ? | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | 2026-12-19T05:34:34.931Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-12-03T22:30:59.161Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-29T19:54:18.586Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-25T19:14:12.858Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-10T06:36:15.602Z
- refresh | /articles/bons-plans/chateau-de-champs-sur-marne-en-famille-gratuites-tarifs-et-dates-a-eviter/ | 2026-11-07T10:31:03.300Z
- refresh | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-11-07T00:30:17.397Z
- opportunity | /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | 2026-10-31T16:31:36.357Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
