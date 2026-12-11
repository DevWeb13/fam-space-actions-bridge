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
title: "Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ?"
subtitle: "Rungis, Bonneuil-sur-Marne et Fresnes: accès, horaires et conditions de prêt"
summary: "Trois ludothèques du Val-de-Marne pour jouer en famille: séances sans réservation à Bonneuil, prêt de jeux à Rungis et ateliers à Fresnes."
slug: ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux
status: published
publishedAt: 2026-11-22T21:57:15+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Val-de-Marne
  region: Île-de-France
topic:
  key: vie-pratique|val-de-marne|ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux|2026
  keywords:
    - ludothèque Val-de-Marne
    - prêt jeux famille 94
    - ludothèque Rungis Bonneuil Fresnes
image:
  src: /images/articles/2026/11/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux.webp
  alt: Une famille de quatre personnes joue à un jeu de société autour d'une table, photographie illustrative
sources:
  - title: Multithèque de Rungis, ludothèque
    url: https://multitheque.ville-rungis.fr/index.php
  - title: Multithèque de Rungis, venir à la ludothèque
    url: https://multitheque.ville-rungis.fr/ludotheque/venir
  - title: Ville de Bonneuil-sur-Marne, médiathèque-ludothèque Bernard-Ywanne
    url: https://www.ville-bonneuil.fr/90/loisirs-citoyennete/culture/mediatheque-ludotheque-bernard-ywanne.htm
  - title: Ville de Fresnes, ludothèque La Ludochouette
    url: https://www.fresnes94.fr/vos-activites/culture/ludotheque/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/index.md
  targetSha: 1e5c134f63c96d4ec2b15090934b4d2b0012bcf3
  targetUrl: /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/
  decision: Choisir une ludothèque proche de chez soi selon sa commune de résidence, l'âge des enfants, le coût et les conditions du jeu sur place ou du prêt.
  affiliationPotential: Aucune affiliation naturelle pour ces services municipaux de proximité.
  gsc:
    retrievedAt: 2026-12-11T06:45:42.150Z
    dataThrough: 2026-12-08
    signal: uncertain
    basis: "Visibilité récente : 96 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-27
    peakEnd: 2026-11-29
    recentStart: 2026-12-06
    recentEnd: 2026-12-08
    peakImpressions: 96
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.195
    focusQueries:
      - ludothèque
      - ludotheque rungis
      - ludothèque autour de moi
      - ludotheque
      - ludothèque rungis
---

## Mission retenue
Enrichir le guide des ludothèques du Val-de-Marne, actuellement limité à Rungis, Bonneuil et Fresnes.

## Pourquoi cette mission
Premier candidat rapidDrop du snapshot. La baisse de visibilité ne démontre pas une perte de classement. Lacune indépendante confirmée : absence du réseau municipal de trois ludothèques de Vitry-sur-Seine, dont les conditions d'accès, de prêt et les tarifs sont documentés officiellement.

## Décision du lecteur
Choisir une structure adaptée à son domicile, à l'âge de ses enfants et à son besoin de jouer sur place ou d'emprunter, sans déplacement inutile.

## Faits à traiter
Ajouter Vitry : accueil des familles vitriotes avec enfants jusqu'à 12 ans révolus, séance découverte d'une heure, accès sans réservation, adhésion familiale de 19,10 € et prêts à 1 €, 2 € ou 2,50 € selon le jeu, justificatifs et limites de fréquentation. Vérifier les trois adresses et horaires propres à chaque site, notamment pendant les vacances. À Rungis, préciser l'autonomie dès le CM1 avec autorisation parentale et distinguer accès et prêt réservé aux Rungissois. À Fresnes, préciser l'autorisation écrite nominative pour les accompagnateurs majeurs autres que les parents et le coût total adhésion plus carte de dix prêts, après contrôle des tarifs. Préserver les trois adresses existantes, horaires, téléphones, conditions de prêt et réserves sur les modalités non établies à Bonneuil. Présenter les choix par commune et besoin, sans prétendre couvrir tout le département.

## Sources de départ
- https://www.vitry94.fr/les-ludotheques-de-vitry-sur-seine/
- https://www.vitry94.fr/equipements/ludotheque-les-ptits-loups/
- https://www.vitry94.fr/equipements/ludotheque-les-oursons/
- https://multitheque.ville-rungis.fr/ludotheque/venir
- https://www.ville-bonneuil.fr/90/loisirs-citoyennete/culture/mediatheque-ludotheque-bernard-ywanne.htm
- https://www.fresnes94.fr/vos-activites/culture/ludotheque/

## Affiliation
Aucune offre naturelle : service municipal de proximité, conserver les liens institutionnels utiles.

## Continuations internes
Aucun lien supplémentaire indispensable identifié dans le catalogue ciblé. Ne pas développer les visites touristiques de Vincennes en cours.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/index.md

---
title: "Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ?"
subtitle: "Rungis, Bonneuil-sur-Marne et Fresnes: accès, horaires et conditions de prêt"
summary: "Trois ludothèques du Val-de-Marne pour jouer en famille: séances sans réservation à Bonneuil, prêt de jeux à Rungis et ateliers à Fresnes."
slug: ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux
status: published
publishedAt: 2026-11-22T21:57:15+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Val-de-Marne
  region: Île-de-France
topic:
  key: vie-pratique|val-de-marne|ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux|2026
  keywords:
    - ludothèque Val-de-Marne
    - prêt jeux famille 94
    - ludothèque Rungis Bonneuil Fresnes
image:
  src: "/images/articles/2026/11/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux.webp"
  alt: "Une famille de quatre personnes joue à un jeu de société autour d'une table, photographie illustrative"
sources:
  - title: Multithèque de Rungis, ludothèque
    url: https://multitheque.ville-rungis.fr/index.php
  - title: Multithèque de Rungis, venir à la ludothèque
    url: https://multitheque.ville-rungis.fr/ludotheque/venir
  - title: Ville de Bonneuil-sur-Marne, médiathèque-ludothèque Bernard-Ywanne
    url: https://www.ville-bonneuil.fr/90/loisirs-citoyennete/culture/mediatheque-ludotheque-bernard-ywanne.htm
  - title: Ville de Fresnes, ludothèque La Ludochouette
    url: https://www.fresnes94.fr/vos-activites/culture/ludotheque/
---

Pour découvrir des jeux en famille sans forcément les acheter, les ludothèques proposent des espaces où jouer sur place et, parfois, des prêts à domicile. Dans le Val-de-Marne, les conditions varient selon la commune: voici trois adresses et leurs particularités pour préparer votre visite.

## Rungis: près de 2 000 jeux et un service de prêt

Située **8 bis rue Sainte-Geneviève**, dans le parc de la mairie, la ludothèque de Rungis propose près de **2 000 jeux et 250 jouets**. Les espaces accueillent notamment les jeux d'imitation, de construction et de règles.

L'accès est **gratuit pour les Rungissois**. La [Multithèque de Rungis](https://multitheque.ville-rungis.fr/ludotheque/venir) précise aussi que la salle de jeux accueille les enfants scolarisés à Rungis, ceux fréquentant une crèche de la commune et les agents municipaux. Pour le prêt, **les Rungissois peuvent emprunter jusqu'à deux jeux pendant 28 jours**. Une carte de membre est nécessaire; la préinscription peut se faire en ligne, puis l'adhésion doit être validée sur place avec les justificatifs demandés. Si vous résidez ailleurs, renseignez-vous avant de venir.

**Horaires habituels:** mardi et vendredi de 16 h 15 à 18 h 30, mercredi et samedi de 14 h à 18 h 30. Fermeture le lundi, le jeudi et le dimanche.

**Téléphone:** 01 79 61 61 26.

## Bonneuil-sur-Marne: des séances sans réservation

Depuis mars 2025, la ludothèque est installée dans la **médiathèque-ludothèque Bernard-Ywanne**, **1 rue de la Commune**. Elle organise des séances de **1 h 30**, comprenant 1 h 15 de jeu et 15 minutes de rangement, **sans réservation**.

La [ville de Bonneuil-sur-Marne](https://www.ville-bonneuil.fr/90/loisirs-citoyennete/culture/mediatheque-ludotheque-bernard-ywanne.htm) indique les créneaux suivants:

- **Mardi, jeudi et vendredi:** 14 h à 15 h 30 et 16 h à 17 h 30.
- **Mercredi et samedi:** 10 h à 11 h 30, 14 h à 15 h 30, 15 h 30 à 17 h et 17 h à 18 h 30.

Ces séances ne correspondent pas à l'ensemble des horaires de la médiathèque. L'inscription est annoncée gratuite pour les résidents, les étudiants et les personnes travaillant sur le territoire de Grand Paris Sud Est Avenir (GPSEA); **20 €** pour les autres inscriptions. La page municipale ne précise pas clairement si une inscription est exigée pour chaque séance de jeu libre, ni les modalités d'un éventuel prêt à domicile: contactez l'établissement pour ces points.

**Téléphone:** 01 41 94 89 31.

## Fresnes: jeu libre, petite enfance et prêt payant

La **Ludochouette**, **23 bis rue Émile-Zola**, propose du **jeu libre du lundi au vendredi de 16 h 30 à 18 h 30**, y compris pendant les vacances selon la programmation municipale. Les enfants de moins de six ans doivent être accompagnés.

Hors vacances scolaires, les familles adhérentes peuvent participer à des accueils **0-3 ans accompagnés**, les mardis et jeudis de **9 h 30 à 11 h 30**. Des ateliers sont aussi proposés aux enfants plus grands. **Toutes les activités autres que le jeu libre nécessitent une préinscription.**

Pour emprunter des jeux, une adhésion familiale et une carte de prêt sont nécessaires. La [ville de Fresnes](https://www.fresnes94.fr/vos-activites/culture/ludotheque/) affiche:

- **37 € par an** pour les familles fresnoises ou résidant dans les communes éligibles de Grand-Orly Seine Bièvre.
- **67 € par an** pour les autres familles.
- **28 € pour dix prêts**, en supplément de l'adhésion, soit 2,80 € par prêt.

L'adhésion se fait sur place pendant les heures de jeu libre, avec un justificatif de domicile. Le règlement se fait **par chèque, sans carte bancaire**. Vérifiez le programme des ateliers et les éventuels changements pendant les vacances.

**Téléphone:** 01 49 84 57 32.

## Comment choisir selon votre besoin ?

Pour une **séance de jeu sans réservation**, Bonneuil propose des créneaux précis. Pour **emprunter des jeux**, Rungis est particulièrement intéressant pour les habitants de la commune; à Fresnes, prévoyez l'adhésion et la carte de prêt. Avec un **enfant de moins de trois ans**, les accueils accompagnés de Fresnes offrent un rendez-vous dédié, sur préinscription.

Avant le déplacement, consultez les horaires actualisés de la structure choisie, surtout pendant les vacances, et confirmez les conditions d'accès si vous n'habitez pas la commune.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Grand Nancy: où jouer en famille et emprunter des jeux | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/vie-pratique/ludotheques-dans-le-gers-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques dans le Gers: où jouer et emprunter des jeux en famille | vie-pratique | Auch, Gers, Occitanie
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | Ludothèque du Choletais: jouer sur place et emprunter en famille | parentalite | Cholet, Maine-et-Loire, Pays de la Loire
- /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | Ludothèques autour de Dinan: emprunter des jeux pour la maison | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/emprunter-des-jeux-a-tours-mirabeau-ou-la-maison-des-jeux/ | Emprunter des jeux à Tours: Mirabeau ou la Maison des Jeux? | vie-pratique | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/ | Ludothèque Ricochet à Sainte-Sigolène: jouer et emprunter en famille | vie-pratique | Sainte-Sigolène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/sorties/chateau-de-vincennes-en-famille-tarifs-parcours-et-conseils-de-visite/ | Château de Vincennes en famille: tarifs, parcours et conseils de visite | sorties | Vincennes, Val-de-Marne, Île-de-France
- /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ? | vie-pratique | Val-de-Marne, Île-de-France
- /articles/activites/mac-val-en-famille-a-vitry-sur-seine-visites-ateliers-et-conseils-pratiques/ | MAC VAL en famille à Vitry-sur-Seine: visites, ateliers et conseils pratiques | activites | Vitry-sur-Seine, Val-de-Marne, Île-de-France
- /articles/voyages/aeroport-d-orly-avec-des-enfants-metro-14-orlyval-ou-taxi/ | Rejoindre Orly en famille: métro 14, Orlyval ou taxi en 2026 | voyages | Orly, Val-de-Marne, Île-de-France
- /articles/evenements/monument-jeu-d-enfant-2026-au-chateau-de-vincennes-quel-atelier-choisir/ | Monument jeu d'enfant 2026 au château de Vincennes: quel atelier choisir ? | evenements | Vincennes, Val-de-Marne, Île-de-France
- /articles/evenements/exploradome-en-famille-fabriq-expo-tarifs-et-conseils-de-visite/ | Exploradôme en famille: Fabriq’Expo, tarifs et conseils de visite | evenements | Vitry-sur-Seine, Val-de-Marne, Île-de-France
- /articles/voyages/week-end-sans-voiture-a-joinville-le-pont-ou-dormir-et-quoi-faire-sur-les-bords-de-marne/ | Week-end sans voiture à Joinville-le-Pont: où dormir et quoi faire sur les bords de Marne | voyages | Joinville-le-Pont, Val-de-Marne, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/arriver-a-ajaccio-en-famille-sans-voiture-navette-taxi-et-bagages/ | Arriver à Ajaccio en famille sans voiture: navette, taxi et bagages | vie-pratique | Ajaccio, Corse-du-Sud, Corse
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/gare-de-perpignan-en-famille-correspondances-bagages-et-trajets-tardifs/ | Gare de Perpignan en famille: correspondances, bagages et trajets tardifs | vie-pratique | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/voyages/aeroport-d-orly-avec-des-enfants-metro-14-orlyval-ou-taxi/ | 2026-10-13T15:33:13.378Z
- refresh | /articles/voyages/aeroport-d-orly-avec-des-enfants-metro-14-orlyval-ou-taxi/ | 2026-11-08T13:32:47.773Z
- refresh | /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | 2026-11-10T03:33:47.847Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-11T22:30:20.462Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-26T09:34:30.693Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-09T12:50:22.314Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-24T19:32:32.814Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-au-chateau-de-vincennes-quel-atelier-choisir/ | 2026-10-09T18:35:04.031Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
