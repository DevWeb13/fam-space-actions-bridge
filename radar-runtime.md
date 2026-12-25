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
title: "Médiévales de Provins 2027 en famille: dates, billets et conseils"
subtitle: Deux jours de fête dans la cité médiévale, nocturne le samedi et deux spectacles à placer dans la journée
summary: Les Médiévales de Provins reviennent les 29 et 30 mai 2027. Tarifs de la fête, horaires des spectacles des chevaliers et des rapaces pendant le week-end, accès et conseils pour organiser une journée ou un week-end avec les enfants.
slug: medievales-de-provins-2027-en-famille-dates-billets-et-conseils
status: published
publishedAt: 2026-11-28T22:58:03+01:00
updatedAt: null
eventEndsAt: 2027-05-30
category: evenements
readingTime: 6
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
  - title: "Provins Tourisme: brochure Groupes Enfants 2027, horaires des spectacles pendant les Médiévales"
    url: https://provins.net/wp-content/uploads/2026/09/BATWEB_Brochure-Groupes-Enfants-2027_32-pages_A4_compressed.pdf
affiliate:
  enabled: true
  type: travel
  destination: Provins
radar:
  schemaVersion: 1
  phase: 2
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

<!-- article-image-credit -->
*Photo: [Thesupermat](https://commons.wikimedia.org/wiki/File:2009_-_f%C3%AAte_m%C3%A9di%C3%A9vale_-_Provins_-_vue_d%27ensemble.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Les **29 et 30 mai 2027**, la cité médiévale de Provins, en Seine-et-Marne, se transforme en fête à ciel ouvert. Artisans, musiciens, jongleurs et spectacles de rue prennent place au milieu des remparts et des ruelles historiques. Pour les enfants, c'est l'occasion de découvrir le Moyen Âge autrement qu'au musée, au rythme des animations et des rencontres.

Cette **42e édition des Médiévales de Provins** fait revivre l'ambiance des grandes Foires de Champagne, qui ont marqué la ville aux XIIe et XIIIe siècles. Le rendez-vous est confirmé, mais **le programme détaillé des animations de rue de 2027 n'est pas encore publié**. En revanche, les horaires des deux grands spectacles permanents pendant le week-end de la fête sont déjà connus, ce qui permet de décider dès maintenant si vous ajoutez l'un d'eux à votre journée. Les animations précises, leurs horaires et leurs emplacements devront être vérifiés avant le départ sur la [page de l'événement de Provins Tourisme](https://provins.net/agenda/fete-medievale-provins/).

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

## Faut-il ajouter un spectacle, et lequel?

Pendant le week-end des Médiévales, les deux spectacles permanents jouent à des horaires spéciaux, publiés par Provins Tourisme dans sa [brochure officielle 2027](https://provins.net/wp-content/uploads/2026/09/BATWEB_Brochure-Groupes-Enfants-2027_32-pages_A4_compressed.pdf). Chacun dure **environ 45 minutes**.

- **Samedi 29 mai:** séances à **14 h, 16 h et 18 h** pour les deux spectacles.
- **Dimanche 30 mai:** séances à **13 h, 15 h et 17 h** pour les deux spectacles.

Le point important pour organiser la journée: **les deux spectacles jouent aux mêmes heures**. On ne peut donc pas les voir en même temps. Pour assister aux deux le même jour, il faut enchaîner deux créneaux, par exemple 14 h puis 16 h le samedi, ce qui laisse peu de temps pour profiter de la fête entre les deux, une fois le trajet et l'installation comptés. Avec de jeunes enfants, un seul spectacle suffit souvent, et la fête elle-même occupe déjà largement la journée.

**La Légende des Chevaliers** est le spectacle équestre au pied des remparts: joutes, cavalcades, cascades et combats, en **tribunes couvertes**, ce qui compte en cas de pluie ou de soleil fort. L'accès aux tribunes ouvre 30 minutes avant le début, et les enfants de moins de 4 ans y entrent gratuitement selon la billetterie de l'organisateur. Pour le détail de ce spectacle en dehors du week-end de fête, notre article sur [La Légende des Chevaliers à Provins en famille](/articles/evenements/la-legende-des-chevaliers-a-provins-en-famille-tarifs-horaires-et-conseils-2026/) prend le relais.

**Les Aigles des Remparts** est annoncé comme un **nouveau spectacle de fauconnerie**, en **plein air au Théâtre des Remparts**: buses, faucons, aigles, vautours et oiseaux nocturnes volent entre ciel et remparts, avec une **visite de la volerie à l'issue de la représentation**, pour admirer 80 rapaces de 20 espèces différentes. C'est le choix qui plaît souvent aux enfants fascinés par les animaux, mais il se joue dehors, sans tribune couverte.

Côté budget, retenez que chaque spectacle se paie en plus du billet de la fête, auprès de son organisateur. Les tarifs individuels 2027 de ces séances n'étant pas encore affichés de façon confirmée, vérifiez le tarif du jour sur la billetterie du spectacle choisi avant de réserver, plutôt que de vous fier aux prix des années précédentes. Ces horaires de spectacles ne sont pas le programme complet de la fête: les animations de rue 2027 restent annoncées « à venir » par Provins Tourisme.

Un repère simple pour trancher: le samedi, une séance de 14 h ou 16 h laisse la soirée libre pour la nocturne, tandis que celle de 18 h enchaîne directement sur la fin de journée. Le dimanche, la séance de 13 h ou 15 h laisse une marge confortable avant la fin de la fête vers 17 h; celle de 17 h commence au moment où la fête se termine.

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

Pour profiter de l'ambiance du samedi soir sans prévoir un long trajet de retour, l'[Hôtel Aux Vieux Remparts](https://www.booking.com/hotel/fr/aux-vieux-remparts.fr.html), situé rue Couverte dans la cité médiévale, propose notamment une chambre familiale Deluxe avec un lit double et deux lits simples, et un parking privé gratuit pour ses clients. Vérifiez les disponibilités pour la nuit du 29 au 30 mai, la capacité adaptée à votre famille et les conditions de réservation au moment de réserver.

Si Provins vous donne envie d'y revenir à un autre moment de l'année, la [Fête de la Moisson](/articles/evenements/fete-moisson-provins-2026-famille/) et [Noël à Provins](/articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/) sont les autres rendez-vous provinois à découvrir en famille.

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
