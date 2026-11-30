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
title: "Festi di Natali 2026 à Bonifacio: le marché de Noël en famille"
subtitle: "Du 9 au 20 décembre: horaires, animations gratuites par âge et stationnement en Haute-Ville"
summary: "Marché de Noël de Bonifacio 2026: horaires, Père Noël, ateliers, parade du 20 décembre et parkings gratuits pour préparer une sortie familiale."
slug: festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-11-07T01:59:12+01:00
updatedAt: null
eventEndsAt: 2026-12-20
category: evenements
readingTime: 4
location:
  city: Bonifacio
  department: Corse-du-Sud
  region: Corse
topic:
  key: evenements|bonifacio|festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille|2026
  keywords:
    - Festi di Natali Bonifacio 2026
    - marché de Noël Bonifacio famille
    - Noël Corse-du-Sud enfants
image:
  src: /images/articles/2026/11/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille.webp
  alt: Le port et la citadelle illuminée de Bonifacio de nuit, vue de la ville où se déroule le marché
sources:
  - title: Office de tourisme de Bonifacio - Programme Festi di Natali 2026
    url: https://bonifacio.fr/a-voir-a-faire/agenda/les-temps-forts/festi-di-natali-programme/
  - title: Office de tourisme de Bonifacio - Marché de Noël Festi di Natali 2026
    url: https://bonifacio.fr/a-voir-a-faire/agenda/tout-lagenda/marche-de-noel-festi-di-natali-bonifacio-fr-5224250/
  - title: Agence du tourisme de la Corse - Festi di Natali
    url: https://www.visit-corsica.com/fr/Mon-sejour/Manifestations/Toutes-les-manifestations/FESTI-DI-NATALI
  - title: Office de tourisme de Bonifacio - Parkings
    url: https://bonifacio.fr/a-voir-a-faire/services-sur-place/les-parkings-de-bonifacio-bonifacio-fr-4276831/
  - title: Office de tourisme de Bonifacio - Horaires et accueil
    url: https://bonifacio.fr/office-de-tourisme-bonifacio/
  - title: Office de tourisme de Bonifacio - Inscription au blind test
    url: https://reservation.bonifacio.fr/buzzez-au-blind-test-de-noel-a-festi-di-natali.html
affiliate:
  enabled: true
  type: travel
  destination: Bonifacio
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille/index.md
  targetSha: 256051ce0e4120c8a92a7de80674804527df9b6c
  targetUrl: /articles/evenements/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille/
  decision: Choisir le jour et le week-end du marché selon l'âge des enfants, les animations gratuites et les possibilités de stationnement.
  affiliationPotential: Conserver les liens hébergement existants Booking.com et Abritel, vérifier leur pertinence hivernale; aucune billetterie nécessaire pour les animations gratuites.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-14
    peakEnd: 2026-11-20
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 141
    recentImpressions: 89
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Festi di Natali Bonifacio 2026
      - marché de Noël Bonifacio famille
      - Noël Corse-du-Sud enfants
---

<!-- article-image-credit -->
*Photo: [Bobcccp](https://commons.wikimedia.org/wiki/File:Port_et_citadelle_de_Bonifacio.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **9 au 20 décembre 2026**, Festi di Natali anime le quartier pisan de la Haute-Ville de Bonifacio. L'entrée et les animations annoncées sont gratuites. Entre les artisans, les spécialités corses et les concerts autour de la Halle de l'Arsenal, les familles peuvent choisir une simple promenade ou consacrer un après-midi aux activités des enfants.

## Horaires du marché de Noël

Le [programme officiel 2026](https://bonifacio.fr/a-voir-a-faire/agenda/les-temps-forts/festi-di-natali-programme/) indique une ouverture quotidienne à 11 h. Les fermetures varient:

- 9, 11, 12, 18 et 19 décembre: minuit.
- 10, 13, 14, 16 et 17 décembre: 21 h.
- 15 décembre: 22 h 30.
- 20 décembre: 20 h.

Un feu d'artifice est annoncé pour l'ouverture; vérifiez son horaire auprès de l'organisateur.

## Quel week-end choisir avec les enfants?

Les 12, 13, 19 et 20 décembre, le chalet du Père Noël accueille les enfants de 14 h à 18 h dans la Cour Carrée, près du sapin de huit mètres. Les promenades à poney sont annoncées de 12 h à 17 h, place Bir-Hakeim. Les ateliers pour enfants de 3 à 12 ans se déroulent à l'Espace Saint-Jacques, généralement de 13 h 30 à 18 h.

**Les 12 et 13 décembre:** choisissez l'école des lutins ou le cirque, de 13 h 30 à 18 h. La voltige aérienne est accessible dès 8 ans.

**Les 19 et 20 décembre:** jeux gonflables, maquillage et photos de 13 h 30 à 18 h. Le gonflable de la place Bir-Hakeim accueille les 2 à 12 ans; la luge à rouleaux est accessible dès 3 ans.

Le dimanche 20, les ateliers de préparation du défilé se terminent à 17 h. La parade participative commence à 17 h 30. Vérifiez sur place les capacités et modalités d'accès aux ateliers: une place n'est pas garantie.

Avec un bébé, privilégiez une promenade en journée ou en début de soirée. Avec des enfants plus grands, les ateliers et concerts permettent de prolonger la visite.

## Deux mercredis au cinéma et une soirée pour les plus grands

À l'Espace Saint-Jacques, les séances gratuites du 9 décembre proposent à 16 h Chien Bleu (30 min, dès 3 ans), puis à 17 h Le Corset (1 h 30, dès 8 ans). Le 16 décembre, Le Noël d'Ernest et Célestine est annoncé à 16 h (1 h 10, dès 3 ans), puis Billie à la croisée des mondes à 17 h 30 (1 h 50, dès 7 ans).

Pour les adolescents et les parents, le blind test du mardi 15 décembre propose quatre sessions d'une heure à partir de 18 h. Une [inscription gratuite par équipe](https://reservation.bonifacio.fr/buzzez-au-blind-test-de-noel-a-festi-di-natali.html) est recommandée, avec six joueurs maximum et un seul inscrit pour le groupe.

## Où stationner pour accéder au marché?

Le marché est en Haute-Ville, et non sur le port. Pendant les festivités, privilégiez les parkings gratuits P4 (face à la mairie) et P5 (cimetière marin). Montlaur est réservé aux abonnés résidents. Le stationnement sur le trottoir de la rue des Moulins et près des conteneurs enterrés de la Halle de l'Arsenal est interdit.

Consultez les [informations générales de stationnement](https://bonifacio.fr/a-voir-a-faire/services-sur-place/les-parkings-de-bonifacio-bonifacio-fr-4276831/) pour les autres parkings, notamment P3 en Haute-Ville et P1 et P2 vers le port. Ne présumez pas de leur gratuité ni du fonctionnement d'une navette saisonnière.

La montée depuis la Marine, les pavés et les différences de niveau peuvent fatiguer les petits. Un porte-bébé peut être préférable à une poussette. L'organisateur prévoit un accueil des personnes à mobilité réduite, sans garantir un parcours intégralement accessible.

## Repas, météo et budget

Les dépenses concernent principalement les achats et la restauration. Les stands gourmands ne garantissent ni menu pour bébé ni possibilité de réchauffer un petit pot ou un biberon. Emportez le nécessaire et renseignez-vous sur les toilettes et espaces de change.

Prévoyez des vêtements chauds: le marché est en plein air et le vent peut être marqué sur les hauteurs. En cas de pluie ou de vent fort, gardez la possibilité d'écourter la sortie.

Pour confirmer les conditions d'accès ou les changements de programme, contactez l'[office de tourisme](https://bonifacio.fr/office-de-tourisme-bonifacio/) au 04 95 73 11 88, bureau de la citadelle, 2 rue Fred-Scamaroni.

## Rester une nuit à Bonifacio

Si vous venez de loin, dormir sur place évite de reprendre la route après les illuminations. Comparez les [hôtels sur Booking.com](https://www.booking.com/city/fr/bonifacio.fr.html) ou les [locations avec cuisine sur Abritel](https://www.abritel.fr/d/17941/bonifacio). Vérifiez les ouvertures hivernales, les disponibilités à vos dates, les couchages et le stationnement avant de réserver.

Notre guide [où dormir à Bonifacio en famille](/articles/voyages/bonifacio-en-famille-ou-dormir-selon-votre-programme/) aide à choisir entre la citadelle et les hébergements plus éloignés. Retrouvez également les autres idées de visites dans notre [destination Bonifacio](https://www.fam-space.fr/destinations/corse/corse-du-sud/bonifacio/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille/index.md

---
title: "Festi di Natali 2026 à Bonifacio: le marché de Noël en famille"
subtitle: Du 9 au 20 décembre, chalets, animations et visite de la Haute-Ville avec les enfants
summary: Dates, animations, accès et conseils pour découvrir le marché de Noël de Bonifacio en famille du 9 au 20 décembre 2026.
slug: festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille
status: published
publishedAt: 2026-11-07T01:59:12+01:00
updatedAt: null
eventEndsAt: 2026-12-20
category: evenements
readingTime: 4
location:
  city: Bonifacio
  department: Corse-du-Sud
  region: Corse
topic:
  key: evenements|bonifacio|festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille|2026
  keywords:
    - Festi di Natali Bonifacio 2026
    - marché de Noël Bonifacio famille
    - Noël Corse-du-Sud enfants
image:
  src: "/images/articles/2026/11/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille.webp"
  alt: "Le port et la citadelle illuminée de Bonifacio de nuit, vue de la ville où se déroule le marché"
sources:
  - title: Office de tourisme de Bonifacio - Marché de Noël Festi di Natali 2026
    url: https://bonifacio.fr/a-voir-a-faire/agenda/tout-lagenda/marche-de-noel-festi-di-natali-bonifacio-fr-5224250/
  - title: Agence du tourisme de la Corse - Festi di Natali
    url: https://www.visit-corsica.com/fr/Mon-sejour/Manifestations/Toutes-les-manifestations/FESTI-DI-NATALI
  - title: Office de tourisme de Bonifacio - Parkings
    url: https://bonifacio.fr/a-voir-a-faire/services-sur-place/les-parkings-de-bonifacio-bonifacio-fr-4276831/
  - title: Office de tourisme de Bonifacio - Horaires et accueil
    url: https://bonifacio.fr/office-de-tourisme-bonifacio/
affiliate:
  enabled: true
  type: travel
  destination: Bonifacio
---
<!-- article-image-credit -->
*Photo: [Bobcccp](https://commons.wikimedia.org/wiki/File:Port_et_citadelle_de_Bonifacio.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **9 au 20 décembre 2026**, le quartier pisan de la Haute-Ville de Bonifacio accueille **Festi di Natali**, son marché de Noël. Chalets d'artisans, gourmandises corses, décorations et animations pour enfants donnent une autre ambiance à la citadelle. **L'entrée et la programmation annoncée sont gratuites**: vous pouvez venir pour une promenade en famille ou rester jusqu'aux illuminations.

## Que faire avec les enfants ?

Le marché rassemble créateurs, producteurs et stands gourmands dans les ruelles du quartier pisan et autour de la **Halle de l'Arsenal**. C'est l'occasion de chercher des cadeaux fabriqués localement et de goûter quelques spécialités.

Selon la [programmation 2026 publiée par l'office de tourisme](https://bonifacio.fr/a-voir-a-faire/agenda/tout-lagenda/marche-de-noel-festi-di-natali-bonifacio-fr-5224250/), la **Cour Carrée** retrouve un sapin décoré de huit mètres et un chalet du Père Noël. Une école des apprentis lutins est annoncée le premier week-end; maquillage féerique et photobooth sont prévus le second. Concerts, ateliers, parade et feu d'artifice figurent également au programme général.

**Toutes les animations ne se déroulent pas chaque jour.** La fiche de l'organisateur précise que le programme détaillé reste à venir: consultez-la avant de promettre une rencontre avec le Père Noël ou de choisir une date pour la parade. Les différentes fiches touristiques divergent aussi sur le nombre de chalets; mieux vaut ne pas retenir un chiffre définitif.

## Organiser la visite selon l'âge

**Avec un bébé ou un enfant de maternelle**, une promenade de jour ou en début de soirée est plus simple: quelques chalets, les décorations de la Cour Carrée, puis une pause gourmande. Pour voir le Père Noël, vérifiez d'abord ses créneaux.

**Avec des enfants plus grands**, vous pouvez prolonger la balade dans les ruelles et rester pour un atelier ou un concert, selon les horaires finalement publiés. Si vous attendez un spectacle du soir, prévoyez des vêtements chauds: le vent peut se faire sentir sur les hauteurs de Bonifacio.

## Comment accéder au marché ?

Le marché est installé **en Haute-Ville**, et non sur le port de plaisance situé en contrebas. Monter depuis la Marine peut être fatigant avec de jeunes enfants.

Les [informations de stationnement de l'office de tourisme](https://bonifacio.fr/a-voir-a-faire/services-sur-place/les-parkings-de-bonifacio-bonifacio-fr-4276831/) mentionnent notamment les parkings **P3 et P5 en Haute-Ville**, ainsi que P1 et P2 vers le port. Vérifiez les accès et éventuelles restrictions pendant les festivités. Ne comptez pas sans confirmation sur une navette saisonnière.

Les pavés, ruelles et différences de niveau peuvent rendre certains passages difficiles avec une poussette. Un porte-bébé peut être pratique. L'organisateur indique un accueil des personnes à mobilité réduite, mais ne décrit pas de parcours entièrement accessible: demandez un itinéraire adapté à l'office de tourisme si nécessaire.

## Repas, météo et budget

L'accès au marché est **gratuit**. Prévoyez seulement vos dépenses de restauration et d'achats. Des stands gourmands sont annoncés, sans garantie de menu pour les tout-petits ni de possibilité de réchauffer un biberon ou un petit pot. Emportez le nécessaire pour bébé et renseignez-vous sur les toilettes et les espaces de change, qui ne sont pas détaillés dans les informations publiées.

Le marché se déroule **en plein air**. Avec de jeunes enfants, gardez la possibilité d'écourter la visite en cas de pluie ou de vent fort.

## Rester une nuit pour profiter des illuminations

Si vous venez de loin, dormir à Bonifacio évite de reprendre la route après les animations du soir. Vous pouvez [comparer les hôtels de Bonifacio sur Booking.com](https://www.booking.com/city/fr/bonifacio.fr.html) ou [chercher une location familiale avec cuisine sur Abritel](https://www.abritel.fr/d/17941/bonifacio). Vérifiez l'ouverture en décembre, les disponibilités, le stationnement et la distance réelle jusqu'à la Haute-Ville avant de réserver.

Pour compléter le séjour, retrouvez notre [guide de Bonifacio en famille](https://www.fam-space.fr/destinations/corse/corse-du-sud/bonifacio/).

## Dates et renseignements pratiques

**Festi di Natali se déroule du mercredi 9 au dimanche 20 décembre 2026**, dans le quartier pisan de la Haute-Ville de Bonifacio. Les horaires détaillés et les créneaux des animations sont à confirmer auprès de l'[office de tourisme de Bonifacio](https://bonifacio.fr/office-de-tourisme-bonifacio/), au **04 95 73 11 88**. Son bureau de la citadelle se trouve au **2 rue Fred-Scamaroni**.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/patrimoine-jeux-bonifacio-famille-2026/ | Patrimoine en Jeux à Bonifacio: deux soirées gratuites en famille en août | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/voyages/bonifacio-en-famille-ou-dormir-selon-votre-programme/ | Bonifacio en famille: où dormir selon votre programme | voyages | Bonifacio, Corse-du-Sud, Corse
- /articles/activites/palais-fesch-a-ajaccio-decouvrir-la-peinture-en-famille/ | Palais Fesch à Ajaccio: découvrir la peinture en famille | activites | Ajaccio, Corse-du-Sud, Corse
- /articles/bons-plans/propriano-en-famille-une-chasse-au-tresor-gratuite-pour-decouvrir-la-ville/ | Propriano en famille: une chasse au trésor gratuite pour découvrir la ville | bons-plans | Propriano, Corse-du-Sud, Corse
- /articles/maison/termites-en-corse-du-sud-les-demarches-a-connaitre-pour-une-maison/ | Termites en Corse-du-Sud: les démarches à connaître pour une maison | maison | Ajaccio, Corse-du-Sud, Corse
- /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | Noël à Bayeux 2026 en famille: marché et Galopades | evenements | Bayeux, Calvados, Normandie
- /articles/evenements/releve-garde-ajaccio-famille-2026/ | Relève de la Garde impériale à Ajaccio 2026: dates et horaires | evenements | Ajaccio, Corse-du-Sud, Corse
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille/ | Festi di Natali 2026 à Bonifacio: le marché de Noël en famille | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/voyages/la-parata-et-les-iles-sanguinaires-en-famille-balades-et-sortie-en-mer/ | La Parata et les îles Sanguinaires en famille: balades et sortie en mer | voyages | Ajaccio, Corse-du-Sud, Corse
- /articles/cuisine/a-appietto-apprendre-a-faire-des-canistrelli-en-famille/ | À Appietto, apprendre à faire des canistrelli en famille | cuisine | Appietto, Corse-du-Sud, Corse
- /articles/vie-pratique/porto-vecchio-en-famille-sans-voiture-toute-l-annee/ | Porto-Vecchio en famille sans voiture, toute l’année | vie-pratique | Porto-Vecchio, Corse-du-Sud, Corse
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/bons-plans/filitosa-en-famille-quel-billet-choisir-et-combien-prevoir/ | Filitosa en famille: quel billet choisir et combien prévoir? | bons-plans | Sollacaro, Corse-du-Sud, Corse
- /articles/parentalite/place-en-creche-a-ajaccio-comment-deposer-un-dossier-et-augmenter-ses-chances-d-etre-pret/ | Place en crèche à Ajaccio: comment déposer un dossier et augmenter ses chances d'être prêt | parentalite | Ajaccio, Corse-du-Sud, Corse
- /articles/cuisine/marche-d-ajaccio-ou-food-tour-quelle-formule-choisir-avec-des-enfants/ | Marché d'Ajaccio ou food tour: quelle formule choisir avec des enfants? | cuisine | Ajaccio, Corse-du-Sud, Corse
- /articles/vie-pratique/location-de-voiture-a-ajaccio-avec-des-enfants-les-verifications-utiles-avant-de-reserver/ | Louer une voiture à Ajaccio: aéroport, stationnement et jours vraiment utiles | vie-pratique | Ajaccio, Corse-du-Sud, Corse
- /articles/evenements/cine-plage-saint-cyprien-lecci-2026/ | Ciné-Plage Lecci 2026: trois films gratuits à Saint-Cyprien | evenements | Lecci, Corse-du-Sud, Corse
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-10-30T15:36:05.374Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-14T12:29:40.480Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-29T10:31:17.436Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
