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
title: "Noël à Trévarez 2026 en famille: dates, horaires et réservation"
subtitle: "Illuminations, projection et parcours intérieur de la Petite Sirène: choisir son créneau et ses billets"
summary: Jusqu'au 10 janvier 2027, Noël à Trévarez invite les familles dans l'univers de la Petite Sirène. Horaires, tarifs, fermetures et réservation du château.
slug: noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation
status: published
publishedAt: 2026-09-24T05:57:30+02:00
updatedAt: 2026-09-24T14:48:23+02:00
eventEndsAt: 2027-01-10
category: evenements
readingTime: 4
location:
  city: Saint-Goazec
  department: Finistère
  region: Bretagne
topic:
  key: evenements|saint-goazec|noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation|2026
  keywords:
    - Noël à Trévarez 2026
    - Trévarez en famille
image:
  src: /images/articles/2026/09/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation.webp
  alt: Vue du château de Trévarez à Saint-Goazec
sources:
  - title: Noël à Trévarez 2026 - Chemins du patrimoine en Finistère
    url: https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/
  - title: Informations pratiques du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques
  - title: FAQ du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/infos-faq/
  - title: Billetterie Noël à Trévarez
    url: https://reservation.cdp29.fr/noel-a-trevarez-2026.html
  - title: Les murmures de l'eau
    url: https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau
affiliate:
  enabled: true
  type: travel
  destination: Saint-Goazec
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(09)/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/index.md
  targetSha: b80050db54042144c2c032d5def9a7e05f53ce9f
  targetUrl: /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/
  decision: Choisir un créneau permettant de voir la projection et décider si le parcours intérieur supplémentaire vaut la réservation avec les enfants.
  affiliationPotential: Conserver la recherche Booking.com à Châteauneuf-du-Faou, vérifiée accessible; aucune billetterie partenaire identifiée pour cet événement.
  gsc:
    retrievedAt: 2026-11-28T07:56:00+01:00
    dataThrough: 2026-11-26
    signal: search_potential
    basis: Page visible avec 1332 impressions, 7 clics et une position moyenne de 8.697 sur sept jours; intention de recherche à examiner.
    peakStart: 2026-11-13
    peakEnd: 2026-11-19
    recentStart: 2026-11-20
    recentEnd: 2026-11-26
    peakImpressions: 346
    recentImpressions: 1332
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël à Trévarez 2026
      - Trévarez en famille
---

Du 21 novembre 2026 au 10 janvier 2027, le Domaine départemental de Trévarez, à Saint-Goazec, accueille **Le rêve de la Petite Sirène**. Ondine rencontre James de Kerjégu, le bâtisseur du château, dans une aventure inspirée du conte d'Andersen. Les décors des anciennes écuries, les installations lumineuses du parc et le spectacle projeté sur la façade composent la visite. L'intérieur du château nécessite désormais un billet supplémentaire.

## Quel créneau choisir avec les enfants?

Le domaine ouvre de 16h à 21h30. Les illuminations commencent à 16h30 selon la [billetterie officielle](https://reservation.cdp29.fr/noel-a-trevarez-2026.html). La projection sur le château commence à 18h15, avec une dernière séance débutant à 20h15 les jours d'ouverture normale.

Avec de jeunes enfants, privilégiez une arrivée vers 16h30 ou 17h, selon les places proposées, pour découvrir les décors avant la première projection. Les mercredis 2, 9 et 16 décembre bénéficient d'animations artistiques supplémentaires, annoncées dans le [programme de Noël](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/).

## Faut-il réserver aussi l'intérieur du château?

Le billet standard permet déjà de découvrir les écuries, le parcours extérieur et la projection. Pour les enfants qui aiment résoudre des énigmes, [Les murmures de l'eau](https://www.cdp29.fr/fr/ma-visite/offer/1993/les-murmures-de-l-eau-parcours-experience-dans-le-chateau) propose une exploration ludique de 45 minutes dans le château, à la recherche d'indices laissés par quatre créatures.

L'organisateur annonce notamment des créneaux de 16h15 à 17h et de 17h15 à 18h. Choisissez une heure d'arrivée suffisamment tôt pour rejoindre le château avant votre activité. Vérifiez les horaires proposés pour votre date lors de la réservation. Si vos enfants préfèrent les lumières et les grands décors, le billet standard peut suffire.

## Tarifs et réservation

- Adultes dès 18 ans: 12 €.
- Jeunes de 7 à 17 ans et étudiants: 6 €.
- Moins de 7 ans: gratuit.
- Tarif partenaires: 10,50 €.
- Tarif réduit selon justificatif: 1 €.
- Parcours intérieur: supplément de 2 € par personne.

Deux adultes et deux enfants de 8 et 10 ans paient ainsi 36 € pour la visite standard, ou 44 € avec le parcours intérieur pour tous.

La réservation en ligne est obligatoire, y compris pour les places gratuites, les invitations et les abonnements. Comptez chaque visiteur dans votre commande. Aucun billet n'est vendu sur place. L'heure du billet correspond à votre arrivée à la billetterie du domaine: un retard peut compromettre votre admission.

La [FAQ officielle](https://www.cdp29.fr/fr/infos-faq/) précise que le paiement en ligne est possible par carte bancaire ou ANCV Connect. Pour les autres moyens de paiement, contactez la billetterie au 02 98 95 03 01. Téléchargez vos billets avant de partir. Ils ne sont normalement pas remboursables, mais une modification reste possible selon les disponibilités; des dispositions particulières existent en cas de maladie justifiée.

## Les dates à éviter

Les fermetures restant à venir sont les 30 novembre, 1er, 7 et 14 décembre. Le domaine ferme à 20h les 24 et 31 décembre: arrivez assez tôt pour profiter de la projection avant la fermeture. Il reste ouvert les 25 décembre et 1er janvier.

Consultez le calendrier prévisionnel de fréquentation accessible depuis les [informations pratiques](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques) pour choisir une journée moins chargée. En cas de vigilance orange pour vent violent dans le Finistère, le domaine et son parc ferment. Vérifiez les annonces avant de prendre la route.

## Poussette, accessibilité et repas

La plupart des allées sont praticables en poussette, mais le chemin des camélias peut devenir difficile selon l'état du sol. Un porte-bébé est préférable dans les espaces intérieurs et lors des fortes affluences. Prévoyez des chaussures adaptées aux chemins humides et des vêtements chauds.

Le site dispose de tables à langer, de toilettes pour enfants et de sanitaires adaptés. La billetterie, les écuries, le rez-de-chaussée du château, le café et la boutique sont annoncés accessibles. Une navette gratuite adaptée aux fauteuils relie les écuries au château pour les personnes à mobilité réduite, selon les places disponibles. Le parcours intérieur comprenant aussi des espaces à l'étage, demandez au domaine quelles parties vous pourrez visiter avant d'acheter le supplément.

Pour dîner ou goûter sur place, des stands salés, un espace de pâtisseries et le café sont prévus. Vous pouvez également apporter un pique-nique: des tables sont disponibles dans le parc et sous le préau.

## Accès et hébergement près de Trévarez

Deux grands parkings éclairés accueillent les visiteurs, avec des emplacements PMR et un dépose-minute près de la billetterie. Un dispositif de circulation particulier est prévu les week-ends et pendant les vacances scolaires.

Si vous venez de loin, Châteauneuf-du-Faou se trouve à environ 5 km du domaine. Pour éviter un long trajet après la projection, vous pouvez [rechercher un hébergement à Châteauneuf-du-Faou sur Booking.com](https://www.booking.com/city/fr/chateauneuf-du-faou.fr.html) en renseignant vos dates et la composition de votre famille.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(09)/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/index.md

---
title: "Noël à Trévarez 2026 en famille: dates, horaires et réservation"
subtitle: Billetterie, illuminations, projection et conseils pratiques pour préparer la soirée
summary: Noël à Trévarez revient du 21 novembre 2026 au 10 janvier 2027. Dates, horaires, tarifs et réservation pour organiser la visite en famille.
slug: noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation
status: published
publishedAt: 2026-09-24T05:57:30+02:00
updatedAt: 2026-09-24T14:48:23+02:00
eventEndsAt: 2027-01-10
category: evenements
readingTime: 4
location:
  city: Saint-Goazec
  department: Finistère
  region: Bretagne
topic:
  key: evenements|saint-goazec|noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation|2026
  keywords:
    - Noël à Trévarez 2026
    - Trévarez en famille
image:
  src: "/images/articles/2026/09/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation.webp"
  alt: "Vue du château de Trévarez à Saint-Goazec"
sources:
  - title: Noël à Trévarez 2026 - Chemins du patrimoine en Finistère
    url: https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/
  - title: Informations pratiques du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques
  - title: FAQ du Domaine de Trévarez
    url: https://www.cdp29.fr/fr/5-sites-d-exception-trevarez-faq
  - title: Quel sera le thème de Noël à Trévarez 2026?
    url: https://www.cdp29.fr/fr/actualites/view/420/quel-sera-le-theme-de-noel-a-trevarez-2026
affiliate:
  enabled: true
  type: travel
  destination: Saint-Goazec
---

Du 21 novembre 2026 au 10 janvier 2027, le Domaine départemental de Trévarez, à Saint-Goazec, reprend son habit de fête. Noël à Trévarez associe mises en scène immersives, parc illuminé et projection sur le château autour d'un nouveau conte. Le programme artistique complet n'est pas encore dévoilé: [le domaine annonce pour l'instant un grand classique revisité](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/) et doit révéler prochainement le thème de cette édition.

Pour une famille, deux repères permettent déjà de préparer la sortie: la réservation en ligne est obligatoire et les billets individuels seront ouverts à partir du 21 octobre.

## Quel horaire choisir pour profiter de la soirée?

Les visites sont annoncées de 16h à 21h30. Les illuminations commencent dès 16h, tandis que la projection sur le château débute à 18h30 et tourne ensuite en continu jusqu'à 20h45. Ces [horaires officiels de Noël à Trévarez 2026](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/) donnent un repère simple: pour voir à la fois le parcours et la projection, il faut prévoir d'être encore sur le domaine après 18h30.

Avec de jeunes enfants, arriver relativement tôt permet de commencer le parcours sans repousser toute la sortie en fin de soirée. Le domaine n'a en revanche pas encore publié le déroulé détaillé du conte 2026. Il serait donc prématuré de promettre une durée précise du parcours ou de conseiller un créneau sur la base du programme des années précédentes.

## Réserver dès l'ouverture si la date compte vraiment

La [réservation est obligatoire](https://www.cdp29.fr/fr/agenda/view/1096/noel-a-trevarez-2026/), y compris pour les visiteurs bénéficiant de certaines invitations ou d'un abonnement. Pour les individuels, l'ouverture est fixée au 21 octobre.

Si vous devez venir un week-end précis ou pendant les vacances de Noël, mieux vaut choisir votre date dès que votre organisation familiale est arrêtée plutôt que compter sur une entrée spontanée. La [FAQ de Trévarez](https://www.cdp29.fr/fr/5-sites-d-exception-trevarez-faq) précise que le paiement en ligne s'effectue par carte bancaire. Pour utiliser notamment des chèques-vacances, il faut contacter le service billetterie.

## Combien coûte Noël à Trévarez 2026?

Le tarif annoncé est de 12 € à partir de 18 ans et de 6 € pour les 7-17 ans et les étudiants. L'entrée est gratuite pour les moins de 7 ans. Un tarif partenaires à 10,50 € et un tarif réduit à 1 € sont également prévus selon la situation du visiteur.

La gratuité des petits ne dispense pas de compter leur place dans la réservation: la FAQ indique que le nombre de places réservées doit correspondre au nombre de visiteurs, notamment pour les détenteurs d'une carte famille.

## Attention aux jours de fermeture

Le domaine annonce des fermetures les 23, 24, 26 et 30 novembre ainsi que les 1er, 8 et 15 décembre. Les 24 et 31 décembre, il ferme plus tôt, à 20h.

En revanche, les [informations pratiques 2026 du domaine](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques) annoncent une ouverture pendant la période de Noël y compris les 25 décembre et 1er janvier. Avant un long trajet, vérifiez tout de même votre date sur la billetterie au moment de réserver.

En cas de classement du Finistère en vigilance orange pour vent violent, le domaine et son parc ferment pour raisons de sécurité. Une vérification des informations du site le jour du départ peut éviter un déplacement inutile.

## Poussette et accessibilité: un point à vérifier avant la visite

Les [informations pratiques de Trévarez](https://www.cdp29.fr/fr/presentation-trevarez-infos-pratiques) déconseillent actuellement les poussettes dans les salles du château et des écuries pour des raisons de sécurité et de confort et recommandent un porte-bébé. Le domaine dispose aussi de **tables à langer**, de **toilettes adaptées aux enfants** et de **deux grands parkings**, des détails utiles pour organiser une sortie en soirée avec de jeunes enfants.

Le site indique aussi depuis le 10 septembre que l'aile ouest du château est fermée après des chutes de débris et que cette condamnation rend le château inaccessible aux publics PMR. Cette situation pouvant évoluer avant Noël, vérifiez l'état de l'accessibilité auprès du domaine avant de réserver si ce point conditionne votre visite.

## Un thème 2026 encore tenu secret

Au 24 septembre, le Domaine de Trévarez n'a pas encore dévoilé le thème complet. Dans une [actualité publiée le 21 septembre](https://www.cdp29.fr/fr/actualites/view/420/quel-sera-le-theme-de-noel-a-trevarez-2026), il évoque une « mystérieuse odyssée » et annonce une révélation prochaine.

Pour organiser la sortie, les éléments déjà confirmés suffisent: parcours mis en scène, illuminations dès 16h et projection nocturne à partir de 18h30. Pour le contenu précis de l'histoire, mieux vaut attendre l'annonce officielle.

## Dormir près de Trévarez après la visite?

Si vous venez de loin et choisissez un créneau tardif, une nuit sur place peut éviter de reprendre immédiatement la route après la soirée. Châteauneuf-du-Faou, à 5 km du domaine, est une base pratique: vous pouvez [comparer les hébergements disponibles à Châteauneuf-du-Faou sur Booking.com](https://www.booking.com/city/fr/chateauneuf-du-faou.fr.html) avant de fixer votre date. Pour une simple sortie à la journée depuis le Finistère, ajouter une nuit n'a en revanche rien d'indispensable.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-fontevraud-2026-quel-jour-choisir-avec-les-enfants/ | Noël à Fontevraud 2026: patinoire, marché, dates et tarifs en famille | evenements | Fontevraud-l'Abbaye, Maine-et-Loire, Pays de la Loire
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/voyages/ile-de-batz-avec-des-enfants-dormir-sur-l-ile-ou-rester-a-roscoff/ | Île de Batz avec des enfants: dormir sur l'île ou rester à Roscoff? | voyages | Île-de-Batz, Finistère, Bretagne
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est

### Historique Radar lié

- opportunity | /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | 2026-11-01T12:31:31.417Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-fontevraud-2026-quel-jour-choisir-avec-les-enfants/ | 2026-10-28T01:34:03.741Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
