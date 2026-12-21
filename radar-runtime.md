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
title: "Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir?"
subtitle: Du 29 janvier au 6 février, comment repérer une projection adaptée aux enfants et préparer sa sortie.
summary: Dates du festival 2027, séances jeune public, billetterie et conseils pour une sortie cinéma en famille à Clermont-Ferrand.
slug: festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir
status: published
publishedAt: 2026-11-12T18:02:09+01:00
updatedAt: null
eventEndsAt: 2027-02-06
category: evenements
readingTime: 3
location:
  city: Clermont-Ferrand
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
topic:
  key: evenements|clermont-ferrand|festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir|2026
  keywords:
    - festival court métrage Clermont-Ferrand 2027 famille
    - séances jeune public Clermont-Ferrand
    - festival Clermont-Ferrand enfants
image:
  src: /images/articles/2026/11/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir.webp
  alt: Public dans une salle lors de la séance d'ouverture du Festival du court métrage de Clermont-Ferrand en 2026
sources:
  - title: Billetterie officielle du Festival du court métrage de Clermont-Ferrand
    url: https://billetterie.clermont-filmfest.org/
  - title: Site officiel du Festival du court métrage de Clermont-Ferrand
    url: https://clermont-filmfest.org/
  - title: Billetterie jeune public pour les établissements
    url: https://ecole.clermont-filmfest.org/
  - title: Dossier de presse 2024 du festival, repères historiques sur les séances familiales
    url: https://clermont-filmfest.org/wp-content/uploads/2024/01/ISFF-2024-DP_l.pdf
affiliate:
  enabled: true
  type: travel
  destination: Clermont-Ferrand
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/index.md
  targetSha: 624a7ca43a933a353927ce4bd6ec377b37a799e5
  targetUrl: /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/
  decision: Choisir la bonne séance du Festival du court métrage de Clermont-Ferrand 2027 avec ses enfants et savoir comment la réserver au bon tarif
  affiliationPotential: Hébergement Booking.com à Clermont-Ferrand déjà présent dans l'article, à conserver et revérifier ; pas de billet partenaire, la billetterie du festival est directe
  gsc:
    retrievedAt: 2026-12-21T08:55:29.845Z
    dataThrough: 2026-12-19
    signal: needs_query_check
    basis: "Visibilité récente : 24 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-14
    peakEnd: 2026-12-16
    recentStart: 2026-12-17
    recentEnd: 2026-12-19
    peakImpressions: 24
    recentImpressions: 7
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - festival court métrage Clermont-Ferrand 2027 famille
      - séances jeune public Clermont-Ferrand
      - festival Clermont-Ferrand enfants
---

## Mission retenue
Refresh de l'article sur le Festival international du court métrage de Clermont-Ferrand 2027 (29 janvier au 6 février 2027), publié le 12 novembre 2026, avant la publication du programme et des tarifs.

## Pourquoi cette mission
L'article dit encore que le programme détaillé des séances familiales, leurs horaires et les tarifs 2027 « restent à vérifier » et que la billetterie « ne permet pas encore d'établir ici les prix, les horaires des séances familiales ou leur ouverture à la réservation ». La billetterie officielle publie désormais ces informations : c'est exactement l'amélioration attendue par le lecteur, pas une simple mise à jour de date. Les candidats en chute rapide classés devant ont déjà été traités aujourd'hui (Bourges, Essonne, Folle Journée de Nantes) ou relèvent d'une baisse saisonnière sans lacune vérifiée.

## Décision du lecteur
Savoir quelle séance choisir selon l'âge de ses enfants, à quel prix, et comment réserver avant que les places partent.

## Faits à traiter
À ajouter ou corriger, d'après la billetterie officielle consultée le 21 décembre 2026 :
- Séances Famille : programme unique diffusé quatre fois, gratuit sur réservation dans la limite des places : mercredi 27 janvier 14 h 30 à Cocteau (priorité aux centres de loisirs), dimanche 31 janvier 14 h, mercredi 3 février 14 h, samedi 6 février 14 h, toutes à Cocteau.
- Tarifs grand public : billet unité 4,50 € non nominatif, carnets 10 séances 35 € et 20 séances 60 € ; ces billets ne valent pas pour Ouverture, Clôture et Famille, qui ont leur billet spécifique (ouverture 4,50 € sur réservation, clôture 10 € sur réservation).
- Âge : hors séances jeune public, les séances sont ouvertes à partir de 12 ans, sauf avertissements sur les films sensibles ; chaque enfant doit avoir son billet, quel que soit son âge, seule la séance Famille est gratuite.
- Pas de réservation de siège : premier arrivé, premier servi, arriver en avance pour les séances demandées.
- Vérifier si le détail des séances jeunes publics par tranche d'âge est publié sur le site officiel au moment de la rédaction ; ne rien affirmer sans la page officielle.
À préserver : la distinction billetterie scolaire (3 € par élève, gratuité accompagnateurs) et billetterie familles, l'avertissement « court métrage ne signifie pas film pour enfants », les conseils de préparation et le lien vers le guide de Clermont-Ferrand en famille. Supprimer les passages devenus faux sur l'absence de programme, d'horaires et de tarifs.

## Sources de départ
- Billetterie officielle du festival : https://www.lecourt-clermont.org/outils/billetterie/ (tarifs, séances Famille, FAQ âge et enfants)
- Site officiel du festival : lecourt-clermont.org, pour le programme jeune public détaillé s'il est publié

## Affiliation
Hébergement Booking.com à Clermont-Ferrand déjà présent dans l'article : le conserver et le revérifier selon les règles hébergement du runtime, sans affirmer prix ni disponibilité non vérifiés. Aucun billet partenaire : la réservation se fait en direct auprès du festival.

## Continuations internes
- Guide Clermont-Ferrand en famille déjà lié dans l'article : lui laisser les idées de sorties hors festival, ne pas les redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/index.md

---
title: "Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir?"
subtitle: Du 29 janvier au 6 février, comment repérer une projection adaptée aux enfants et préparer sa sortie.
summary: Dates du festival 2027, séances jeune public, billetterie et conseils pour une sortie cinéma en famille à Clermont-Ferrand.
slug: festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir
status: published
publishedAt: 2026-11-12T18:02:09+01:00
updatedAt: null
eventEndsAt: 2027-02-06
category: evenements
readingTime: 3
location:
  city: Clermont-Ferrand
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
topic:
  key: evenements|clermont-ferrand|festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir|2026
  keywords:
    - festival court métrage Clermont-Ferrand 2027 famille
    - séances jeune public Clermont-Ferrand
    - festival Clermont-Ferrand enfants
image:
  src: "/images/articles/2026/11/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir.webp"
  alt: "Public dans une salle lors de la séance d'ouverture du Festival du court métrage de Clermont-Ferrand en 2026"
sources:
  - title: Billetterie officielle du Festival du court métrage de Clermont-Ferrand
    url: https://billetterie.clermont-filmfest.org/
  - title: Site officiel du Festival du court métrage de Clermont-Ferrand
    url: https://clermont-filmfest.org/
  - title: Billetterie jeune public pour les établissements
    url: https://ecole.clermont-filmfest.org/
  - title: Dossier de presse 2024 du festival, repères historiques sur les séances familiales
    url: https://clermont-filmfest.org/wp-content/uploads/2024/01/ISFF-2024-DP_l.pdf
affiliate:
  enabled: true
  type: travel
  destination: Clermont-Ferrand
---
<!-- article-image-credit -->
*Photo: [Pierre Tribhou](https://commons.wikimedia.org/wiki/File:Clermont_International_Short_Film_Festival_2026.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **29 janvier au 6 février 2027**, le Festival international du court métrage revient à Clermont-Ferrand, dans le Puy-de-Dôme. Pour les enfants, découvrir plusieurs histoires, techniques d'animation et univers au cinéma peut être une belle première expérience de festival. Mais toutes les projections ne s'adressent pas aux familles.

Les [dates sont confirmées par la billetterie officielle](https://billetterie.clermont-filmfest.org/). Le programme détaillé des séances familiales, leurs horaires et les tarifs grand public 2027 restent à vérifier lors de leur publication.

## Comment choisir une séance adaptée aux enfants?

**Court métrage ne signifie pas film pour enfants.** Les sélections du festival comprennent aussi des œuvres pour adultes. Avant de réserver, consultez le [programme officiel](https://clermont-filmfest.org/) et recherchez les séances expressément annoncées pour le jeune public ou les familles.

Les éditions précédentes comportaient des programmes « Enfants », comme en témoigne le [dossier de presse officiel de 2024](https://clermont-filmfest.org/wp-content/uploads/2024/01/ISFF-2024-DP_l.pdf). C'est un repère historique, pas une garantie sur les noms, les âges ou les horaires de 2027.

Pour chaque programme, vérifiez l'âge conseillé s'il est indiqué, les thèmes des films et **la durée de la séance entière**. Une projection réunit souvent plusieurs courts métrages. Pour un enfant sensible au bruit ou aux images impressionnantes, mieux vaut privilégier un programme dont les contenus sont bien décrits.

## Billetterie familiale et séances scolaires: deux circuits différents

Les établissements disposent d'une [billetterie jeune public spécifique](https://ecole.clermont-filmfest.org/), affichant **3 € par élève et la gratuité pour les accompagnateurs**. Ce tarif concerne les réservations scolaires, pas les billets individuels des familles. Les créneaux de cette interface ne constituent pas non plus le programme grand public 2027.

Pour venir avec vos enfants hors cadre scolaire, consultez la [billetterie officielle du festival](https://billetterie.clermont-filmfest.org/). Elle confirme les dates de l'édition 2027, mais ne permet pas encore d'établir ici les prix, les horaires des séances familiales ou leur ouverture à la réservation. Ne vous basez pas sur les tarifs d'une édition précédente.

## Préparer une sortie agréable

<!-- article-image-body:01 -->

![Entrée de la Maison de la Culture de Clermont-Ferrand, lieu du festival photographié en 2025](/images/articles/2026/11/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir-body-01.webp)

*Photo: [Pierre Tribhou](https://commons.wikimedia.org/wiki/File:Clermont-Ferrand_International_Short_Film_Festival_20250101_Maison_de_la-culture.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le festival se déroule dans plusieurs salles de Clermont-Ferrand. Attendez la publication des lieux et horaires de chaque projection avant de construire votre journée. Avec de jeunes enfants, une seule séance bien choisie suffit souvent; avec des plus grands, vous pouvez envisager deux programmes en ménageant une pause.

Avant de partir, notez l'adresse exacte de la salle, la durée de la séance et les conditions d'entrée. Si vous venez avec une poussette ou avez besoin d'un accès adapté, renseignez-vous directement auprès de la salle concernée: les équipements et modalités d'accueil peuvent varier.

Profitez aussi du temps après la projection pour parler des films préférés des enfants. Si vous restez en ville, notre [guide de Clermont-Ferrand en famille](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/puy-de-dome/clermont-ferrand/) propose d'autres idées de sorties.

## Où dormir si vous venez de loin?

Pour un séjour pendant le festival, vous pouvez [comparer les hébergements à Clermont-Ferrand sur Booking.com](https://www.booking.com/city/fr/clermont-ferrand.fr.html). Si vous préférez préparer les repas des enfants, regardez également les [appartements disponibles dans la ville](https://www.booking.com/apartments/city/fr/clermont-ferrand.fr.html) et vérifiez qu'ils disposent bien d'une cuisine.

Choisissez votre quartier après avoir repéré les salles de vos séances. Vérifiez les conditions d'accueil des enfants, les trajets et les tarifs correspondant à vos dates: aucun prix ni aucune disponibilité pour le festival 2027 ne sont garantis ici.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/radon-a-clermont-ferrand-comment-reduire-l-exposition-dans-son-logement/ | Radon à Clermont-Ferrand: comment réduire l'exposition dans son logement | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/location-de-voiture-a-clermont-ferrand-avec-des-enfants-quoi-verifier-avant-de-reserver/ | Location de voiture à Clermont-Ferrand avec des enfants: quoi vérifier avant de réserver | vie-pratique | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/metamorphoses-2026-au-quai-branly-quels-films-choisir-avec-des-enfants/ | Métamorphoses 2026 au quai Branly: séances gratuites et films par âge | evenements | Paris, Paris, Île-de-France
- /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | Tous en Sons ! 2026 à Marseille: spectacles enfants, âges et tarifs | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-puy-de-dome-le-conseil-gratuit-a-appeler-avant-de-signer-un-devis/ | Rénover sa maison dans le Puy-de-Dôme: le conseil gratuit à appeler avant de signer un devis | maison | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/super-besse-en-famille-premiers-skis-et-activites-sans-ski-en-hiver-2026-2027/ | Super-Besse en famille: premiers skis et activités sans ski en hiver 2026-2027 | voyages | Besse-et-Saint-Anastaise, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/ | Puy de Dôme en famille: train, randonnée ou les deux? | sorties | Orcines, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/mont-dore-en-famille-telepherique-funiculaire-et-bons-billets-en-2026/ | Mont-Dore en famille fin septembre 2026: funiculaire ouvert, téléphérique fermé | bons-plans | Mont-Dore, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-fourme-d-ambert-visite-libre-ou-guidee-avec-des-enfants/ | Maison de la Fourme d'Ambert: visite libre ou guidée avec des enfants? | cuisine | Ambert, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-a-la-toussaint-2026-1-ou-2-jours-billets-et-ou-dormir/ | Vulcania à la Toussaint 2026: 1 ou 2 jours, billets et où dormir | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-en-famille-en-2026-un-ou-deux-jours-ou-dormir-et-quel-budget-prevoir/ | Vulcania en famille: 1 ou 2 jours, tarifs et hébergements 2026 | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/metamorphoses-2026-au-quai-branly-quels-films-choisir-avec-des-enfants/ | 2026-10-18T04:19:39.869Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z
- opportunity | /articles/evenements/tous-en-sons-2026-a-marseille-quel-spectacle-choisir-selon-l-age-des-enfants/ | 2026-10-31T13:29:50.851Z
- refresh | /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | 2026-12-19T14:27:42.399Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
