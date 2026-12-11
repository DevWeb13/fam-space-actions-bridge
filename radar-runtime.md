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
title: "Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ?"
subtitle: Des espaces de jeu et de rencontre pour les familles, d'Avignon au Comtat Venaissin
summary: Découvrez les LAEP du Vaucluse, leurs conditions d'accueil et plusieurs adresses gratuites pour jouer avec votre enfant et rencontrer d'autres parents.
slug: lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit
status: published
publishedAt: 2026-12-01T17:04:16+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
topic:
  key: parentalite|vaucluse|lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit|2026
  keywords:
    - LAEP Vaucluse
    - lieux accueil enfants parents
    - parentalité Vaucluse
    - petite enfance Avignon
image:
  src: /images/articles/2026/12/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit.webp
  alt: Mont Ventoux enneigé, photographié depuis Carpentras dans le Vaucluse
sources:
  - title: CAF - Lieu d'accueil enfants-parents
    url: https://www.caf.fr/professionnels/offres-et-services/dispositifs-partenaires/lieu-d-accueil-enfants-parents
  - title: CCAS d'Avignon - Les lieux d'accueil enfants parents
    url: https://www.ccas-avignon.fr/nos-missions/grandir-ensemble/les-lieux-d-accueil-enfants-parents-laep/
  - title: Luberon Monts de Vaucluse Agglomération - La Mosaïque
    url: https://www.luberonmontsdevaucluse.fr/acces/mes-demarches/petite-enfance/la-mosaique-et-le-soutien-a-la-parentalite/
  - title: CAF - La Roulotte qui papote
    url: https://www.caf.fr/allocataires/vies-de-famille/articles/la-roulotte-qui-papote-ou-l-art-de-souffler-ensemble
  - title: CAF - Portail monenfant.fr
    url: https://monenfant.fr/
  - title: CoVe - La Roulotte qui papote
    url: https://www.lacove.fr/laep.html
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/index.md
  targetSha: 193c3fc33cfa20ee2e649fc027c4dfb54de8dab3
  targetUrl: /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/
  decision: Choisir un LAEP réellement accessible près de chez soi selon l'âge de l'enfant, la commune et le jour, puis s'y rendre sans manquer une fermeture.
  affiliationPotential: "Aucune affiliation naturelle : accueil parental gratuit, sans réservation commerciale ni déplacement touristique à monétiser."
  gsc:
    retrievedAt: 2026-12-11T06:45:42.150Z
    dataThrough: 2026-12-08
    signal: uncertain
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-03
    peakEnd: 2026-12-05
    recentStart: 2026-12-06
    recentEnd: 2026-12-08
    peakImpressions: 25
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - laep cavaillon
      - laep vaucluse
      - laep autour de moi
      - lieu accueil parent enfant
reviewAt: 2027-01-04
---

Envie de sortir de la maison avec votre bébé, de lui faire découvrir de nouveaux jeux ou simplement de discuter avec d'autres parents ? Dans le Vaucluse, les lieux d'accueil enfants-parents (LAEP) proposent des espaces où les tout-petits explorent et rencontrent d'autres enfants en présence de leur accompagnant. Plusieurs structures gratuites existent notamment à Avignon, dans le Luberon et autour de Carpentras.

## Comment se déroule une visite dans un LAEP ?

Contrairement à une crèche, un LAEP ne prend pas votre enfant en charge pendant votre absence. Vous restez avec lui, tandis que des accueillants sont disponibles pour les familles. Il ne s'agit pas non plus d'un relais petite enfance, qui peut notamment vous renseigner sur les modes de garde.

Votre enfant peut choisir un jeu, observer les autres ou rester près de vous le temps de se familiariser avec les lieux. Vous pouvez participer à ses découvertes, discuter avec les adultes présents ou poser une question aux accueillants. Il n'est pas nécessaire de rencontrer une difficulté particulière pour venir.

La [CAF présente les LAEP](https://www.caf.fr/professionnels/offres-et-services/dispositifs-partenaires/lieu-d-accueil-enfants-parents) comme des accueils libres, sans inscription, destinés aux enfants de moins de six ans accompagnés d'un adulte référent. L'accès peut être gratuit ou demander une petite participation selon le lieu. Les structures présentées ci-dessous sont gratuites, mais leurs limites d'âge diffèrent.

## Trois adresses à Avignon

Le [CCAS d'Avignon](https://www.ccas-avignon.fr/nos-missions/grandir-ensemble/les-lieux-d-accueil-enfants-parents-laep/) propose trois lieux avec deux professionnels présents pendant les séances. Son accueil habituel concerne les enfants de 0 à 4 ans, avec une particularité à La Parenthèse.

- **La Courtéchelle**, 5 rue Collège de la Croix: mardi, jeudi et vendredi de 9 h à 12 h, lundi et mercredi de 15 h à 18 h. Le CCAS indique aussi les premier et troisième samedis du mois de 10 h à 12 h 30, sous réserve du calendrier spécifique. Téléphone: 04 90 85 92 24.
- **La Parenthèse**, centre social Espace Pluriel, 1 rue Paul Poncet: accueille les enfants jusqu'à 6 ans. Lundi et vendredi de 9 h à 12 h, mardi à jeudi de 14 h 30 à 17 h 30. Téléphone: 06 40 27 17 85.
- **Les Rêveuses**, 6 rue des Rêveuses à Montfavet: lundi et mardi de 9 h à 12 h, jeudi de 14 h 30 à 17 h 30. Téléphone: 06 77 48 07 22.

Le CCAS publie également des informations sur des ateliers ponctuels et les samedis de La Courtéchelle. Consultez le calendrier correspondant avant de prévoir une visite le week-end.

## La Mosaïque à Cavaillon et Coustellet

Ce dispositif de Luberon Monts de Vaucluse Agglomération reçoit les enfants de moins de cinq ans avec leur accompagnant, ainsi que les futurs parents. L'accueil est anonyme, sans réservation, et vous pouvez choisir la durée de votre visite.

Deux implantations permettent de choisir le secteur le plus pratique:

- **Cavaillon**, Maison de la Petite Enfance, 191 allée Roch Pape: lundi matin et après-midi, mercredi et vendredi matin, jeudi après-midi.
- **Coustellet**, multi-accueil Les Petits Pas, 39 chemin du Sarret à Cabrières-d'Avignon: mardi et jeudi matin.

Les créneaux habituels sont de 9 h à 11 h 45 le matin et de 14 h à 16 h 45 l'après-midi. Pour joindre l'équipe: 04 90 76 06 63.

**Attention aux vacances de fin d'année 2026:** la [page officielle de La Mosaïque](https://www.luberonmontsdevaucluse.fr/acces/mes-demarches/petite-enfance/la-mosaique-et-le-soutien-a-la-parentalite/) annonce une fermeture le 18 décembre, puis du 21 décembre au 1er janvier 2027 inclus.

## Autour de Carpentras: un accueil itinérant

Si vous habitez dans le Comtat Venaissin, La Roulotte qui papote offre une autre possibilité. Le dispositif se déplace entre plusieurs communes, ce qui évite de devoir systématiquement rejoindre Carpentras.

La [CoVe](https://www.lacove.fr/laep.html) accueille les enfants de moins de 6 ans accompagnés et les futurs parents, gratuitement, anonymement et sans inscription. Les horaires habituels sont les suivants :

- **Aubignan**, rue Théodore Aubanel, près de la crèche : jeudi de 9 h à 11 h 30, hors vacances scolaires.
- **Caromb**, salle des associations, chemin du Plagnol : lundi de 9 h à 11 h 30.
- **Carpentras, Sadolet**, 135 rue Duplessis : lundi de 14 h à 16 h 30 et mercredi de 9 h à 11 h 30.
- **Carpentras, Le Phare**, 116 rue Édouard Daladier : vendredi de 9 h à 11 h 30.
- **Carpentras, La Treille**, 39 allée du Dattier : mardi de 9 h à 11 h 30 et jeudi de 14 h à 16 h 30.
- **Carpentras, école maternelle Misé Pouzol**, 176 impasse Misé Pouzol : mercredi de 9 h à 11 h 30.
- **Mazan**, pôle Francine Foussa, 84 chemin des Collégiens : mardi de 9 h à 11 h 30.

L'équipe est joignable au 06 69 25 47 15 ou au 06 64 05 53 89. Tous ces accueils seront fermés du 21 décembre 2026 au 3 janvier 2027 inclus.

## Préparer une première visite près de chez vous

Si votre commune ne figure pas parmi ces exemples, demandez à votre mairie ou à son service petite enfance quel LAEP dessert votre secteur. Le portail [monenfant.fr](https://monenfant.fr/), indiqué par la CAF, permet également de rechercher les structures référencées.

Avant de partir, vérifiez les fermetures pendant les vacances scolaires auprès de l'équipe.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/index.md

---
title: "Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ?"
subtitle: Des espaces de jeu et de rencontre pour les familles, d'Avignon au Comtat Venaissin
summary: Découvrez les LAEP du Vaucluse, leurs conditions d'accueil et plusieurs adresses gratuites pour jouer avec votre enfant et rencontrer d'autres parents.
slug: lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit
status: published
publishedAt: 2026-12-01T17:04:16+01:00
updatedAt: null
category: parentalite
readingTime: 4
location:
  city: ""
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
topic:
  key: parentalite|vaucluse|lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit|2026
  keywords:
    - LAEP Vaucluse
    - lieux accueil enfants parents
    - parentalité Vaucluse
    - petite enfance Avignon
image:
  src: "/images/articles/2026/12/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit.webp"
  alt: "Mont Ventoux enneigé, photographié depuis Carpentras dans le Vaucluse"
sources:
  - title: CAF - Lieu d'accueil enfants-parents
    url: https://www.caf.fr/professionnels/offres-et-services/dispositifs-partenaires/lieu-d-accueil-enfants-parents
  - title: CCAS d'Avignon - Les lieux d'accueil enfants parents
    url: https://www.ccas-avignon.fr/nos-missions/grandir-ensemble/les-lieux-d-accueil-enfants-parents-laep/
  - title: Luberon Monts de Vaucluse Agglomération - La Mosaïque
    url: https://www.luberonmontsdevaucluse.fr/acces/mes-demarches/petite-enfance/la-mosaique-et-le-soutien-a-la-parentalite/
  - title: CAF - La Roulotte qui papote
    url: https://www.caf.fr/allocataires/vies-de-famille/articles/la-roulotte-qui-papote-ou-l-art-de-souffler-ensemble
  - title: CAF - Portail monenfant.fr
    url: https://monenfant.fr/
---

Envie de sortir de la maison avec votre bébé, de lui faire découvrir de nouveaux jeux ou simplement de discuter avec d'autres parents ? Dans le Vaucluse, les lieux d'accueil enfants-parents (LAEP) proposent des espaces où les tout-petits explorent et rencontrent d'autres enfants en présence de leur accompagnant. Plusieurs structures gratuites existent notamment à Avignon, dans le Luberon et autour de Carpentras.

## Comment se déroule une visite dans un LAEP ?

Contrairement à une crèche, un LAEP ne prend pas votre enfant en charge pendant votre absence. Vous restez avec lui, tandis que des accueillants sont disponibles pour les familles. Il ne s'agit pas non plus d'un relais petite enfance, qui peut notamment vous renseigner sur les modes de garde.

Votre enfant peut choisir un jeu, observer les autres ou rester près de vous le temps de se familiariser avec les lieux. Vous pouvez participer à ses découvertes, discuter avec les adultes présents ou poser une question aux accueillants. Il n'est pas nécessaire de rencontrer une difficulté particulière pour venir.

La [CAF présente les LAEP](https://www.caf.fr/professionnels/offres-et-services/dispositifs-partenaires/lieu-d-accueil-enfants-parents) comme des accueils libres, sans inscription, destinés aux enfants de moins de six ans accompagnés d'un adulte référent. L'accès peut être gratuit ou demander une petite participation selon le lieu. Les structures présentées ci-dessous sont gratuites, mais leurs limites d'âge diffèrent.

## Trois adresses à Avignon

Le [CCAS d'Avignon](https://www.ccas-avignon.fr/nos-missions/grandir-ensemble/les-lieux-d-accueil-enfants-parents-laep/) propose trois lieux avec deux professionnels présents pendant les séances. Son accueil habituel concerne les enfants de 0 à 4 ans, avec une particularité à La Parenthèse.

- **La Courtéchelle**, 5 rue Collège de la Croix: mardi, jeudi et vendredi de 9 h à 12 h, lundi et mercredi de 15 h à 18 h. Des samedis sont également proposés selon le calendrier. Téléphone: 04 90 85 92 24.
- **La Parenthèse**, centre social Espace Pluriel, 1 rue Paul Poncet: accueille les enfants jusqu'à 6 ans. Lundi et vendredi de 9 h à 12 h, mardi à jeudi de 14 h 30 à 17 h 30. Téléphone: 06 40 27 17 85.
- **Les Rêveuses**, 6 rue des Rêveuses à Montfavet: lundi et mardi de 9 h à 12 h, jeudi de 14 h 30 à 17 h 30. Téléphone: 06 77 48 07 22.

Le CCAS publie également des informations sur des ateliers ponctuels et les samedis de La Courtéchelle. Consultez le calendrier correspondant avant de prévoir une visite le week-end.

## La Mosaïque à Cavaillon et Coustellet

Ce dispositif de Luberon Monts de Vaucluse Agglomération reçoit les enfants de moins de cinq ans avec leur accompagnant, ainsi que les futurs parents. L'accueil est anonyme, sans réservation, et vous pouvez choisir la durée de votre visite.

Deux implantations permettent de choisir le secteur le plus pratique:

- **Cavaillon**, Maison de la Petite Enfance, 191 allée Roch Pape: lundi matin et après-midi, mercredi et vendredi matin, jeudi après-midi.
- **Coustellet**, multi-accueil Les Petits Pas, 39 chemin du Sarret à Cabrières-d'Avignon: mardi et jeudi matin.

Les créneaux habituels sont de 9 h à 11 h 45 le matin et de 14 h à 16 h 45 l'après-midi. Pour joindre l'équipe: 04 90 76 06 63.

**Attention aux vacances de fin d'année 2026:** la [page officielle de La Mosaïque](https://www.luberonmontsdevaucluse.fr/acces/mes-demarches/petite-enfance/la-mosaique-et-le-soutien-a-la-parentalite/) annonce une fermeture le 18 décembre, puis du 21 décembre au 1er janvier 2027 inclus.

## Autour de Carpentras: un accueil itinérant

Si vous habitez dans le Comtat Venaissin, La Roulotte qui papote offre une autre possibilité. Le dispositif se déplace entre plusieurs communes, ce qui évite de devoir systématiquement rejoindre Carpentras.

Dans son [reportage de juillet 2026 sur La Roulotte qui papote](https://www.caf.fr/allocataires/vies-de-famille/articles/la-roulotte-qui-papote-ou-l-art-de-souffler-ensemble), la CAF décrit un accueil gratuit réparti sur sept sites de l'agglomération, notamment à Carpentras, Mazan et Caromb. Renseignez-vous auprès de l'agglomération Ventoux Comtat Venaissin pour confirmer l'âge accepté, le lieu et le créneau du jour.

## Préparer une première visite près de chez vous

Si votre commune ne figure pas parmi ces exemples, demandez à votre mairie ou à son service petite enfance quel LAEP dessert votre secteur. Le portail [monenfant.fr](https://monenfant.fr/), indiqué par la CAF, permet également de rechercher les structures référencées.

Avant de partir, vérifiez les fermetures pendant les vacances scolaires auprès de l'équipe.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-var-ou-aller-avec-son-enfant/ | Lieux d'accueil enfants-parents dans le Var: où aller avec son enfant ? | parentalite | Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/parents-en-gironde-laep-relais-petite-enfance-ou-soutien-parental-ou-aller/ | Parents en Gironde: LAEP, relais petite enfance ou soutien parental, où aller ? | parentalite | Gironde, Nouvelle-Aquitaine
- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/maison/logement-mal-isole-dans-le-vaucluse-comment-gagner-en-confort-ete-comme-hiver/ | Logement mal isolé dans le Vaucluse: comment gagner en confort été comme hiver ? | maison | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/veloroute-du-calavon-avec-des-enfants-quelle-balade-choisir/ | Véloroute du Calavon avec des enfants: quelle balade choisir ? | vie-pratique | Apt, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-2026-au-parc-spirou-nocturnes-naruto-reservation-et-maison-hantee/ | Halloween 2026 au Parc Spirou: billets, nocturnes Naruto et maison hantée | evenements | Monteux, Vaucluse, Provence-Alpes-Côte d'Azur
- /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | Grottes de Thouzon avec des enfants: préparer la visite sous terre | activites | Le Thor, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-a-avignon-une-visite-familiale-pour-decouvrir-l-archeologie-funeraire/ | Halloween à Avignon: un atelier familial pour découvrir l'archéologie funéraire | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/orange-avec-des-enfants-ou-dormir-pour-tout-faire-a-pied/ | Orange avec des enfants: où dormir pour tout faire à pied | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/parentalite/trouver-un-mode-de-garde-dans-le-finistere-les-demarches-et-les-bons-contacts/ | Trouver un mode de garde dans le Finistère: les démarches et les bons contacts | parentalite | Finistère, Bretagne
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie

### Historique Radar lié

- refresh | /articles/activites/grottes-de-thouzon-avec-des-enfants-preparer-la-visite-sous-terre/ | 2026-11-10T09:32:01.095Z
- opportunity | /articles/evenements/halloween-2026-au-parc-spirou-nocturnes-naruto-reservation-et-maison-hantee/ | 2026-10-12T17:34:53.933Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | 2026-12-08T10:27:46.379Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
