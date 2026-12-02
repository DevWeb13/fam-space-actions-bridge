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
title: "Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles"
subtitle: Ateliers sur inscription en novembre 2026 et Maison Câlins en accès libre pour les 0-5 ans
summary: Aux Pennes-Mirabeau, quatre ateliers gratuits en novembre 2026 et un accueil libre à Maison Câlins pour les enfants de 0 à 5 ans.
slug: maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles
status: published
publishedAt: 2026-10-16T14:09:03+02:00
updatedAt: 2026-11-09T20:29:50.563Z
category: parentalite
readingTime: 3
location:
  city: Les Pennes-Mirabeau
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: parentalite|les-pennes-mirabeau|maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles|2026
  keywords:
    - Maison des Parents Les Pennes-Mirabeau
    - Maison Câlins accueil enfants parents
    - ateliers parentalité gratuits Bouches-du-Rhône
image:
  src: /images/articles/2026/10/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles.webp
  alt: Vue générale des Pennes-Mirabeau depuis l'église Saint-Blaise, photographie de la commune sans lien avec les ateliers de la Maison des Parents
sources:
  - title: Ville des Pennes-Mirabeau - Présentation de la Maison des Parents
    url: https://pennes-mirabeau.org/index.php/def-mdp
  - title: Ville des Pennes-Mirabeau - Programme des ateliers parentalité
    url: https://pennes-mirabeau.org/index.php/actu-mdp/314-parentalite
  - title: Ville des Pennes-Mirabeau - Team Parents du 17 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/276-team17nov
  - title: Ville des Pennes-Mirabeau - Massage bébé du 19 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/286-massage19nov
  - title: Ville des Pennes-Mirabeau - Portage en écharpe du 24 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/288-portage24nov
  - title: Ville des Pennes-Mirabeau - Bien-être du 25 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/199-bien-etre25nov
  - title: Ville des Pennes-Mirabeau - Maison Câlins
    url: https://www.pennes-mirabeau.org/index.php/infos-mdp/134-calins
  - title: Ville des Pennes-Mirabeau - Convention Maison Câlins 2024-2026
    url: https://www.pennes-mirabeau.org/images/pdf/ville/delib2023/12/266x23.pdf
  - title: Ville des Pennes-Mirabeau - Horaires de la Maison des Parents
    url: https://www.pennes-mirabeau.org/index.php/mdp
  - title: Ville des Pennes-Mirabeau - Guide municipal 2025-2026
    url: https://pennes-mirabeau.org/images/pdf/actu/25-26guide.pdf
reviewAt: 2026-11-26
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(10)/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/index.md
  targetSha: 0267546d94e25fa91cf9a2526b63cf1cd5285232
  targetUrl: /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/
  decision: Choisir un atelier gratuit de décembre adapté à l'âge de son enfant et s'y inscrire à temps, ou venir librement à Maison Câlins aux bons horaires sans confondre les deux accueils.
  affiliationPotential: "Aucune affiliation naturelle : service municipal gratuit de soutien à la parentalité et d'accueil des jeunes enfants."
  gsc:
    retrievedAt: 2026-12-02T06:34:21.007Z
    dataThrough: 2026-11-29
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-16
    peakEnd: 2026-11-22
    recentStart: 2026-11-23
    recentEnd: 2026-11-29
    peakImpressions: 49
    recentImpressions: 37
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Maison des Parents Les Pennes-Mirabeau
      - Maison Câlins accueil enfants parents
      - ateliers parentalité gratuits Bouches-du-Rhône
---

## Mission retenue
Actualiser le guide de la Maison des Parents et de Maison Câlins, parc Saint-Georges, impasse Merlusse, quartier de La Gavotte aux Pennes-Mirabeau. La Maison propose des ateliers parents-enfants sur inscription ; Maison Câlins est un LAEP gratuit en accueil libre pour les 0-5 ans, pas une crèche.

## Pourquoi cette mission
Les seuls ateliers détaillés dans l'article actuel se sont terminés en novembre, alors que la Ville publie quatre ateliers gratuits en décembre, dont le premier le 7. Le diagnostic GSC demeure incertain : il ne prouve aucune perte de classement. L'amélioration est justifiée indépendamment par les rendez-vous datés, les âges concernés et la réservation obligatoire. Les autres candidats en tête de liste (Paris, Metz, Chambéry, Reims et Chartres) viennent d'être actualisés ; ne pas leur appliquer un rafraîchissement artificiel.

## Décision du lecteur
Choisir selon l'âge et l'envie de l'enfant, réserver la séance sur la fiche officielle et distinguer un atelier ponctuel du créneau sans inscription de Maison Câlins.

## Faits à traiter
- **Lundi 7 décembre, 16 h 30-17 h 30 :** massage bébé, parents avec enfants **0-3 ans**, animé par une infirmière puéricultrice ; gratuit, formulaire de réservation sur la fiche de la Ville.
- **Mardi 15 décembre, 16 h 30-18 h :** goûter partagé de Noël, ouvert aux familles ; gratuit, **réservation obligatoire** via le formulaire officiel.
- **Lundi 21 décembre, 10 h-11 h :** éveil musical et comptines de Noël pour parents avec enfants **0-6 ans** ; gratuit, réservation obligatoire.
- **Mardi 22 décembre, 15 h-16 h 30 :** découvertes créatives (collage, peinture et Noël), pour parents et enfants **1-6 ans** ; gratuit, réservation obligatoire.
- **Vigilance calendrier :** sur les fiches du 21 et du 22, l'intitulé de date en tête et l'agenda municipal concordent sur **lundi 21** et **mardi 22**, mais le texte descriptif dit par erreur « mercredi ». Ne pas recopier cette contradiction ; faire confirmer par la Maison au 04 91 67 17 31 en cas de doute.
- Préserver l'adresse, les contacts, les âges, les conditions d'accueil libre de Maison Câlins (lundi et jeudi 9 h-12 h selon sa fiche), la distinction avec les ateliers, la prudence sur les horaires contradictoires de la Maison des Parents, la photo, son crédit et les informations pratiques toujours utiles. Remplacer le programme périmé de novembre, sans effacer l'information de fond.

## Sources de départ
- Ville des Pennes-Mirabeau, atelier massage bébé 7 décembre : https://pennes-mirabeau.org/index.php/agenda/286-massage7dec
- Ville des Pennes-Mirabeau, goûter partagé 15 décembre : https://pennes-mirabeau.org/index.php/agenda/200-gouter15dec
- Ville des Pennes-Mirabeau, éveil musical 21 décembre : https://pennes-mirabeau.org/index.php/agenda/262-eveil21dec
- Ville des Pennes-Mirabeau, découvertes créatives 22 décembre : https://pennes-mirabeau.org/index.php/agenda/74-famill22dec
- Agenda officiel des manifestations : https://pennes-mirabeau.org/index.php/agenda?filter_category=2&filter_from=2026-11-28
- Présentation et accueil de Maison Câlins : https://www.pennes-mirabeau.org/index.php/infos-mdp/134-calins

## Affiliation
Aucune offre commerciale pertinente, et aucun hébergement à ajouter à un service de proximité pour les parents.

## Continuations internes
- Donner un accès clair au formulaire propre à chaque atelier, avec l'âge et le caractère obligatoire de l'inscription ; ne pas supposer qu'il reste des places.
- Préserver un renvoi distinct vers Maison Câlins, sans présenter les horaires d'un atelier comme des horaires d'accueil libre.
- Ne pas créer de nouvel article pour quatre ateliers du même lieu : actualiser celui-ci et prévoir de retirer les dates une fois passées.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(10)/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/index.md

---
title: "Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles"
subtitle: Ateliers sur inscription en novembre 2026 et Maison Câlins en accès libre pour les 0-5 ans
summary: Aux Pennes-Mirabeau, quatre ateliers gratuits en novembre 2026 et un accueil libre à Maison Câlins pour les enfants de 0 à 5 ans.
slug: maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles
status: published
publishedAt: 2026-10-16T14:09:03+02:00
updatedAt: 2026-11-09T20:29:50.563Z
category: parentalite
readingTime: 3
location:
  city: Les Pennes-Mirabeau
  department: Bouches-du-Rhône
  region: Provence-Alpes-Côte d’Azur
topic:
  key: parentalite|les-pennes-mirabeau|maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles|2026
  keywords:
    - Maison des Parents Les Pennes-Mirabeau
    - Maison Câlins accueil enfants parents
    - ateliers parentalité gratuits Bouches-du-Rhône
image:
  src: /images/articles/2026/10/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles.webp
  alt: Vue générale des Pennes-Mirabeau depuis l'église Saint-Blaise, photographie de la commune sans lien avec les ateliers de la Maison des Parents
sources:
  - title: Ville des Pennes-Mirabeau - Présentation de la Maison des Parents
    url: https://pennes-mirabeau.org/index.php/def-mdp
  - title: Ville des Pennes-Mirabeau - Programme des ateliers parentalité
    url: https://pennes-mirabeau.org/index.php/actu-mdp/314-parentalite
  - title: Ville des Pennes-Mirabeau - Team Parents du 17 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/276-team17nov
  - title: Ville des Pennes-Mirabeau - Massage bébé du 19 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/286-massage19nov
  - title: Ville des Pennes-Mirabeau - Portage en écharpe du 24 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/288-portage24nov
  - title: Ville des Pennes-Mirabeau - Bien-être du 25 novembre
    url: https://pennes-mirabeau.org/index.php/agenda/199-bien-etre25nov
  - title: Ville des Pennes-Mirabeau - Maison Câlins
    url: https://www.pennes-mirabeau.org/index.php/infos-mdp/134-calins
  - title: Ville des Pennes-Mirabeau - Convention Maison Câlins 2024-2026
    url: https://www.pennes-mirabeau.org/images/pdf/ville/delib2023/12/266x23.pdf
  - title: Ville des Pennes-Mirabeau - Horaires de la Maison des Parents
    url: https://www.pennes-mirabeau.org/index.php/mdp
  - title: Ville des Pennes-Mirabeau - Guide municipal 2025-2026
    url: https://pennes-mirabeau.org/images/pdf/actu/25-26guide.pdf
reviewAt: 2026-11-26
---

<!-- article-image-credit -->
*Photo: [kallerna](https://commons.wikimedia.org/wiki/File:Les_Pennes-Mirabeau.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Aux Pennes-Mirabeau, dans le quartier de La Gavotte, la Maison des Parents propose des informations, des échanges et des ateliers gratuits aux familles. Dans les mêmes locaux, **Maison Câlins** accueille librement les enfants de 0 à 5 ans accompagnés. **Les ateliers nécessitent une inscription; Maison Câlins est sans inscription.**

## Les ateliers gratuits de novembre 2026

Créée par la Ville avec la CAF des Bouches-du-Rhône, la [Maison des Parents](https://pennes-mirabeau.org/index.php/def-mdp) accueille les parents d'enfants de différents âges, jusqu'à l'adolescence, et les futurs parents selon les rendez-vous. Elle met aussi de la documentation à disposition.

Quatre ateliers sont annoncés par la Ville:

- **Mardi 17 novembre, de 18h à 20h:** Team Parents, échange pour parents et futurs parents autour de la confiance et de la relation parent-enfant.
- **Jeudi 19 novembre, de 16h30 à 17h30:** massage bébé avec une infirmière puéricultrice, pour les parents accompagnés d'un enfant de 0 à 1 an.
- **Mardi 24 novembre, de 16h à 17h30:** portage en écharpe, pour parents et futurs parents. Apportez votre écharpe ou porte-bébé si vous en avez un; l'intervenante dispose de matériel à proposer.
- **Mercredi 25 novembre, de 14h30 à 16h30:** atelier bien-être pour mamans et futures mamans. Prévoir un petit coussin et un plaid.

**Ateliers gratuits, sur inscription obligatoire, dans la limite des places disponibles.** Contactez la Maison des Parents au **04 91 67 17 31** pour les modalités et les places restantes. Le programme évolue au fil des mois.

## Maison Câlins: accueil libre des 0-5 ans

**Maison Câlins** est un lieu d'accueil enfants-parents (LAEP) gratuit pour les enfants de la naissance à 5 ans, accompagnés d'un parent ou d'un adulte référent. L'accueil est **sans inscription, anonyme et confidentiel**.

Jeux, livres, coin bébé et espaces de motricité sont proposés. La visite peut durer quelques minutes ou une partie de la matinée; l'adulte reste avec l'enfant. **Ce n'est pas une crèche ni un mode de garde.**

La [fiche municipale actuelle de Maison Câlins](https://www.pennes-mirabeau.org/index.php/infos-mdp/134-calins) indique **lundi et jeudi, de 9h à 12h**, comme la convention municipale 2024-2026. Pour confirmer l'accueil avant une première visite, appelez le **06 27 41 15 19**.

## Adresse et horaires de la Maison des Parents

**Adresse commune:** parc Saint-Georges, impasse Merlusse, quartier de La Gavotte, 13170 Les Pennes-Mirabeau.

**Maison des Parents:** maisondesparents@vlpm.com; **04 91 67 17 31** pour les ateliers ou **06 84 20 53 69** indiqué dans la présentation générale.

Les documents municipaux divergent sur les horaires d'accueil hors ateliers. La [page municipale](https://www.pennes-mirabeau.org/index.php/mdp) indique **lundi, mardi et jeudi de 14h à 18h**, **mercredi de 13h à 18h**, fermeture le vendredi. Le guide municipal 2025-2026 affiche plutôt **lundi, mardi et jeudi de 13h à 17h30**, **mercredi de 9h à 12h puis de 13h à 17h30**. Confirmez par téléphone avant de venir hors atelier.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/parentalite/l-ilot-des-familles-a-tarbes-quels-ateliers-pour-les-parents-d-enfants-de-0-a-6-ans/ | L'îlot des Familles à Tarbes: quels ateliers pour les parents d'enfants de 0 à 6 ans? | parentalite | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/sorties/musee-calisson-aix-visite-enfants-2026/ | Musée du Calisson à Aix-en-Provence: une enquête gourmande pour les enfants en 2026 | sorties | Aix-en-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/parentalite/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/ | Parents d’ados dans l’Yonne: contacter la Maison des adolescents | parentalite | Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/sorties/carrieres-des-lumieres-avec-des-enfants-choisir-son-spectacle-et-preparer-la-visite/ | Carrières des Lumières avec des enfants: choisir son spectacle et préparer la visite | sorties | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-a-aix-en-provence-2026-en-famille-marches-santons-ou-maneges/ | Noël à Aix-en-Provence 2026 en famille: marchés, santons et manèges | evenements | Aix-en-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/parentalite/la-maison-des-petits-pas-a-troyes-un-lieu-pour-souffler-avec-son-jeune-enfant/ | La Maison des Petits Pas à Troyes: un lieu pour souffler avec son jeune enfant | parentalite | Troyes, Aube, Grand Est
- /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles | parentalite | Les Pennes-Mirabeau, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/cassis-en-famille-hors-saison-calanques-en-bateau-et-balades/ | Cassis en famille hors saison: calanques en bateau et balades | voyages | Cassis, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/chateau-d-if-a-marseille-en-famille-bateau-visite-et-tarifs/ | Château d'If à Marseille en famille: bateau, visite et tarifs | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/pont-de-gau-en-famille-en-automne-et-en-hiver-flamants-roses-et-marais/ | Pont de Gau en famille en automne et en hiver: flamants roses et marais | voyages | Saintes-Maries-de-la-Mer, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | Tous en Sons ! 2026 à Marseille: spectacles enfants, âges et tarifs | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/saint-remy-de-provence-en-famille-glanum-musees-et-entrees-gratuites/ | Saint-Rémy-de-Provence en famille: Glanum, musées et entrées gratuites | bons-plans | Saint-Rémy-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/arles-en-famille-a-petit-budget-quelles-visites-et-quel-pass-choisir/ | Arles en famille à petit budget: quelles visites et quel pass choisir? | bons-plans | Arles, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | Foire aux santons de Marseille 2026: horaires et visite en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-de-la-mer-2026-a-marseille-avec-des-enfants-quelle-escale-choisir-le-18-octobre/ | Fête de la mer 2026 à Marseille avec des enfants: quelle escale choisir? | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/evenements/mucem-a-la-toussaint-2026-quelle-activite-en-ribambelle-choisir-selon-l-age/ | Mucem à la Toussaint 2026: le programme En Ribambelle avec des enfants | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d'Azur
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire

### Historique Radar lié

- refresh | /articles/bons-plans/arles-en-famille-a-petit-budget-quelles-visites-et-quel-pass-choisir/ | 2026-11-07T18:35:07.024Z
- refresh | /articles/bons-plans/arles-en-famille-a-petit-budget-quelles-visites-et-quel-pass-choisir/ | 2026-11-22T18:35:15.280Z
- opportunity | /articles/evenements/fete-de-la-mer-2026-a-marseille-avec-des-enfants-quelle-escale-choisir-le-18-octobre/ | 2026-10-06T16:58:51.946Z
- opportunity | /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | 2026-10-23T15:29:55.218Z
- refresh | /articles/evenements/foire-aux-santons-de-marseille-2026-en-famille-quand-venir-et-que-voir/ | 2026-11-18T02:27:50.959Z
- refresh | /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | 2026-11-09T20:29:50.656Z
- opportunity | /articles/evenements/mucem-a-la-toussaint-2026-quelle-activite-en-ribambelle-choisir-selon-l-age/ | 2026-10-04T10:54:39.216Z
- opportunity | /articles/evenements/noel-a-aix-en-provence-2026-en-famille-marches-santons-ou-maneges/ | 2026-10-25T15:16:03.590Z
- opportunity | /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | 2026-10-31T13:29:50.851Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
