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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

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
  src: /images/articles/2026/11/festi-di-natali-2026-a-bonifacio-le-marche-de-noel-en-famille.webp
  alt: Le port et la citadelle illuminée de Bonifacio de nuit, vue de la ville où se déroule le marché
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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Actualiser le guide Festi di Natali à Bonifacio du 9 au 20 décembre 2026 avec le programme détaillé désormais disponible.

## Pourquoi cette mission
L'article sur master annonce encore que les horaires et le programme détaillé restent à venir. L'office de tourisme publie maintenant les créneaux, âges et conditions de stationnement. Cette lacune est indépendante du recul d'impressions, dont la cause reste inconnue. Les candidats Bayeux et Amnéville viennent d'être actualisés.

## Décision du lecteur
Choisir une date adaptée aux enfants et organiser une visite sans manquer les animations ni se retrouver devant un parking réservé aux résidents.

## Faits à traiter
- Horaires du marché selon les jours: ouverture à 11 h; fermeture à minuit le 9, les vendredis et samedis, à 21 h les 13, 14, 16 et jeudis, à 22 h 30 le 15, à 20 h le 20.
- Comparer les 12-13 décembre (école des lutins, cirque, voltige dès 8 ans) et les 19-20 décembre (gonflables, maquillage, parade le 20 à 17 h 30). Vérifier les créneaux et âges précis, les rencontres du Père Noël et les conditions d'inscription.
- Projections des 9 et 16 décembre: distinguer les séances dès 3 ans des films pour enfants plus grands.
- Parkings P4 et P5 gratuits pour les visiteurs; Montlaur réservé aux abonnés résidents pendant le marché. Ne pas généraliser la gratuité à tous les parkings.
- Préserver les conseils poussette, météo, repas bébé, accès Haute-Ville, gratuité des animations, images et crédits. Ne pas reprendre les horaires du feu d'artifice de 2025.

## Sources de départ
- Programme détaillé officiel: https://bonifacio.fr/a-voir-a-faire/agenda/les-temps-forts/festi-di-natali-programme/
- Fiche événement: https://bonifacio.fr/a-voir-a-faire/agenda/tout-lagenda/marche-de-noel-festi-di-natali-bonifacio-fr-5224250/
- Réservation blind test: https://reservation.bonifacio.fr/buzzez-au-blind-test-de-noel-a-festi-di-natali.html
- Stationnement général: https://bonifacio.fr/a-voir-a-faire/services-sur-place/les-parkings-de-bonifacio-bonifacio-fr-4276831/

## Affiliation
Conserver les pistes hébergement existantes pour les familles venant de loin; vérifier les ouvertures en décembre avant de recommander un établissement précis. Ne pas inventer de billet payant pour les animations gratuites.

## Continuations internes
Conserver la destination Bonifacio et utiliser le guide existant « Bonifacio en famille: où dormir selon votre programme » pour approfondir le choix du quartier, sans dupliquer ce guide.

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
