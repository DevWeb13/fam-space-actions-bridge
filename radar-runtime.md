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
title: "Lumières de Laval 2026 en famille: ce qui reste ouvert jusqu'au 3 janvier"
subtitle: Illuminations, Bal du Château-Neuf, grande roue et dernières croisières après la fin des marchés
summary: Les marchés de Noël de Laval sont terminés, mais les illuminations restent gratuites jusqu'au 3 janvier 2027, la grande roue tourne jusqu'au 10 janvier et trois croisières promenade sont encore proposées les 26, 27 et 30 décembre.
category: evenements
location:
  city: Laval
  department: Mayenne
  region: Pays de la Loire
image:
  src: /images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere.webp
  alt: Illuminations des Lumières de Laval 2025 sur le pont Aristide-Briand à la nuit tombée
sources:
  - title: Ville de Laval - Lumières de Laval 2026
    url: https://www.laval.fr/lumieres-de-laval
    accessedAt: 2026-12-24
  - title: Laval Agglomération - Installations lumineuses 2026
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262
    accessedAt: 2026-12-24
  - title: Laval Tourisme - Le Bal du Château-Neuf
    url: https://www.laval-tourisme.com/offres/le-bal-du-chateau-neuf-laval-fr-6890771/
    accessedAt: 2026-12-24
  - title: Laval Tourisme - Croisière des Lumières 2026
    url: https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/
    accessedAt: 2026-12-24
  - title: Laval Tourisme - Réservation de la croisière des Lumières
    url: https://boutique.laval-tourisme.com/event-type/croisiere-des-lumieres-2026-104
    accessedAt: 2026-12-24
  - title: Laval Agglomération - Duel d'illuminés
    url: https://www.agglo-laval.fr/autres/agenda/duel-dillumines-deux-guides-deux-histoires-14310
    accessedAt: 2026-12-24
  - title: Laval Tourisme - Grande Roue
    url: https://www.laval-tourisme.com/en/touristic_sheet/grande-roue-laval-en-6039513/
    accessedAt: 2026-12-24
  - title: Ville de Laval - Programme des Lumières 2026
    url: https://www.laval.fr/fileadmin/Galeries_photos_et_videos/Actualit%C3%A9_Agenda/2026/EVENEMENTS/LUMIERES_DE_LAVAL_2026/Lumieres_de_Laval_2026_-_tout_un_programme.pdf
    accessedAt: 2026-12-24
  - title: Laval Agglomération - Réseau TUL
    url: https://www.agglo-laval.fr/utile-au-quotidien/transports-et-mobilites/tul
    accessedAt: 2026-12-24
  - title: Hôtel Marin - Appartements
    url: https://www.marin-hotel.fr/fr/les-appartements-laval-proche-de-la-gare
    accessedAt: 2026-12-24
eventEndsAt: 2027-01-10
reviewAt: 2027-01-04
topic:
  key: evenements|laval|lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere|2026
  keywords:
    - Lumières de Laval 2026
    - Noël Laval 2026 famille
    - marchés de Noël Laval 2026
    - grande roue Laval enfants
    - croisière Lumières Laval tarif
slug: lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere
status: published
publishedAt: 2026-10-30T09:27:15.012Z
updatedAt: 2026-11-27T11:45:03.596Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Laval
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/index.md
  targetSha: 049e92cfd85c314117f8b97baf7c8ef2f3ed4b1a
  targetUrl: /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/
  decision: Choisir quoi faire encore aux Lumières de Laval entre le 26 décembre et le 10 janvier, après la fin des marchés, sans se déplacer pour un rendez-vous déjà terminé
  affiliationPotential: "Hébergement Booking.com existant à conserver et revérifier: Hôtel et Apparts Marin à Laval, près de la gare"
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-02
    peakEnd: 2026-12-08
    recentStart: 2026-12-16
    recentEnd: 2026-12-22
    peakImpressions: 70
    recentImpressions: 304
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Lumières de Laval 2026
      - Noël Laval 2026 famille
      - marchés de Noël Laval 2026
      - grande roue Laval enfants
      - croisière Lumières Laval tarif
---

Les **Lumières de Laval 2026** continuent jusqu'au **3 janvier 2027** sur le thème du « Grand Bal de Noël », et la promenade entre les décors lumineux reste **sans billet**. Attention au calendrier de fin de saison: les trois marchés de Noël sont terminés depuis le 13 décembre, tout comme les dîners-croisières. Il reste les illuminations, le Bal du Château-Neuf, la grande roue jusqu'au **10 janvier**, trois dernières croisières promenade et une visite guidée les 26 décembre et 2 janvier.

## Où voir gratuitement les illuminations avec les enfants ?

La [Ville de Laval présente le parcours des Lumières](https://www.laval.fr/lumieres-de-laval), du Théâtre au pont Aristide-Briand en passant par le Vieux-Laval et la place du 11-Novembre. Pour une balade familiale, choisissez vos arrêts selon le temps et l'envie des enfants:

- **Place du 11-Novembre:** les *lanternes fantastiques* forment un jardin de contes avec animaux géants, papillons, fleurs et champignons lumineux.
- **Grande Rue, dans le Vieux-Laval:** lustres, robes et miroirs composent un grand bal d'hiver.
- **Rue des Orfèvres:** ballons et éclairages multicolores rappellent un bal populaire.
- **Rue du Pin-Doré:** des sphères irisées suspendues créent le *Bal des bulles*.
- **Pont Aristide-Briand:** une voûte de guirlandes et de lustres lumineux habille le passage au-dessus de la Mayenne.
- **Esplanade du Château-Neuf, place de la Trémoille:** boule à facettes géante, bonshommes de neige lumineux et jukebox interactif pour choisir la musique.

Il n'est pas nécessaire de parcourir tous ces lieux: pour de jeunes enfants, les lanternes et le Château-Neuf constituent déjà deux haltes marquantes.

<!-- article-image-body:01 -->

![Place du 11-Novembre à Laval, point de départ du parcours des Lumières](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-01.webp)

*Photo: [Onca53](https://commons.wikimedia.org/wiki/File:Place_du_11-Novembre_(2026)_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**Horaires des illuminations:** de **17 h 30 à 22 h du dimanche au mercredi**, et jusqu'à **minuit du jeudi au samedi**, jusqu'au 3 janvier. Le **Bal du Château-Neuf** suit ses propres horaires selon Laval Tourisme: de **18 h à 22 h du dimanche au mercredi**, de **18 h à minuit du jeudi au samedi**, et de **17 h à 2 h les nuits des 24 et 31 décembre**. Avec de jeunes enfants, le début de soirée reste le plus simple, dès l'allumage de 17 h 30.

## Les dernières croisières promenade: 26, 27 et 30 décembre

La croisière promenade sur le **Vallis Guidonis** part du **25 quai André-Pinçon**, devant le Cinéville. Elle dure **1 h 15, de 16 h 45 à 18 h**, avec les commentaires du capitaine, et le programme municipal demande une arrivée quinze minutes avant le départ, soit à **16 h 30**.

Il ne reste que trois départs: **samedi 26, dimanche 27 et mercredi 30 décembre**. Aucun départ n'est proposé les 24 et 25 décembre. La réservation en ligne de Laval Tourisme proposait ces trois dates au moment de notre vérification, mais les places ne sont pas garanties: réservez avant d'organiser la journée, et confirmez les conditions d'embarquement d'une poussette auprès de l'organisateur. La navigation dépend aussi d'une météo favorable et d'un minimum de participants.

Le tarif est de **12 € par personne**, gratuit pour les **moins de 2 ans**. Les billets sont annoncés **non repris et non échangés**: choisissez la date avec soin.

## « Duel d'illuminés »: la visite guidée des 26 décembre et 2 janvier

[Laval Agglomération annonce le « Duel d'illuminés »](https://www.agglo-laval.fr/autres/agenda/duel-dillumines-deux-guides-deux-histoires-14310) le **samedi 26 décembre** et le **samedi 2 janvier**, de **18 h 30 à 20 h**. Deux guides racontent chacun leur version de l'histoire de Laval illuminée, au public de les départager. Le rendez-vous est fixé au parvis de l'Hôtel de ville, place du 11-Novembre, pour **10 € par personne**, sur réservation obligatoire auprès de Laval Tourisme. Le format d'une heure et demie en soirée convient surtout aux enfants capables de suivre une visite guidée jusqu'à 20 h.

## Grande roue: jusqu'au 10 janvier, tarifs et conditions

<!-- article-image-body:02 -->

![Kiosque du square de Boston à Laval, où est installée la grande roue de Noël](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-02.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_square_de_Boston_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La grande roue du **square de Boston** reste installée jusqu'au **10 janvier**, une semaine après la fin des illuminations. Pendant les vacances scolaires, elle est annoncée de **11 h à 23 h**, jusqu'à **minuit les vendredis et samedis**. Aucune fermeture n'est annoncée les 25 décembre et 1er janvier, mais confirmez l'ouverture du jour même avant de vous déplacer ces jours fériés.

En cabine classique ou accessible aux personnes à mobilité réduite, les tarifs sont de **6 € par adulte**, **4 € par enfant de moins de 10 ans** et **gratuit pour les moins de 2 ans**. Les moins de 10 ans doivent être accompagnés d'un adulte. Pour voir la ville illuminée depuis la roue, choisissez un créneau après 17 h 30, et avant le 3 janvier si vous voulez profiter aussi des décors. Les modalités concrètes d'embarquement en cabine accessible sont à vérifier selon les besoins de la personne.

## Quel budget pour une famille de quatre personnes ?

Pour **2 adultes et 2 enfants de 6 et 9 ans**, hors repas et transport:

- **Promenade dans les rues illuminées:** sans billet d'entrée.
- **Grande roue:** **20 €** pour les quatre.
- **Croisière promenade:** **48 €** pour les quatre.
- **Visite « Duel d'illuminés »:** **40 €** pour les quatre, au tarif unique de 10 €.
- **Croisière et grande roue le même jour:** **68 €** au total, possible les 26, 27 et 30 décembre si des places de bateau restent.

Le samedi 26 décembre enchaîne croisière, visite guidée et illuminations, mais la journée devient longue pour de jeunes enfants. Pour une sortie plus souple, la promenade gratuite et éventuellement la roue évitent les horaires fixes.

## Accès, poussette et besoins des bébés

Le réseau **TUL** annonce la **gratuité des transports les mercredis, week-ends et jours fériés**. Sa navette gratuite de centre-ville circule du lundi au samedi, mais n'est pas annoncée le dimanche. Vérifiez les horaires du retour si vous restez après les illuminations, en particulier les soirs de fête. Pour les déplacements au-delà de Laval, consultez notre [guide pour se déplacer en Mayenne avec des enfants sans voiture](/articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/).

La foule peut compliquer la circulation avec une poussette aux heures les plus fréquentées. Aucun micro-ondes public ni espace à langer propre à l'événement n'a été confirmé: prévoyez une solution pour le repas et le change du bébé.

## Où dormir pour profiter des Lumières ?

<!-- article-image-body:03 -->

![Façade de la gare ferroviaire de Laval, près des hébergements du centre-ville](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-03.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_gare_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Pour une famille arrivant en train ou restant le week-end, l'[Hôtel et Apparts Marin à Laval](https://www.booking.com/hotel/fr/marin-laval.fr.html), 102 avenue Robert Buron face à la gare, propose des chambres et des appartements avec kitchenette. Attention à la capacité: les logements sont surtout prévus pour deux personnes, aucun lit d'appoint n'est ajouté et le lit bébé dépend du type de chambre. Faites confirmer la capacité réelle pour votre famille, le lit bébé, le tarif et les conditions d'annulation avant de réserver.

Si vous prolongez votre séjour, notre [itinéraire de trois jours en Mayenne avec des enfants](/articles/voyages/mayenne-en-famille-pendant-3-jours-laval-sainte-suzanne-et-chateau-gontier/) propose aussi Sainte-Suzanne et Château-Gontier-sur-Mayenne.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/index.md

---
title: "Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière"
subtitle: Parcours lumineux, horaires, dates et budget pour choisir sa sortie
summary: Du 21 novembre 2026 au 3 janvier 2027, découvrez gratuitement les lanternes, le Vieux-Laval illuminé et le Bal du Château-Neuf. Marchés, grande roue et croisières complètent la sortie selon votre budget.
category: evenements
location:
  city: Laval
  department: Mayenne
  region: Pays de la Loire
image:
  src: /images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere.webp
  alt: Illuminations des Lumières de Laval 2025 sur le pont Aristide-Briand à la nuit tombée
sources:
  - title: Laval Agglomération - Installations lumineuses 2026
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262
  - title: Laval Agglomération - Le Grand Bal de Noël
    url: https://www.agglo-laval.fr/autres/actualites/le-grand-bal-de-noel-invite-la-ville-a-entrer-dans-la-danse-14261
  - title: Laval Agglomération - Marchés de Noël
    url: https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/les-marches-de-noel-14263
  - title: Laval Tourisme - Lumières de Laval 2026
    url: https://www.laval-tourisme.com/sortez-vibrez/le-plein-d-evenements/les-lumieres-de-laval/
  - title: Laval Tourisme - Croisière des Lumières 2026
    url: https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/
  - title: Laval Agglomération - Réseau TUL
    url: https://www.agglo-laval.fr/utile-au-quotidien/transports-et-mobilites/tul
  - title: Ville de Laval - Programme des Lumières 2026
    url: https://www.laval.fr/fileadmin/Galeries_photos_et_videos/Actualit%C3%A9_Agenda/2026/EVENEMENTS/LUMIERES_DE_LAVAL_2026/Lumieres_de_Laval_2026_-_tout_un_programme.pdf
  - title: Ville de Laval - Lumières de Laval 2026
    url: https://www.laval.fr/lumieres-de-laval
  - title: Ville de Laval - Croisières et dîners sur la Mayenne
    url: https://www.laval.fr/autre/actualites/croisieres-et-diners-sur-la-mayenne-14267
  - title: Bouger en Mayenne - Les Lumières de Laval 2026
    url: https://www.bouger-en-mayenne.com/fiche/les-lumi-res-de-laval-2026-96276.html
  - title: Laval Tourisme - Conditions de réservation de la croisière
    url: https://boutique.laval-tourisme.com/event-type/croisiere-des-lumieres-2026-104
  - title: TUL - Navette centre-ville
    url: https://www.tul-laval.com/services/navette-centre-ville
  - title: Hôtel Marin - Appartements
    url: https://www.marin-hotel.fr/fr/les-appartements-laval-proche-de-la-gare
  - title: Laval Tourisme - Les Lumières de Laval, le bal de Noël
    url: https://www.laval-tourisme.com/offres/les-lumieres-de-laval-le-bal-de-noel-laval-fr-6059570/
eventEndsAt: 2027-01-10
reviewAt: 2026-12-18
topic:
  key: evenements|laval|lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere|2026
  keywords:
    - Lumières de Laval 2026
    - Noël Laval 2026 famille
    - marchés de Noël Laval 2026
    - grande roue Laval enfants
    - croisière Lumières Laval tarif
slug: lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere
status: published
publishedAt: 2026-10-30T09:27:15.012Z
updatedAt: 2026-11-27T11:45:03.596Z
readingTime: 7
affiliate:
  enabled: true
  type: travel
  destination: Laval
---

Les **Lumières de Laval 2026** se déroulent du **21 novembre 2026 au 3 janvier 2027** sur le thème du « Grand Bal de Noël ». Pour profiter de la fête avec les enfants, **la promenade entre les décors lumineux ne nécessite aucun billet**. La grande roue reste installée jusqu'au **10 janvier 2027**; marchés et croisières ont leurs propres dates.

## Où voir gratuitement les illuminations avec les enfants ?

La [Ville de Laval présente les installations du parcours](https://www.agglo-laval.fr/lagglo-mon-territoire/laval-agglo/les-34-communes/lactu-de-nos-communes/installations-lumineuses-14262). Pour une balade familiale, voici les principaux arrêts à choisir selon le temps et l'envie des enfants:

- **Place du 11-Novembre:** les *lanternes fantastiques* forment un jardin de contes avec animaux géants, papillons, fleurs et champignons lumineux.
- **Grande Rue, dans le Vieux-Laval:** lustres, robes et miroirs composent un grand bal d'hiver.
- **Rue des Orfèvres:** ballons et éclairages multicolores rappellent un bal populaire.
- **Rue du Pin-Doré:** des sphères irisées suspendues créent le *Bal des bulles*.
- **Pont Aristide-Briand:** une voûte de guirlandes et de lustres lumineux habille le passage au-dessus de la Mayenne.
- **Esplanade du Château-Neuf, place de la Trémoille:** boule à facettes géante, bonshommes de neige lumineux et jukebox interactif pour choisir la musique.

Il n'est pas nécessaire de parcourir tous ces lieux: pour de jeunes enfants, les lanternes et le Château-Neuf constituent déjà deux haltes marquantes.

**Horaires:** la Ville annonce un allumage à **17 h 30**, notamment sur le pont Aristide-Briand et au Château-Neuf, jusqu'à **22 h du dimanche au mercredi** et **minuit du jeudi au samedi**. L'office de tourisme mentionne un début des illuminations dès 17 h sans distinguer les lieux. Pour les lanternes, prévoyez la tombée de la nuit. L'agenda Bouger en Mayenne annonce une prolongation de 17 h à 2 h les nuits des 24 et 31 décembre, non précisée dans le programme municipal: confirmez ces horaires particuliers auprès de la Ville.

Avec de jeunes enfants, privilégiez le début de soirée pour éviter une sortie trop tardive.

## Les trois marchés de Noël: dates et horaires

<!-- article-image-body:01 -->

![Place du 11-Novembre à Laval après son réaménagement, lieu des marchés de Noël](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-01.webp)

*Photo: [Onca53](https://commons.wikimedia.org/wiki/File:Place_du_11-Novembre_(2026)_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

- **25 au 29 novembre, place du 11-Novembre:** premier marché de Noël, avec 19 exposants.
- **4 au 6 décembre, place du 11-Novembre:** marché des Lumières, avec une trentaine d'artisans-créateurs.
- **9 au 13 décembre, square de Boston:** second marché de Noël, avec environ 50 exposants, près de la grande roue.

Les deux marchés de Noël (25-29 novembre et 9-13 décembre) annoncent les mêmes horaires: **11 h-20 h le mercredi et le jeudi**, **11 h-23 h le vendredi et le samedi**, puis **10 h-20 h le dimanche**.

Le marché des créateurs ouvre **vendredi 4 décembre de 12 h à 22 h**, **samedi 5 de 9 h 30 à 22 h** et **dimanche 6 de 11 h à 20 h**.

Pour associer marché, roue et illuminations, les **5-6 décembre** ou les **12-13 décembre** sont de bons choix. Les 12 et 13 décembre, le marché se trouve directement à côté de la roue. **Les 7 et 8 décembre, aucun de ces trois marchés n'est annoncé**: les illuminations et la grande roue restent toutefois accessibles selon leurs horaires.

## Grande roue: tarifs et conditions pour les enfants

<!-- article-image-body:02 -->

![Kiosque du square de Boston à Laval, où est installée la grande roue de Noël](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-02.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_square_de_Boston_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La grande roue du **square de Boston** fonctionne du **21 novembre au 10 janvier**. Elle ouvre tous les jours:

- **Hors vacances scolaires:** de 14 h à 22 h du lundi au jeudi, de 14 h à minuit le vendredi, de 11 h à minuit le samedi et de 11 h à 22 h le dimanche.
- **Pendant les vacances scolaires:** 11 h-23 h, jusqu'à minuit les vendredis et samedis.

En cabine classique ou PMR, les tarifs annoncés sont de **6 € par adulte**, **4 € par enfant de moins de 10 ans** et **gratuit pour les moins de 2 ans**. Les moins de 10 ans doivent être accompagnés d'un adulte. Pour voir la ville illuminée depuis la roue, choisissez un créneau après 17 h 30.

La présence d'une cabine PMR est confirmée, mais les modalités concrètes d'embarquement sont à vérifier selon les besoins de la personne.

## Croisière des Lumières: horaires, prix et réservation

La croisière promenade sur le **Vallis Guidonis** part du **25 quai André-Pinçon**. Elle dure **1 h 15, de 16 h 45 à 18 h**, avec les commentaires du capitaine. Présentez-vous à **16 h 30**, devant le Cinéville: le programme municipal demande une arrivée quinze minutes avant le départ.

La période annoncée va du **25 novembre au 30 décembre**, mais les départs ne sont **pas quotidiens**. La [fiche de réservation de Laval Tourisme](https://www.laval-tourisme.com/offres/croisiere-des-lumieres-2026-laval-fr-6854586/) détaille notamment les **27-28 novembre**, **2-3, 5-6, 9, 12-13, 16-17, 20, 23 et 26-27 décembre**. Tous les jours jusqu'au 30 décembre n'y sont pas encore détaillés. Les **24 et 25 décembre sont exclus**: contrôlez le départ effectivement proposé avant d'organiser la journée. Le programme municipal prévoit une réservation obligatoire dix jours à l'avance auprès de Laval Tourisme. Pour un départ plus proche, demandez à l'office si une réservation reste possible; le calendrier affiché ne garantit pas de places libres. La navigation dépend également d'une météo favorable et d'un minimum de 25 participants.

Le tarif est de **12 € par personne**, gratuit pour les **moins de 2 ans**. Les billets sont annoncés **non repris et non échangés**. Il faut donc choisir la date avec soin.

Ne confondez pas cette promenade avec les **dîners-croisières**, proposés à partir de **58 € par adulte et 30 € par enfant de moins de 12 ans**, ou les soirées musicales à **73 € et 37 €**: ce sont des prestations et des horaires différents.

## Quel budget pour une famille de quatre personnes ?

Pour **2 adultes et 2 enfants de 6 et 9 ans**, hors repas, achats au marché et transport:

- **Promenade dans les rues illuminées:** sans billet d'entrée pour la promenade.
- **Grande roue:** **20 €** pour les quatre.
- **Croisière promenade:** **48 €** pour les quatre.
- **Grande roue et croisière:** **68 €** au total.

Le **samedi 12 décembre** permet en principe de combiner le marché du square de Boston, la roue et un départ de croisière annoncé, **à condition qu'il reste des places**. Pour une sortie plus souple avec de jeunes enfants, la promenade et éventuellement la roue évitent l'horaire fixe du bateau.

## Accès, poussette et besoins des bébés

Le réseau **TUL** annonce la **gratuité des transports les mercredis, week-ends et jours fériés**. Sa navette gratuite de centre-ville circule du lundi au samedi, mais n'est pas annoncée le dimanche. Vérifiez les horaires du retour si vous restez après les illuminations. Pour les déplacements au-delà de Laval, consultez notre [guide pour se déplacer en Mayenne avec des enfants sans voiture](/articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/).

La foule peut compliquer la circulation avec une poussette aux heures les plus fréquentées. Pour le **bateau**, les conditions d'embarquement et de rangement d'une poussette, ainsi que l'accessibilité, doivent être confirmées auprès de l'organisateur. Aucun micro-ondes public ni espace à langer propre à l'événement n'a été confirmé: prévoyez une solution pour le repas et le change du bébé.

## Où dormir pour profiter des Lumières ?

<!-- article-image-body:03 -->

![Façade de la gare ferroviaire de Laval, près des hébergements du centre-ville](/images/articles/2026/10/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere-body-03.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Laval_-_gare_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Pour une famille arrivant en train ou restant le week-end, l'[Hôtel et Apparts Marin à Laval](https://www.booking.com/hotel/fr/marin-laval.fr.html), près de la gare, propose des chambres et des appartements, dont certains avec cuisine. La fiche de réservation mentionne un lit bébé sur demande pour les 0 à 2 ans, mais comporte aussi une indication contradictoire sur sa disponibilité: faites confirmer cet équipement avant de réserver. Vérifiez la capacité du logement, le tarif et les conditions d'annulation pour vos dates.

Si vous prolongez votre séjour, notre [itinéraire de trois jours en Mayenne avec des enfants](/articles/voyages/mayenne-en-famille-pendant-3-jours-laval-sainte-suzanne-et-chateau-gontier/) propose aussi Sainte-Suzanne et Château-Gontier-sur-Mayenne.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/cuisine/halles-de-laval-en-famille-le-marche-qui-donne-des-idees-de-repas-pour-la-semaine/ | Halles de Laval en famille: le marché qui donne des idées de repas pour la semaine | cuisine | Laval, Mayenne, Pays de la Loire
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/saint-nicolas-2026-a-epinal-en-famille-defile-du-5-decembre-ou-marche-de-noel/ | Saint-Nicolas et marché de Noël 2026 à Épinal: horaires jusqu'au 3 janvier en famille | evenements | Épinal, Vosges, Grand Est
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | Lumières de Laval 2026 en famille: balade gratuite, marchés, roue et croisière | evenements | Laval, Mayenne, Pays de la Loire
- /articles/evenements/le-lait-a-la-loupe-a-laval-faut-il-reserver-avec-des-enfants/ | Le lait à la loupe à Laval: faut-il réserver avec des enfants? | evenements | Laval, Mayenne, Pays de la Loire
- /articles/voyages/mayenne-en-famille-pendant-3-jours-laval-sainte-suzanne-et-chateau-gontier/ | Mayenne en famille pendant 3 jours: Laval, Sainte-Suzanne et Château-Gontier | voyages | Laval, Mayenne, Pays de la Loire
- /articles/sorties/exposition-trafic-especes-laval-famille-2026/ | Trafic d’espèces à Laval: une enquête gratuite à vivre en famille | sorties | Laval, Mayenne, Pays de la Loire
- /articles/voyages/refuge-de-l-arche-en-famille-decouvrir-les-animaux-recueillis-et-preparer-sa-visite/ | Refuge de l’Arche en famille: découvrir les animaux recueillis et préparer sa visite | voyages | Château-Gontier-sur-Mayenne, Mayenne, Pays de la Loire
- /articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/ | Se déplacer en Mayenne avec des enfants sans voiture: bus, TAD et TER | vie-pratique | Mayenne, Pays de la Loire
- /articles/activites/grottes-de-saulges-en-famille-margot-ou-rochefort-selon-l-age/ | Grottes de Saulges en famille: découvrir Margot, Rochefort et le musée | activites | Thorigné-en-Charnie, Mayenne, Pays de la Loire
- /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants | evenements | Kingersheim, Haut-Rhin, Grand Est
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse

### Historique Radar lié

- opportunity | /articles/evenements/festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants/ | 2026-12-23T19:24:17.724Z
- opportunity | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-10-30T09:27:15.122Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-13T07:36:29.975Z
- refresh | /articles/evenements/lumieres-de-laval-2026-en-famille-marche-grande-roue-ou-croisiere/ | 2026-11-27T11:45:03.664Z
- opportunity | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-10-20T00:30:38.975Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
