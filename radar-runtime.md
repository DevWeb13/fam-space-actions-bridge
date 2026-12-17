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
title: "Musée de la Romanité en famille: que découvrir avec les enfants à Nîmes?"
subtitle: Des mosaïques aux objets du quotidien, un parcours à composer selon l’âge et la curiosité
summary: Quels supports choisir et quelles œuvres regarder avec les enfants? Nos repères pour une visite en famille du Musée de la Romanité à Nîmes.
slug: musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes
status: published
publishedAt: 2026-12-08T12:23:47+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Nîmes
  department: Gard
  region: Occitanie
topic:
  key: voyages|nimes|musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes|2026
  keywords:
    - Musée de la Romanité en famille
    - Nîmes avec des enfants
    - musée enfants Gard
image:
  src: /images/articles/2026/12/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes.webp
  alt: Mosaïque de Penthée exposée au Musée de la Romanité à Nîmes
sources:
  - title: Ville de Nîmes, Musée de la Romanité
    url: https://www.nimes.fr/que-faire-a-nimes/culture/les-musees-le-planetarium/musee-de-la-romanite
  - title: Môm’Art, Le jeune public au Musée de la Romanité
    url: https://mom-art.org/le-jeune-public-au-musee-de-la-romanite/
  - title: Musée de la Romanité, dossier pédagogique sur l’architecture privée
    url: https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-ARCHI-PRIVEE_bd-p-1.pdf
  - title: Musée de la Romanité, dossier pédagogique sur la vie quotidienne
    url: https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-VIE-QUOTIDIENNE_pages_bd-2.pdf
  - title: Musée de la Romanité, offre culturelle pour les publics en situation de handicap 2026
    url: https://museedelaromanite.fr/content/uploads/2025/03/Publics-en-situation-de-handicap-2026.pdf
  - title: Musée de la Romanité, registre public d’accessibilité, tarifs au 1er avril 2025
    url: https://museedelaromanite.fr/content/uploads/2025/03/registre_public_access_05-2025.pdf
  - title: Nîmes Tourisme, Musée de la Romanité
    url: https://nimes-tourisme.com/explorer/nimes/culture-et-musees/fiche/musee-de-la-romanite/
  - title: Appart’City, Nîmes Arènes
    url: https://www.appartcity.com/fr/destinations/france/occitanie/nimes/nimes-arenes
affiliate:
  enabled: true
  type: travel
  destination: Nîmes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(12)/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/index.md
  targetSha: fd74569572c19953969294f4c1d18391bb2c09b5
  targetUrl: /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/
  decision: Choisir un support adapté à l'âge des enfants, calculer le budget réel et organiser l'arrivée au musée.
  affiliationPotential: Conserver Tiqets et Appart'City Collection Nîmes Arènes sur Booking.com.
  gsc:
    retrievedAt: 2026-12-17T04:52:00.000Z
    dataThrough: 2026-12-15
    signal: uncertain
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-09
    peakEnd: 2026-12-11
    recentStart: 2026-12-13
    recentEnd: 2026-12-15
    peakImpressions: 22
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - musée de la romanité
---

## Mission retenue
Compléter le guide familial du Musée de la Romanité à Nîmes.

## Pourquoi cette mission
Les trois premiers rapidDrop ont été traités aujourd'hui. La cause de la baisse du quatrième reste indéterminée. Lacunes indépendantes confirmées : prix du visioguide absent, validité journalière du billet et accès en transport non détaillés.

## Décision du lecteur
Choisir le support de visite, comparer les billets selon les âges et prévoir l'arrivée.

## Faits à traiter
Vérifier visioguide (registre officiel : 4 euros plein tarif, 3 euros réduit et enfant), billet valable la journée (Ville), visites guidées (12 euros adulte, 6 euros enfant, forfait famille 30 euros selon registre), accès T1/T2 et parking relais auprès du réseau. Comparer forfait famille 21 euros et billets séparés 24 euros pour deux adultes et deux enfants de 7 à 17 ans. Ne pas présumer que la réentrée est autorisée. Préserver Via Mini, livret, restriction premier dimanche, œuvres, durée, accessibilité, poussettes, tables à langer, horaires, images et crédits. Prix du pass Romanité divergent selon les sources : vérifier avant ajout.

## Sources de départ
- https://www.nimes.fr/que-faire-a-nimes/culture/les-musees-le-planetarium/musee-de-la-romanite
- https://museedelaromanite.fr/content/uploads/2025/03/registre_public_access_05-2025.pdf
- https://nimes-tourisme.com/explorer/nimes/culture-et-musees/fiche/musee-de-la-romanite/
- https://musees-occitanie.fr/musee/musee-de-la-romanite/

## Affiliation
Conserver Tiqets p988532 (offre coupe-file retrouvée au catalogue) et https://www.booking.com/hotel/fr/appart-39-city-nimes.fr.html : recherche par nom et slug confirme adresse 1 boulevard de Bruxelles, kitchenette, appartement supérieur une chambre et canapé-lit pour quatre, parking public proche. Tarifs et disponibilités par dates non vérifiés. Aucun lien officiel de réservation concurrent.

## Continuations internes
Conserver le guide Gard sans voiture après vérification de sa route. Le guide Nîmes avec bébé peut prendre le relais des conseils de séjour spécifiques aux nourrissons si utile.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(12)/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/index.md

---
title: "Musée de la Romanité en famille: que découvrir avec les enfants à Nîmes?"
subtitle: Des mosaïques aux objets du quotidien, un parcours à composer selon l’âge et la curiosité
summary: Quels supports choisir et quelles œuvres regarder avec les enfants? Nos repères pour une visite en famille du Musée de la Romanité à Nîmes.
slug: musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes
status: published
publishedAt: 2026-12-08T12:23:47+01:00
updatedAt: null
category: voyages
readingTime: 5
publicationOrigin: region
location:
  city: Nîmes
  department: Gard
  region: Occitanie
topic:
  key: voyages|nimes|musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes|2026
  keywords:
    - Musée de la Romanité en famille
    - Nîmes avec des enfants
    - musée enfants Gard
image:
  src: "/images/articles/2026/12/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes.webp"
  alt: "Mosaïque de Penthée exposée au Musée de la Romanité à Nîmes"
sources:
  - title: Ville de Nîmes, Musée de la Romanité
    url: https://www.nimes.fr/que-faire-a-nimes/culture/les-musees-le-planetarium/musee-de-la-romanite
  - title: Môm’Art, Le jeune public au Musée de la Romanité
    url: https://mom-art.org/le-jeune-public-au-musee-de-la-romanite/
  - title: Musée de la Romanité, dossier pédagogique sur l’architecture privée
    url: https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-ARCHI-PRIVEE_bd-p-1.pdf
  - title: Musée de la Romanité, dossier pédagogique sur la vie quotidienne
    url: https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-VIE-QUOTIDIENNE_pages_bd-2.pdf
  - title: Musée de la Romanité, offre culturelle pour les publics en situation de handicap 2026
    url: https://museedelaromanite.fr/content/uploads/2025/03/Publics-en-situation-de-handicap-2026.pdf
  - title: Musée de la Romanité, registre public d’accessibilité, tarifs au 1er avril 2025
    url: https://museedelaromanite.fr/content/uploads/2025/03/registre_public_access_05-2025.pdf
  - title: Nîmes Tourisme, Musée de la Romanité
    url: https://nimes-tourisme.com/explorer/nimes/culture-et-musees/fiche/musee-de-la-romanite/
  - title: Appart’City, Nîmes Arènes
    url: https://www.appartcity.com/fr/destinations/france/occitanie/nimes/nimes-arenes
affiliate:
  enabled: true
  type: travel
  destination: Nîmes
---
<!-- article-image-credit -->
*Photo: [Finoskov](https://commons.wikimedia.org/wiki/File:Pentheus_mosaic01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Face aux Arènes de Nîmes, le Musée de la Romanité permet aux enfants de découvrir l’Antiquité à travers des mosaïques, des objets familiers et des reconstitutions. Le parcours suit l’histoire locale depuis les populations gauloises jusqu’au Moyen Âge, avec des dispositifs multimédias pour replacer les vestiges dans leur décor.

Pour une première visite, quelques haltes suffisent à ouvrir la discussion: comment habitait-on, jouait-on ou écrivait-on autrefois? Voici des œuvres à regarder ensemble et des repères pour choisir un support adapté à vos enfants.

## Choisir un support selon l’âge

**Pour les 3-5 ans, Via Mini fait appel aux sens et à la manipulation.** Cette besace pédagogique contient notamment des puzzles, des jeux de construction et des objets tactiles. Des fiches guident les adultes, qui accompagnent eux-mêmes les enfants dans les collections. Comptez environ 45 minutes. La location coûte 3 €, en supplément de l’entrée adulte, sous réserve de disponibilité à l’accueil.

**Pour les 6-12 ans, le livret-jeux gratuit « Voyage à Nemausus » donne un fil à la découverte.** Les enfants explorent la Nîmes antique aux côtés du jeune Titus et de son père. C’est une option pour ceux qui aiment chercher sur papier, avec l’aide d’un adulte pour les plus jeunes lecteurs. Le [réseau Môm’Art présente ces supports familiaux](https://mom-art.org/le-jeune-public-au-musee-de-la-romanite/).

**Pour les 7-12 ans, le visioguide propose une aventure interactive dans les collections permanentes.** Sa location est distincte de l’entrée. Attention à la date choisie: la brochure d’accessibilité 2026 du musée indique que les visioguides ne sont pas proposés le premier dimanche du mois.

Avec une fratrie, un même détail de mosaïque peut intéresser le petit qui reconnaît un oiseau et l’aîné qui cherche ce qu’il représente. Inutile de multiplier les supports pour partager la visite.

## Une maison décorée jusque sous les pieds

La mosaïque de Penthée ornait le sol d’une vaste maison romaine découverte avenue Jean-Jaurès, à Nîmes, lors des fouilles précédant la construction d’un parking.

Avant de raconter la scène centrale, prenez du recul. Demandez à chacun de repérer un motif répété, puis approchez-vous pour chercher les oiseaux, les tresses et les personnages des quatre saisons. Le [dossier pédagogique du musée sur l’architecture privée](https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-ARCHI-PRIVEE_bd-p-1.pdf#page=14) détaille ces éléments.

Pourquoi consacrer autant de travail à un sol? L’œuvre permet de parler du décor d’une demeure aisée, sans laisser croire que tous les habitants vivaient dans un tel luxe.

Le récit central est à adapter à la sensibilité des enfants: il représente la mort de Penthée, tué par sa mère Agavé. Avec les plus petits, les animaux et les formes offrent déjà beaucoup à observer.

## Des jeux et un carnet venus de l’Antiquité

<!-- article-image-body:01 -->

![Présentation des collections permanentes consacrées à la vie quotidienne gallo-romaine au Musée de la Romanité](/images/articles/2026/12/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes-body-01.webp)

*Photo: [Stéphane Ramillon - Ville de Nîmes](https://commons.wikimedia.org/wiki/File:Vie_quotidienne_romaine_(parcours_permanent).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Après une grande mosaïque, un dé ou un pion ramène l’Antiquité à un geste familier. Le [dossier du musée sur la vie quotidienne](https://museedelaromanite.fr/content/uploads/2020/10/DOSSIER-PEDAGOGIQUE-VIE-QUOTIDIENNE_pages_bd-2.pdf#page=10) présente notamment un dé en os trouvé à Beaucaire, dans le Gard. Il évoque aussi les pions en verre et les plateaux gravés dans la pierre retrouvés par les archéologues.

Proposez aux enfants de comparer les formes et les matières avec leurs propres jeux. Puis posez cette question: retrouver les pièces suffit-il pour savoir jouer? Les règles antiques ne nous sont pas toutes parvenues. Reconnaître un objet de jeu ne permet donc pas toujours de reconstituer une partie.

Autre objet à chercher, le carnet de sept tablettes à écrire en ivoire, trouvé à Nîmes et daté du IIe siècle. Des trous permettaient de relier les tablettes et une cordelette maintenait le carnet fermé. Comment s’ouvrait-il? Comment tenait-il ensemble? Ces détails donnent aux enfants une petite enquête à mener devant l’objet.

## Garder une place pour les pauses

<!-- article-image-body:02 -->

![Vue sur les Arènes de Nîmes depuis le toit-terrasse du Musée de la Romanité](/images/articles/2026/12/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes-body-02.webp)

*Photo: [Odile Pascal](https://commons.wikimedia.org/wiki/File:Toit-terrasse_du_Mus%C3%A9e_de_la_Romanit%C3%A9_(vue_sur_les_Ar%C3%A8nes).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Pour une visite autonome avec des enfants d’âge scolaire, prévoyez environ une heure à une heure et demie, à ajuster selon leur intérêt. C’est un conseil de rythme, pas la durée d’un circuit imposé.

Môm’Art signale un espace de lecture et de détente dans les collections, des sièges le long du parcours et des marchepieds à demander aux agents devant les vitrines. Le bâtiment est accessible aux poussettes et les toilettes du rez-de-chaussée disposent de tables à langer.

Le jardin et le toit-terrasse peuvent prolonger la sortie si le temps s’y prête. Pour un besoin d’accessibilité particulier, la [brochure du musée pour 2026](https://museedelaromanite.fr/content/uploads/2025/03/Publics-en-situation-de-handicap-2026.pdf#page=6) détaille les ascenseurs, rampes et aides disponibles. Elle présente aussi les parcours du visioguide en langue des signes française, en français facile à lire et à comprendre et pour les personnes malvoyantes ou non voyantes, ce dernier se faisant avec un accompagnateur.

## Quel billet choisir?

Les tarifs publiés par la Ville et Nîmes Tourisme sont de **9 € par adulte et 3 € de 7 à 17 ans**, pour les collections permanentes et l’exposition temporaire. L’entrée est gratuite avant 7 ans. Le **forfait famille coûte 21 € pour deux adultes et deux enfants de 7 à 17 ans**. Des gratuités existent sur justificatif, notamment pour les personnes en situation de handicap et un accompagnant.

Pour une visite autonome, le [billet du Musée de la Romanité proposé sur Tiqets](https://www.tiqets.com/fr/activites-attractions-nimes-c66769/billets-pour-musee-de-la-romanite-coupe-file-p988532/) comprend les collections permanentes et l’exposition temporaire en cours. Le visioguide et la visite guidée sont exclus. Comparez le total proposé pour votre famille avec le forfait et les gratuités avant de réserver.

Si vous préférez une visite guidée ou un atelier, choisissez d’abord l’activité, son âge conseillé et son créneau dans le programme du musée. Une entrée seule ne réserve pas une animation accompagnée. Vérifiez aussi si l’entrée est déjà comprise dans le tarif de l’activité avant d’acheter un billet séparé.

## Venir en hiver

Le musée se trouve au **16 boulevard des Arènes, à Nîmes**. De novembre à mars, il ouvre de **10h à 18h, sauf le mardi**, avec une dernière entrée à **17h**. Il ferme le **25 décembre et le 1er janvier**.

D’avril à octobre, il ouvre tous les jours de 10h à 19h, avec une dernière entrée à 18h. Pour garder le temps de choisir un support et de faire plusieurs haltes, évitez d’arriver à la dernière heure d’ouverture.

## Passer une nuit près des Arènes

Pour intégrer la visite à un week-end à Nîmes, les [appartements de l’Appart’City Collection Nîmes Arènes sur Booking.com](https://www.booking.com/hotel/fr/appart-39-city-nimes.fr.html) offrent une option proche des Arènes, avec une cuisine équipée pour préparer les repas. Les appartements T2 et supérieurs accueillent jusqu’à quatre personnes, avec un lit double et un canapé-lit double. Vérifiez la catégorie et les couchages au moment de réserver.

Pour ajouter une excursion au séjour, notre [guide du Gard sans voiture avec des enfants](/articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/) aide à choisir les trajets et à anticiper le retour.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/premier-week-end-a-nimes-avec-un-bebe-ou-dormir-et-quoi-faire/ | Nîmes avec un bébé: Romanité, Jardins de la Fontaine et où dormir | parentalite | Nîmes, Gard, Occitanie
- /articles/sorties/tous-en-vadrouille-nimes-2026-famille/ | Tous en vadrouille à Nîmes: une visite-jeu en famille jusqu’au 23 août 2026 | sorties | Nîmes, Gard, Occitanie
- /articles/vie-pratique/visiter-le-gard-sans-voiture-avec-des-enfants-les-trajets-qui-fonctionnent/ | Visiter le Gard sans voiture avec des enfants: les trajets qui fonctionnent | vie-pratique | Gard, Occitanie
- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/pont-du-gard-a-petit-budget-comment-visiter-sans-payer-plus-que-necessaire/ | Pont du Gard à petit budget: comment visiter sans payer plus que nécessaire | bons-plans | Vers-Pont-du-Gard, Gard, Occitanie
- /articles/maison/maison-trop-chaude-dans-le-gard-garder-les-chambres-des-enfants-plus-fraiches/ | Maison trop chaude dans le Gard: garder les chambres des enfants plus fraîches | maison | Gard, Occitanie
- /articles/activites/musee-de-la-gendarmerie-nationale-a-melun-que-decouvrir-en-famille/ | Musée de la Gendarmerie nationale à Melun: que découvrir en famille? | activites | Melun, Seine-et-Marne, Île-de-France
- /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/ | Musée de la Romanité en famille: que découvrir avec les enfants à Nîmes? | voyages | Nîmes, Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/activites/seaquarium-du-grau-du-roi-en-famille-decouvrir-la-vie-marine-hors-saison/ | Seaquarium du Grau-du-Roi en famille: découvrir la vie marine hors saison | activites | Le Grau-du-Roi, Gard, Occitanie
- /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | Fougasse d’Aigues-Mortes: recette moelleuse à faire en famille | cuisine | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | Toussaint 2026 au Seaquarium: dates des jeux, âges et billets en famille | evenements | Le Grau-du-Roi, Gard, Occitanie
- /articles/activites/grotte-de-trabuc-en-famille-les-100-000-soldats-tarifs-et-visites/ | Grotte de Trabuc en famille: les 100 000 soldats, tarifs et visites | activites | Mialet, Gard, Occitanie
- /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | Monument jeu d’enfant à Aigues-Mortes: mini-sacre et escape game les 17 et 18 octobre 2026 | evenements | Aigues-Mortes, Gard, Occitanie
- /articles/evenements/foire-d-automne-de-saint-jean-du-gard-2026-en-famille-animations-et-conseils/ | Foire d'Automne de Saint-Jean-du-Gard 2026 en famille: animations et conseils | evenements | Saint-Jean-du-Gard, Gard, Occitanie
- /articles/voyages/ou-dormir-a-aigues-mortes-pour-visiter-a-pied-avec-des-enfants/ | Où dormir à Aigues-Mortes pour visiter à pied avec des enfants? | voyages | Aigues-Mortes, Gard, Occitanie
- /articles/sorties/bambouseraie-avec-de-jeunes-enfants-poussette-ou-balade-aerienne/ | Bambouseraie avec de jeunes enfants: poussette ou balade aérienne? | sorties | Générargues, Gard, Occitanie
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/voyages/un-week-end-a-montargis-en-famille-canaux-musee-et-balades-sans-voiture/ | Un week-end à Montargis en famille: canaux, musée et balades sans voiture | voyages | Montargis, Loiret, Centre-Val de Loire
- /articles/voyages/etang-de-biguglia-en-famille-observer-les-oiseaux-en-hiver/ | Étang de Biguglia en famille: observer les oiseaux en hiver | voyages | Haute-Corse, Corse
- /articles/voyages/bar-sur-aube-en-famille-un-week-end-entre-patrimoine-riviere-et-piscine/ | Bar-sur-Aube en famille: un week-end entre patrimoine, rivière et piscine | voyages | Bar-sur-Aube, Aube, Grand Est

### Historique Radar lié

- refresh | /articles/cuisine/fougasse-d-aigues-mortes-recette-moelleuse-a-faire-en-famille/ | 2026-12-13T19:36:13.273Z
- opportunity | /articles/evenements/monument-jeu-d-enfant-2026-a-aigues-mortes-mini-sacre-ou-escape-game-avec-les-enfants/ | 2026-10-10T17:38:43.806Z
- opportunity | /articles/evenements/toussaint-2026-au-seaquarium-du-grau-du-roi-quel-jeu-choisir/ | 2026-10-15T12:38:21.556Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
