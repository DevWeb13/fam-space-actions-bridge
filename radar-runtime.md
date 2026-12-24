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
title: "Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations"
subtitle: "Place de l'Horloge jusqu'au 2 janvier: quel jour venir avec les enfants"
summary: Jusqu'au 2 janvier 2027, le marché de Noël d'Avignon reste gratuit place de l'Horloge. Père Noël pendant les vacances, animations restantes, Halles, accès et jours fériés.
category: evenements
location:
  city: Avignon
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces.webp
  alt: Chalets du marché de Noël sur la place de l'Horloge à Avignon, photographiés en 2010
sources:
  - title: Avignon Tourisme - Le marché de Noël 2026
    url: https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/
  - title: Ville d'Avignon - Avignon fête Noël
    url: https://www.avignon.fr/toutes-les-actualites/actualite/avignon-fete-noel-le-marche-retrouve-la-place-de-lhorloge
  - title: Ville d'Avignon - Programme de Noël 2026
    url: https://www.avignon.fr/fileadmin/user_upload/Noel/NoelProgramme2026-DP.pdf
  - title: Ville d'Avignon - Noël des enfants
    url: https://www.avignon.fr/noel-a-avignon/noel-des-enfants
  - title: Ville d'Avignon - Noël place des Corps-Saints
    url: https://www.avignon.fr/avignon-fete-noel/noel-place-des-corps-saints
  - title: Ville d'Avignon - Noël aux Halles, horaires des fêtes
    url: https://www.avignon.fr/toutes-les-actualites/actualite/noel-aux-halles-davignon-les-animations-et-les-horaires-des-fetes
  - title: Avignon Tourisme - Où se garer à Avignon
    url: https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/
  - title: Avignon Tourisme - Gare Avignon Centre
    url: https://avignon-tourisme.com/offres/avignon-gare-centre-avignon-fr-4254665/
eventEndsAt: 2027-01-02
reviewAt: 2027-01-02
topic:
  key: evenements|avignon|marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces|2026
  keywords:
    - marché de Noël Avignon 2026
    - Noël Avignon place de l'Horloge
    - marché de Noël des commerçants Avignon horaires
slug: marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces
status: published
publishedAt: 2026-10-28T15:29:23.280Z
updatedAt: 2026-11-17T22:37:09.427Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Avignon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/index.md
  targetSha: d6ebad9ba92a68aebe0a84332ad21a5cb28279b8
  targetUrl: /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/
  decision: Savoir ce qui reste à faire au marché de Noël d'Avignon entre le 24 décembre et le 2 janvier, quels jours venir avec des enfants et ce qui est encore ouvert les jours fériés
  affiliationPotential: Conserver l'hébergement Booking.com existant ApartHotel Sainte-Marthe après revérification de la fiche (identité, capacités, kitchenette, caution et parking à confirmer), sans prix affirmé
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-09
    peakEnd: 2026-12-15
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 139
    recentImpressions: 247
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - marché de Noël Avignon 2026
      - Noël Avignon place de l'Horloge
      - marché de Noël des commerçants Avignon horaires
---

Le **marché de Noël d'Avignon** se termine **place de l'Horloge le samedi 2 janvier 2027**. L'entrée est gratuite: les familles peuvent parcourir les chalets sans billet. Pour la fin de saison, le choix du jour compte plus que la liste des animations déjà passées.

## Quel jour venir d'ici le 2 janvier

Les chalets ouvrent **de 11 h à 20 h du dimanche au jeudi** et **de 11 h à 21 h les vendredis et samedis**, selon [Avignon Tourisme](https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/) et la Ville. Le dernier jour, samedi 2 janvier, relève donc de l'horaire jusqu'à 21 h.

Deux rendez-vous restent annoncés dans l'agenda du marché:

- **Jeudi 24 décembre, de 15 h à 17 h:** démonstration de verre filé.
- **Mercredi 30 décembre, de 14 h à 20 h:** La Peña del Fuego Bagnolaise.

Deux photobooths sont annoncés tous les jours. Le **Père Noël accueille les enfants dans son chalet les mercredis, samedis et dimanches ainsi que pendant toutes les vacances scolaires**. Une photo souvenir est proposée, mais les heures précises de présence ne sont pas indiquées.

Les jeux en bois des mercredis de décembre, la parade du 19 décembre et le petit train gratuit sont terminés. Ne comptez plus dessus pour une visite de fin d'année.

### Les 25 décembre et 1er janvier

Aucune fermeture du marché n'est annoncée les **vendredis 25 décembre et 1er janvier** dans les sources officielles consultées. Cela ne garantit pas que tous les chalets seront ouverts ces jours fériés. Vérifiez l'agenda avant de partir, surtout si vous venez de loin.

À quelques minutes, les **Halles d'Avignon**, place Pie, ouvrent **de 8 h à 14 h le 25 décembre et le 1er janvier**. Leurs autres horaires des fêtes sont **6 h à 19 h le 24 décembre**, **6 h à 16 h le 30 décembre** et **6 h à 19 h le 31 décembre**, selon [la Ville](https://www.avignon.fr/toutes-les-actualites/actualite/noel-aux-halles-davignon-les-animations-et-les-horaires-des-fetes). C'est le complément le plus sûr un jour férié, pour manger ou acheter des produits frais le matin.

## Chalets et restauration place de l'Horloge

Organisé par les commerçants et artisans, le marché rassemble des **chalets en bois**, des produits régionaux, des spécialités gourmandes, des bijoux, des tissus et des jouets en bois. Un espace de restauration permet de manger sur place.

## Autour du marché, jusqu'au 3 janvier

Le [programme de Noël de la Ville](https://www.avignon.fr/noel-a-avignon/noel-des-enfants) prolonge la sortie dans le centre-ville:

- **Place du Palais des Papes:** le Palais des Glaces présente, jusqu'au **3 janvier**, plus d'une vingtaine de sculptures de glace dans un espace à **-10 °C**. Prévoyez bonnet et gants, surtout pour les petits. Pendant les vacances scolaires, l'horaire annoncé est **10 h à 21 h 30**. L'entrée coûte **8 €**, **5 € pour les enfants de 3 à 11 ans** et elle est **gratuite avant 3 ans**. Les Avignonnais paient **4 € dès 12 ans** et **2,50 € de 3 à 11 ans**, sur présentation d'une carte d'identité et d'un justificatif de domicile de moins de trois mois. Vérifiez l'horaire exact les jours fériés avant de vous déplacer.
- **Places Pie et Saint-Jean-le-Vieux:** « Place Pie en folie » réunit manèges et attractions jusqu'au **3 janvier**. Le programme annonce des manèges **de 3 à 5 €**, ouverts **11 h à 20 h le mercredi et le dimanche** et **11 h à 21 h le vendredi et le samedi**. Les **2 et 3 janvier, les manèges sont à demi-tarif**. Des tickets de réduction sont aussi annoncés chez les commerçants participants.
- **Place des Corps-Saints et église des Célestins:** la crèche provençale de plus de 600 santons et le marché des santonniers se visitent jusqu'au **31 décembre**, **tous les jours de 10 h à 20 h** en cette fin de saison, **sauf le 25 décembre, jour de fermeture**. Ateliers créatifs gratuits et mini-ferme complètent le rendez-vous selon les dates du programme. Après le 31 décembre, ce lieu ne fait plus partie de la sortie.

## Rejoindre la place de l'Horloge

<!-- article-image-body:01 -->

![Façade de la gare d'Avignon-Centre photographiée en avril 2008](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-01.webp)

<!-- /article-image-body:01 -->

**En train:** descendez à **Avignon-Centre**, boulevard Saint-Roch, et non à Avignon TGV. La gare Centre est au bord du centre historique. Passez par la porte de la République et remontez la rue de la République vers la place de l'Horloge. Le trajet se fait à pied; prévoyez une marge avec de jeunes enfants.

**En voiture, au plus près:** le **parking du Palais des Papes** est payant, ouvert 24 h/24 et limité aux véhicules de **1,90 m de hauteur**. Il se trouve près de la place de l'Horloge. Avec une poussette, utilisez la sortie piétonne **de plain-pied rue de la Juiverie**; la sortie place du Palais comporte des escaliers ou des ascenseurs. Les tarifs figurent dans le [guide officiel du stationnement](https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/). Le programme de Noël de la Ville annonce aussi le **stationnement de surface gratuit du 18 décembre au 3 janvier inclus**: utile si une place se libère, sans en faire votre seul plan.

**Pour stationner gratuitement:** le **P+R Italiens**, avenue des Italiens, est desservi par la navette gratuite CityZen Italiens. Le **P+R Piot**, route de l'Islon, est relié gratuitement à la porte de l'Oulle par la navette P1. Dans les deux cas, il reste une marche jusqu'au marché. Vérifiez les horaires de la navette pour le retour, particulièrement après la tombée de la nuit et les **25 décembre et 1er janvier**, où les dessertes peuvent différer des jours ordinaires.

## Visiter le marché avec une poussette

<!-- article-image-body:02 -->

![Place de l'Horloge à Avignon avec la mairie et l'opéra, photographiée hors marché de Noël en janvier 2010](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-02.webp)

<!-- /article-image-body:02 -->

La visite se fait à pied dans le centre ancien. Autour des chalets, l'affluence peut ralentir la circulation avec une poussette: prévoyez la possibilité de vous éloigner pour une pause.

**La fiche du marché ne garantit ni espace de change ni équipement pour réchauffer un repas ou un biberon.** Si vous ajoutez une visite du Palais des Papes, notre [guide d'Avignon avec un bébé](https://www.fam-space.fr/articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/) détaille les contraintes de poussette dans ce monument.

Les habitants d'Avignon et de Montfavet peuvent aussi consulter notre [guide de la gratuité du Palais des Papes et du pont d'Avignon le week-end](https://www.fam-space.fr/articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/), avec les justificatifs nécessaires.

## Dormir à Avignon pour le week-end

Pour prolonger la sortie, l'[ApartHotel Sainte-Marthe sur Booking.com](https://www.booking.com/hotel/fr/ra-c-sidence-sainte-marthe.fr.html) propose, route de Lyon face aux remparts, des logements de plusieurs capacités, jusqu'à six personnes selon les fiches consultées, avec kitchenette, réfrigérateur et micro-ondes, utiles pour les repas des enfants. Comptez environ un quart d'heure à pied jusqu'au centre historique. Le parking privé est en supplément et une caution peut être demandée à l'arrivée: vérifiez son montant, la capacité, le lit bébé, le trajet avec une poussette et les conditions de réservation pour vos dates avant de réserver.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/index.md

---
title: "Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations"
subtitle: "Place de l'Horloge: dates, accès et animations à choisir avec les enfants"
summary: Du 27 novembre 2026 au 2 janvier 2027, le marché de Noël d'Avignon est gratuit place de l'Horloge. Horaires, Père Noël, jeux en bois, autres animations et accès.
category: evenements
location:
  city: Avignon
  department: Vaucluse
  region: Provence-Alpes-Côte d’Azur
image:
  src: /images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces.webp
  alt: Chalets du marché de Noël sur la place de l'Horloge à Avignon, photographiés en 2010
sources:
  - title: Avignon Tourisme - Le marché de Noël 2026
    url: https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/
  - title: Ville d'Avignon - Avignon fête Noël
    url: https://www.avignon.fr/toutes-les-actualites/actualite/avignon-fete-noel-le-marche-retrouve-la-place-de-lhorloge
  - title: Ville d'Avignon - Noël des enfants
    url: https://www.avignon.fr/noel-a-avignon/noel-des-enfants
  - title: Ville d'Avignon - Programme de Noël
    url: https://www.avignon.fr/noel-a-avignon
  - title: Avignon Tourisme - Où se garer à Avignon
    url: https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/
  - title: Avignon Tourisme - Gare Avignon Centre
    url: https://avignon-tourisme.com/offres/avignon-gare-centre-avignon-fr-4254665/
  - title: Avignon Tourisme - Parade de Noël
    url: https://avignon-tourisme.com/offres/parade-de-noel-avignon-fr-5277102/
eventEndsAt: 2027-01-02
reviewAt: 2026-11-25
topic:
  key: evenements|avignon|marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces|2026
  keywords:
    - marché de Noël Avignon 2026
    - Noël Avignon place de l'Horloge
    - marché de Noël des commerçants Avignon horaires
slug: marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces
status: published
publishedAt: 2026-10-28T15:29:23.280Z
updatedAt: 2026-11-17T22:37:09.427Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Avignon
---

Le **marché de Noël d'Avignon** revient **place de l'Horloge du vendredi 27 novembre 2026 au samedi 2 janvier 2027**. L'entrée est gratuite: les familles peuvent parcourir les chalets sans billet. Le Père Noël et plusieurs animations sont annoncés sur place; d'autres attractions se déroulent ailleurs dans le centre-ville.

## Dates et horaires du marché

Le **vendredi 27 novembre**, ouverture exceptionnelle **de 17 h à 21 h**. Du **28 novembre au 2 janvier**, les chalets ouvrent **de 11 h à 20 h du dimanche au jeudi** et **de 11 h à 21 h les vendredis et samedis**, selon [Avignon Tourisme](https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/).

La Ville lance ses festivités le **28 novembre**, avec les illuminations à **18 h**. Son programme se poursuit jusqu'au **3 janvier 2027**, soit un jour après la fermeture du marché. Les horaires du marché étant annoncés sous réserve, revérifiez-les avant de partir, notamment les jours fériés.

## Chalets, Père Noël et jeux en bois place de l'Horloge

Organisé par les commerçants et artisans, le marché rassemble des **chalets en bois**, des produits régionaux, des spécialités gourmandes, des bijoux, des tissus et des jouets en bois. Un espace de restauration permet de manger sur place.

Le **Père Noël accueille les enfants dans son chalet les mercredis, samedis et dimanches ainsi que pendant les vacances scolaires**. Une photo souvenir est proposée, mais les heures précises de présence ne sont pas indiquées.

Les **mercredis 9, 16 et 23 décembre, de 15 h à 17 h 30**, des **jeux en bois avec animateur** sont prévus: puissance 4 géant, mikado, dominos et autres jeux. Le **2 décembre, de 15 h à 17 h 30**, un artiste en roller et une artiste échassière sont annoncés. Des musiciens et des démonstrations artisanales complètent le programme à certaines dates. Retrouvez les rendez-vous dans [l'agenda du marché](https://avignon-tourisme.com/offres/le-marche-de-noel-avignon-fr-5191837/).

## Les autres animations de Noël à Avignon

Le **samedi 19 décembre à 17 h 30**, une **parade de Noël gratuite** part du **cours Jean-Jaurès** et traverse le centre-ville. Ce rendez-vous municipal ne se limite pas aux chalets de la place de l'Horloge.

Le [programme de Noël de la Ville](https://www.avignon.fr/noel-a-avignon/noel-des-enfants) propose aussi:

- **Place du Palais des Papes:** le Palais des Glaces, du 28 novembre au 3 janvier, présente un parcours de sculptures de glace. Ce n'est pas une activité gratuite du marché; vérifiez les conditions et les tarifs.
- **Places Pie et Saint-Jean-le-Vieux:** « Place Pie en folie » réunit manèges et attractions, susceptibles d'être payants. Des tickets de réduction sont annoncés chez les commerçants participants.
- **Place des Corps-Saints et église des Célestins:** crèche provençale de plus de 600 santons, ateliers créatifs gratuits et mini-ferme.
- **Les 9, 12, 16 et 19 décembre:** un **petit train de Noël gratuit** dessert plusieurs places du centre-ville. Consultez le programme municipal pour son circuit et ses horaires.

## Rejoindre la place de l'Horloge

<!-- article-image-body:01 -->

![Façade de la gare d'Avignon-Centre photographiée en avril 2008](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-01.webp)

<!-- /article-image-body:01 -->

**En train:** descendez à **Avignon-Centre**, boulevard Saint-Roch, et non à Avignon TGV. La gare Centre est au bord du centre historique. Passez par la porte de la République et remontez la rue de la République vers la place de l'Horloge. Le trajet se fait à pied; prévoyez une marge avec de jeunes enfants.

**En voiture, au plus près:** le **parking du Palais des Papes** est payant, ouvert 24 h/24 et limité aux véhicules de **1,90 m de hauteur**. Il se trouve près de la place de l'Horloge. Avec une poussette, utilisez la sortie piétonne **de plain-pied rue de la Juiverie**; la sortie place du Palais comporte des escaliers ou des ascenseurs. Les tarifs figurent dans le [guide officiel du stationnement](https://avignon-tourisme.com/informations-pratiques/ou-se-garer-a-avignon/).

**Pour stationner gratuitement:** le **P+R Italiens**, avenue des Italiens, est desservi par la navette gratuite CityZen Italiens. Le **P+R Piot**, route de l'Islon, est relié gratuitement à la porte de l'Oulle par la navette P1. Dans les deux cas, il reste une marche jusqu'au marché. Vérifiez les horaires de la navette pour le retour, particulièrement après la tombée de la nuit.

## Visiter le marché avec une poussette

<!-- article-image-body:02 -->

![Place de l'Horloge à Avignon avec la mairie et l'opéra, photographiée hors marché de Noël en janvier 2010](/images/articles/2026/10/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces-body-02.webp)

<!-- /article-image-body:02 -->

La visite se fait à pied dans le centre ancien. Autour des chalets, l'affluence peut ralentir la circulation avec une poussette: prévoyez la possibilité de vous éloigner pour une pause.

**La fiche du marché ne garantit ni espace de change ni équipement pour réchauffer un repas ou un biberon.** Si vous ajoutez une visite du Palais des Papes, notre [guide d'Avignon avec un bébé](https://www.fam-space.fr/articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/) détaille les contraintes de poussette dans ce monument.

Les habitants d'Avignon et de Montfavet peuvent aussi consulter notre [guide de la gratuité du Palais des Papes et du pont d'Avignon le week-end](https://www.fam-space.fr/articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/), avec les justificatifs nécessaires.

## Dormir à Avignon pour le week-end

Pour prolonger la sortie, l'[ApartHotel Sainte-Marthe sur Booking.com](https://www.booking.com/hotel/fr/ra-c-sidence-sainte-marthe.fr.html) propose des logements de plusieurs capacités, avec kitchenette, réfrigérateur et micro-ondes, utiles pour les repas des enfants. L'établissement est proche du centre historique, mais pas directement sur la place de l'Horloge. Vérifiez la capacité, le trajet avec une poussette, les équipements bébé et les conditions de réservation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-toulon-en-famille-marche-ou-village-des-enfants/ | Noël 2026 à Toulon en famille: marché, patinoire et horaires | evenements | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/parentalite/premier-week-end-a-avignon-avec-un-bebe-ou-dormir-et-quoi-prevoir/ | Avignon avec un bébé: poussette, Palais des Papes et où dormir | parentalite | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/halloween-a-avignon-une-visite-familiale-pour-decouvrir-l-archeologie-funeraire/ | Halloween à Avignon: un atelier familial pour découvrir l'archéologie funéraire | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/avignonnais-palais-des-papes-et-pont-gratuits-le-week-end/ | Avignonnais: Palais des Papes et Pont gratuits le week-end | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/sorties/palais-roure-avignon-famille-2026/ | Palais du Roure à Avignon en famille: retour sur les rendez-vous gratuits d'août 2026 | sorties | Avignon, Vaucluse, Provence-Alpes-Côte d'Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/cuisine/petit-epeautre-du-ventoux-quatre-idees-pour-le-cuisiner-en-famille/ | Petit épeautre du Ventoux: quatre idées pour le cuisiner en famille | cuisine | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/maison/logement-mal-isole-dans-le-vaucluse-comment-gagner-en-confort-ete-comme-hiver/ | Logement mal isolé dans le Vaucluse: comment gagner en confort été comme hiver ? | maison | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/veloroute-du-calavon-avec-des-enfants-quelle-balade-choisir/ | Véloroute du Calavon avec des enfants: quelle balade choisir ? | vie-pratique | Apt, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- refresh | /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | 2026-12-11T23:33:30.198Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
