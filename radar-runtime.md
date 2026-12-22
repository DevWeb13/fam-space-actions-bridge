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
title: "Luminiscence à Lille en famille: préparer sa soirée à la Treille"
subtitle: Déroulement, placement et budget pour découvrir L’Odyssée Céleste avec des enfants
summary: À Lille, L’Odyssée Céleste mêle projections et musique dans la cathédrale. Les repères pour choisir sa séance et préparer une sortie avec des enfants.
slug: luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille
status: published
publishedAt: 2026-11-30T02:40:56+01:00
updatedAt: null
eventEndsAt: 2027-01-02
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Lille
  department: Nord
  region: Hauts-de-France
topic:
  key: evenements|lille|luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille|2026
  keywords:
    - Luminiscence Lille en famille
    - L’Odyssée Céleste
    - Notre-Dame-de-la-Treille
image:
  src: /images/articles/2026/11/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille.webp
  alt: Nef de la cathédrale Notre-Dame-de-la-Treille à Lille, lieu du spectacle Luminiscence
sources:
  - title: "Ville de Lille: Luminiscence Lille, L’Odyssée Céleste, prolongation"
    url: https://www.lille.fr/Evenements/Luminiscence-Lille-2-L-Odyssee-Celeste-Prolongation
  - title: "Luminiscence Lille: programme et FAQ de l’organisateur"
    url: https://luminiscence.com/lille/
  - title: "Fever: programme, placement et tarifs de L’Odyssée Céleste"
    url: https://feverup.com/m/665752
  - title: "Ville de Lille: les toilettes publiques"
    url: https://www.lille.fr/Vivre-a-Lille/La-proprete/Les-toilettes-publiques
  - title: "Accor: Aparthotel Adagio Lille Centre Grand Place"
    url: https://all.accor.com/hotel/A0W9/index.fr.shtml
affiliate:
  enabled: true
  type: travel
  destination: Lille
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/index.md
  targetSha: de8e129f685bf93cc7641420c19159a3f98ea557
  targetUrl: /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/
  decision: Choisir parmi les dernières séances de L'Odyssée Céleste à Lille celle qui convient à l'âge et à la fatigue de l'enfant, avec la catégorie Or ou Argent et le budget familial réel
  affiliationPotential: Conserver le lien Tiqets billets déjà présent et le lien Booking.com de l'Aparthotel Adagio Lille Centre Grand Place, dont l'identité, l'appartement pour quatre personnes et la cuisine équipée sont corroborés par la recherche web; revérifier prix, disponibilité et annulation aux dates choisies, sans les affirmer
  gsc:
    retrievedAt: 2026-12-22T01:23:07.596Z
    dataThrough: 2026-12-20
    signal: needs_query_check
    basis: "Visibilité récente : 58 impressions sur trois jours, puis 20 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-01
    peakEnd: 2026-12-03
    recentStart: 2026-12-18
    recentEnd: 2026-12-20
    peakImpressions: 58
    recentImpressions: 20
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Luminiscence Lille en famille
      - L’Odyssée Céleste
      - Notre-Dame-de-la-Treille
---

## Mission retenue
Refresh de l'article Luminiscence à Lille, L'Odyssée Céleste à la cathédrale Notre-Dame-de-la-Treille, prolongation annoncée jusqu'au 2 janvier 2027.

## Pourquoi cette mission
Le signal Search Console est une baisse rapide d'impressions, cause non établie: il ne justifie rien à lui seul. La lacune indépendante est datée et immédiate. L'article, publié le 30 novembre 2026, ne liste aucune des séances restantes et se contente d'horaires variables et d'une première séance à privilégier, alors que la fin de la prolongation approche et que les séances du samedi commencent tard. Ses exemples de tarifs datent du 30 novembre et ne distinguent pas les catégories Or et Argent, qui n'ont pas le même prix. Une famille qui décide cette semaine ne peut donc ni choisir sa soirée ni estimer son budget de façon fiable.

## Décision du lecteur
Savoir quelles soirées restent réellement réservables avant le 2 janvier 2027, lesquelles sont compatibles avec un enfant qui se couche tôt, quelle catégorie choisir selon que l'enfant regarde les projections ou les chanteurs, et combien coûtera la sortie pour sa famille.

## Faits à traiter
- Établir la liste exacte des séances restantes dans le sélecteur de billets Fever de l'organisateur, et la réconcilier avec le calendrier de la Ville de Lille relu le 22 décembre 2026, qui liste le 23 décembre de 19 h 15 à 22 h, le 26 décembre de 20 h 45 à 23 h 30, le 30 décembre de 19 h 15 à 22 h et le 2 janvier de 20 h 45 à 23 h 30. Des reprises de la billetterie mentionnent aussi des séances les 22 et 29 décembre: ne les reprendre que si le sélecteur officiel les confirme, et expliquer l'écart si les deux sources officielles divergent.
- Donner les heures de début de chaque séance, pas seulement les plages du calendrier municipal, en distinguant les soirées de semaine des samedis tardifs, avec la conséquence concrète pour un jeune enfant.
- Actualiser les tarifs par catégorie Or et Argent et par âge, avec la date de relevé, et recalculer les exemples familiaux. Ne pas présenter le prix d'appel comme le tarif de chaque participant.
- Préserver ce qui reste vrai et utile: déambulation d'environ vingt minutes puis spectacle assis de quarante-cinq minutes, Chœur de Chambre Septentrion en direct, aucun âge minimum avec gratuité des 2 ans et moins sur les genoux, cathédrale non chauffée, pas de toilettes sur place, sortie définitive, effets lumineux, accessibilité en fauteuil roulant, et consignes d'arrivée différentes selon le vendeur du billet.
- Revérifier l'hébergement déjà présent selon la règle du runtime: fiche partenaire exacte d'abord, repli par recherche web si l'accès direct est bloqué, identité et capacité pour quatre personnes avec cuisine, prix et annulation seulement en formulation conditionnelle si non établis pour les dates.

## Sources de départ
- Ville de Lille, prolongation et calendrier: https://www.lille.fr/Evenements/Luminiscence-Lille-2-L-Odyssee-Celeste-Prolongation
- Organisateur, programme et FAQ: https://luminiscence.com/lille/
- Billetterie Fever, séances et tarifs par catégorie: https://feverup.com/m/665752
- Ville de Lille, toilettes publiques: https://www.lille.fr/Vivre-a-Lille/La-proprete/Les-toilettes-publiques

## Affiliation
Conserver le lien Tiqets billets déjà dans l'article, en comparant le total familial, la séance et la catégorie avec la grille Fever actualisée, sans garantir l'égalité des montants. Conserver le lien Booking.com de l'Aparthotel Adagio Lille Centre Grand Place: la recherche web du 22 décembre 2026 corrobore l'établissement, l'appartement pour quatre personnes et la cuisine équipée; prix, disponibilité et conditions d'annulation restent à vérifier aux dates des billets. Ne pas ajouter de lien de réservation officiel concurrent.

## Continuations internes
- Le guide existant du titre de transport gratuit pour les moins de 18 ans à Lille, déjà lié dans l'article, prend le relais sur les déplacements: ne pas redévelopper ce sujet.
- Ne pas créer de nouvel article sur la prolongation: ce refresh couvre la fin de la série.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/index.md

---
title: "Luminiscence à Lille en famille: préparer sa soirée à la Treille"
subtitle: Déroulement, placement et budget pour découvrir L’Odyssée Céleste avec des enfants
summary: À Lille, L’Odyssée Céleste mêle projections et musique dans la cathédrale. Les repères pour choisir sa séance et préparer une sortie avec des enfants.
slug: luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille
status: published
publishedAt: 2026-11-30T02:40:56+01:00
updatedAt: null
eventEndsAt: 2027-01-02
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Lille
  department: Nord
  region: Hauts-de-France
topic:
  key: evenements|lille|luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille|2026
  keywords:
    - Luminiscence Lille en famille
    - L’Odyssée Céleste
    - Notre-Dame-de-la-Treille
image:
  src: "/images/articles/2026/11/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille.webp"
  alt: "Nef de la cathédrale Notre-Dame-de-la-Treille à Lille, lieu du spectacle Luminiscence"
sources:
  - title: "Ville de Lille: Luminiscence Lille, L’Odyssée Céleste, prolongation"
    url: https://www.lille.fr/Evenements/Luminiscence-Lille-2-L-Odyssee-Celeste-Prolongation
  - title: "Luminiscence Lille: programme et FAQ de l’organisateur"
    url: https://luminiscence.com/lille/
  - title: "Fever: programme, placement et tarifs de L’Odyssée Céleste"
    url: https://feverup.com/m/665752
  - title: "Ville de Lille: les toilettes publiques"
    url: https://www.lille.fr/Vivre-a-Lille/La-proprete/Les-toilettes-publiques
  - title: "Accor: Aparthotel Adagio Lille Centre Grand Place"
    url: https://all.accor.com/hotel/A0W9/index.fr.shtml
affiliate:
  enabled: true
  type: travel
  destination: Lille
---
<!-- article-image-credit -->
*Photo: [Velvet](https://commons.wikimedia.org/wiki/File:Lille_ND_Treille_nef.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans le Vieux-Lille, Luminiscence transforme l’intérieur de la cathédrale Notre-Dame-de-la-Treille en décor de spectacle. Avec L’Odyssée Céleste, les projections à 360°, la narration et la musique invitent à découvrir le monument en regardant ses piliers et ses voûtes s’animer. La Ville de Lille annonce une prolongation **jusqu’au 2 janvier 2027**.

## Une visite en mouvement, puis un spectacle assis

La soirée commence par une déambulation dans les chapelles mises en lumière, accompagnée par un soliste. Le public rejoint ensuite la nef, la grande partie centrale de la cathédrale, pour suivre un récit reliant l’histoire du lieu à celle de Lille, des marais médiévaux jusqu’à l’inauguration de sa façade contemporaine en 1999.

Le programme actuellement présenté sur Fever annonce le **Chœur de Chambre Septentrion en direct**, accompagné d’une bande-son orchestrale enregistrée.

L’organisateur indique environ vingt minutes de première partie, puis quarante-cinq minutes de spectacle assis. Prévoyez donc **un peu plus d’une heure sur place**, à laquelle s’ajoute votre marge d’arrivée.

## Une sortie à choisir selon le confort de l’enfant

Aucun âge minimum n’est imposé. Les enfants de 2 ans et moins entrent gratuitement sur les genoux d’un adulte. Au-delà, un billet est nécessaire.

Un enfant qui aime écouter de la musique et observer des images pourra y trouver son compte sans saisir chaque détail du récit. Pour celui qui a besoin de bouger souvent ou se fatigue vite le soir, les quarante-cinq minutes assises peuvent sembler longues. Présentez-lui le principe avant de réserver: des images autour de lui, des voix et de la musique, tout en restant à sa place pendant le spectacle.

La FAQ de l’organisateur signale des effets lumineux et des variations d’intensité pouvant gêner les personnes sensibles à la lumière. Elle précise aussi que **la cathédrale n’est pas chauffée, qu’il n’y a pas de toilettes sur place et que toute sortie est définitive**. Prévoyez des vêtements chauds et un passage aux toilettes avant l’entrée. La Ville recense notamment des [toilettes publiques rue du Cirque, près de la Treille](https://www.lille.fr/Vivre-a-Lille/La-proprete/Les-toilettes-publiques).

## Or ou Argent: quelle vue et quel budget ?

Les catégories correspondent à deux points de vue:

- **Or**, du milieu au fond de la nef, offre une perspective panoramique sur les projections.
- **Argent**, du milieu de la nef vers le chœur, rapproche des artistes.

La vue d’ensemble peut guider le choix d’un enfant surtout attiré par les images, tandis que la proximité intéressera davantage celui qui souhaite observer les chanteurs.

Au 30 novembre 2026, la grille affichée sur Fever présente un billet standard à **29 €**, un tarif **3-10 ans à 15 €** et un tarif **étudiant et moins de 25 ans à 20 €**, sur justificatif. Cela représente **88 € pour deux adultes et deux enfants de 3 à 10 ans**, ou **98 € avec deux jeunes bénéficiant du tarif à 20 €**.

Ces exemples restent indicatifs: le prix d’appel à 15 € ne correspond pas au tarif de chaque participant.

Vous pouvez [consulter les billets pour L’Odyssée Céleste à Lille sur Tiqets](https://tp.media/r?campaign_id=89&marker=728434&p=2074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.tiqets.com%2Ffr%2Factivites-attractions-lille-c66858%2Fbillets-pour-luminiscence-lille-billet-d-entree-p1141135%2F). Comparez le total pour votre famille, votre séance et votre catégorie: les montants relevés sur Fever ne garantissent pas ceux proposés par Tiqets. Vérifiez également les conditions d’annulation du billet choisi.

## Prévoir l’arrivée et le retour

<!-- article-image-body:01 -->

![Façade de la cathédrale Notre-Dame-de-la-Treille à Lille](/images/articles/2026/11/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille-body-01.webp)

*Photo: [Velvet](https://commons.wikimedia.org/wiki/File:Lille_ND_treille_facade.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le calendrier municipal annonce des soirées aux horaires variables, avec des samedis plus tardifs. Retenez l’heure précise proposée lors de la réservation. Avec de jeunes enfants, la première séance disponible et un dîner avant le spectacle permettent de limiter la fatigue.

Les consignes d’arrivée diffèrent selon le vendeur: Tiqets demande trente minutes d’avance, contre dix dans la FAQ de l’organisateur. **Suivez celles du billet acheté** pour profiter de la première partie.

La cathédrale se trouve **place Gilleson**. L’organisateur indique notamment le métro **Rihour, ligne M1**, puis un trajet à pied. Vérifiez aussi les transports disponibles pour le retour avant de choisir une séance tardive. Si vous résidez dans la métropole, notre guide du [titre de transport gratuit pour les moins de 18 ans à Lille](/articles/vie-pratique/transports-gratuits-a-lille-comment-obtenir-le-titre-moins-de-18-ans/) détaille les conditions et les démarches à anticiper.

Pour les personnes en fauteuil roulant, la FAQ annonce un ascenseur permettant d’éviter les marches du parvis et une aide de l’équipe pour l’installation.

## Prolonger la sortie en week-end

Pour dormir dans le centre, l’[Aparthotel Adagio Lille Centre Grand Place sur Booking.com](https://www.booking.com/hotel/fr/aparthotel-adagio-lille-centre-grand-place.fr.html), près de Rihour, propose notamment un appartement pour quatre personnes avec une chambre, un canapé-lit et une cuisine équipée. Cette configuration permet de préparer un repas avant la séance et de retrouver un logement après le spectacle. Vérifiez la disponibilité pour toute la famille et les conditions d’annulation aux mêmes dates que vos billets.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/aeroport-de-lille-avec-des-enfants-preparer-le-depart-jusqu-a-l-embarquement/ | Aéroport de Lille avec des enfants: préparer le départ jusqu’à l’embarquement | vie-pratique | Lesquin, Nord, Hauts-de-France
- /articles/sorties/chapelle-de-ronchamp-en-famille-tarifs-2026-et-conseils-de-visite/ | Chapelle de Ronchamp en famille: tarifs 2026 et conseils de visite | sorties | Ronchamp, Haute-Saône, Bourgogne-Franche-Comté
- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/coeur-de-ville-en-lumieres-2026-avec-des-enfants-comment-preparer-la-soiree-sans-voiture/ | Cœur de Ville en Lumières 2026 avec des enfants: comment préparer la soirée sans voiture? | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/voyages/visiter-guedelon-avec-des-enfants-preparer-la-journee-en-2026/ | Visiter Guédelon avec des enfants: préparer la journée en 2026 | voyages | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/ | Carnaval de Guyane 2027 en famille: préparer ses premières sorties | evenements | Guyane
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/ | Musée de l’Illusion à Lille: une visite à partager en famille | voyages | Lille, Nord, Hauts-de-France
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/bons-plans/c-art-tribu-a-lille-quand-l-abonnement-familial-a-65-vaut-le-coup/ | C'ART Tribu à Lille: quand l'abonnement familial à 65 € vaut le coup | bons-plans | Lille, Nord, Hauts-de-France
- /articles/parentalite/creche-a-lille-comment-faire-la-preinscription-et-prevoir-un-accueil-occasionnel/ | Crèche à Lille: comment faire la préinscription et prévoir un accueil occasionnel | parentalite | Lille, Nord, Hauts-de-France
- /articles/parentalite/entrer-en-maternelle-avant-3-ans-a-lille-comment-fonctionne-l-action-passerelle/ | Entrer en maternelle avant 3 ans à Lille: comment fonctionne l'action Passerelle | parentalite | Lille, Nord, Hauts-de-France
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/cuisine/gaufres-seches-de-dunkerque-la-recette-des-etrennes-sans-alcool/ | Gaufres sèches de Dunkerque: la recette des étrennes sans alcool | cuisine | Dunkerque, Nord, Hauts-de-France
- /articles/maison/composter-en-famille-dans-la-metropole-lilloise-avec-ou-sans-jardin/ | Composter en famille dans la métropole lilloise: avec ou sans jardin | maison | Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/evenements/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/ | 2026-12-20T19:22:49.954Z
- refresh | /articles/voyages/musee-de-l-illusion-a-lille-une-visite-a-partager-en-famille/ | 2026-12-18T14:53:36.242Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
