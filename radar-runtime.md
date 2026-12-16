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
title: "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?"
subtitle: Du 13 au 27 février, le conte s'invite dans les villages lozériens. Nos repères pour choisir une séance adaptée aux enfants.
summary: Le festival Contes et Rencontres revient en Lozère du 13 au 27 février 2027. Spectacles, âges conseillés, tarifs de clôture et conseils pour préparer une sortie en famille.
slug: festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille
status: published
publishedAt: 2026-11-21T05:58:01+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 4
location:
  city: ""
  department: Lozère
  region: Occitanie
topic:
  key: evenements|lozere|festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille|2026
  keywords:
    - festival Contes et Rencontres 2027
    - spectacles famille Lozère
    - conte Lozère février 2027
image:
  src: /images/articles/2026/11/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille.webp
  alt: Panorama des paysages cévenols depuis le mont Lozère, illustration du territoire du festival
sources:
  - title: Fédération des Foyers ruraux de Lozère - Présentation du festival
    url: https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/
  - title: Fédération des Foyers ruraux - Programme 2026, à titre de comparaison
    url: https://lozere.foyersruraux.org/contes-et-rencontres-en-lozere-2026/
  - title: HelloAsso - Soirée de clôture du festival 2027
    url: https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027
affiliate:
  enabled: true
  type: travel
  destination: Lozère
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/index.md
  targetSha: af9f74bf9f6baa10664402038d2fff109c6e9d7c
  targetUrl: /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/
  decision: Choisir une séance du festival de février 2027 selon l'âge des enfants, le lieu, l'horaire, la durée et le prix réellement annoncé, puis savoir où réserver.
  affiliationPotential: Aucune billetterie partenaire pertinente retrouvée pour les spectacles du festival; conserver les liens utiles des organisateurs. Conserver les deux hébergements Booking.com à Mende, dont les fiches exactes ont été retrouvées et les caractéristiques familiales recoupées; préciser le quatrième étage sans ascenseur du second, et ne pas annoncer de tarif ni de disponibilité pour février.
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: uncertain
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-24
    peakEnd: 2026-11-26
    recentStart: 2026-12-12
    recentEnd: 2026-12-14
    peakImpressions: 23
    recentImpressions: 1
    commonQueries: 0
    positionDelta: null
    impressionRatio: null
    focusQueries: []
---

## Mission retenue

Actualiser le guide du festival itinérant Contes et Rencontres en Lozère du 13 au 27 février 2027, 36e édition sur le thème des métamorphoses.

## Pourquoi cette mission

Le snapshot signale une perte rapide d'impressions dont la cause n'est pas établie. La priorité éditoriale est indépendante de cette baisse : l'article du 21 novembre ne disposait que de la clôture 2027 et d'un exemple de 2026, alors que plusieurs séances 2027 sont désormais documentées par le département et les offices de tourisme. L'autre article à baisse rapide, Fontfroide, a été examiné en premier : ses principales informations de visite et ses précautions tarifaires restent concordantes; sa fiche officielle ajoute un prix d'appel de 10 € pour la chasse au trésor à clarifier avec le supplément de 5 €, mais la lacune du guide lozérien est plus substantielle.

## Décision du lecteur

Sélectionner un spectacle dont l'âge conseillé, le lieu et l'horaire conviennent réellement à sa famille, en distinguant les tarifs par séance et la soirée de clôture.

## Faits à traiter

- Remplacer l'exemple de 2026 par des séances 2027 vérifiées : L'Oiseau de feu, dès 9 ans, le 13 février à 18 h, salle polyvalente de Marvejols, adulte 10 à 12 € selon le tarif, moins de 12 ans 6 € (portail culturel départemental). Ne pas inventer la durée.
- La Soupe à l'Oignon, dès 7 ans, le 17 février de 20 h 30 à 21 h 30 au foyer rural de Chastel-Nouvel, ou le 18 février de 18 h 30 à 19 h 30 au Piboulio à Sainte-Croix-Vallée-Française. Conte musical français-occitan; l'horaire le plus tôt peut être préférable avec un enfant. Vérifier les tarifs et les modalités locales; repas partagé annoncé pour la séance du 18.
- Les Oiseaux conteurs, dès 10 ans, le 17 février de 17 h à 17 h 50 à la salle du moulin du vent de Grèzes : thème de la mort à signaler. Je n'ai pas lu Foucault, dès 12 ans, le 19 février de 19 h à 20 h à Allenc, local du foyer rural : sujet carcéral et ateliers d'écriture. Sélectionner les exemples utiles et préciser que le programme n'est pas exhaustif. Les fiches Mende affichent paradoxalement « événement terminé » malgré les dates futures 2027 et des horaires non garantis, donc recouper auprès des Foyers ruraux avant validation; à défaut, présenter les séances comme annoncées et à confirmer.
- Le communiqué du festival actualisé le 10 décembre mentionne un public de 4 à 99 ans au niveau général; ne pas en déduire que chaque spectacle convient dès 4 ans. Chercher des séances explicitement destinées aux moins de 7 ans, sans en inventer si le programme détaillé reste inaccessible.
- Conserver la clôture du 27 février à Saint-Étienne-du-Valdonnez, Olivier de Robert, tarifs HelloAsso confirmés de 15 €, 12 € selon conditions et 8 € pour les moins de 14 ans. Vérifier l'âge conseillé et l'heure avant d'affirmer ces éléments. Conserver le contact de la Fédération, les conseils de trajet hivernal, d'accessibilité selon les salles et la date de fin du festival.
- Adapter l'introduction et le résumé aux séances désormais documentées, conserver le contexte du festival, les crédits et l'illustration existants. Ne pas multiplier les conseils génériques. La page officielle 2027 est référencée par l'agenda du festival mais son contenu n'a pas été accessible à la consultation; ne pas prétendre avoir vérifié un programme complet.

## Sources de départ

- https://lozere.foyersruraux.org/contes-rencontres-en-lozere-2027/ (lien du programme annoncé, à retenter)
- https://rncap.org/evenement/?oa_event=53376279
- https://culture.lozere.fr/spectacle/theatre/loiseau-de-feu.html
- https://www.lozere-tourisme.com/fete-manifestation/contes-rencontres-2027-la-soupe-a-loignon/
- https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-la-soupe-a-loignon-chastel-nouvel-fr-6963024/
- https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-les-oiseaux-conteurs-grezes-grezes-fr-6963037/
- https://www.mende-coeur-lozere.fr/a-voir-et-a-faire/agenda-temps-forts/agenda-des-animations/contes-rencontres-2027-je-nai-pas-lu-foucault-chefs-doeuvre-en-prison-allenc-fr-6963025/
- https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027

## Affiliation

Recherche nominative GetYourGuide, Tiqets, Klook, KKday et WeGoTrip sans offre pertinente pour le festival. Billetterie locale à conserver. Les fiches Booking.com exactes sont retrouvées via la recherche web après le blocage de leur consultation directe : le premier appartement (10 rue du Pré Claux) indique un lit double, un canapé-lit, capacité quatre, cuisine, stationnement privé et lit bébé sur demande. Le second (10 allée Piencourt) annonce deux chambres, deux lits doubles, canapé-lit, cuisine et stationnement, au quatrième étage accessible uniquement par escalier. Conserver les liens existants et préférer le premier pour une famille avec poussette; demander confirmation des conditions, du nombre de voyageurs et des tarifs pour les dates voulues. Ne pas déduire les disponibilités de pages indexées; ne pas promettre un équipement bébé non confirmé pour le second.

## Continuations internes

Vérifier si une page destination Mende ou Lozère déjà publiée aide à prolonger le séjour; utiliser seulement si la route et le contenu sont pertinents. Ne pas ajouter le Pass'Lozère sans preuve d'un avantage applicable à cette sortie.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/index.md

---
title: "Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ?"
subtitle: Du 13 au 27 février, le conte s'invite dans les villages lozériens. Nos repères pour choisir une séance adaptée aux enfants.
summary: Le festival Contes et Rencontres revient en Lozère du 13 au 27 février 2027. Spectacles, âges conseillés, tarifs de clôture et conseils pour préparer une sortie en famille.
slug: festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille
status: published
publishedAt: 2026-11-21T05:58:01+01:00
updatedAt: null
eventEndsAt: 2027-02-27
category: evenements
readingTime: 4
location:
  city: ""
  department: Lozère
  region: Occitanie
topic:
  key: evenements|lozere|festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille|2026
  keywords:
    - festival Contes et Rencontres 2027
    - spectacles famille Lozère
    - conte Lozère février 2027
image:
  src: "/images/articles/2026/11/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille.webp"
  alt: "Panorama des paysages cévenols depuis le mont Lozère, illustration du territoire du festival"
sources:
  - title: Fédération des Foyers ruraux de Lozère - Présentation du festival
    url: https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/
  - title: Fédération des Foyers ruraux - Programme 2026, à titre de comparaison
    url: https://lozere.foyersruraux.org/contes-et-rencontres-en-lozere-2026/
  - title: HelloAsso - Soirée de clôture du festival 2027
    url: https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027
affiliate:
  enabled: true
  type: travel
  destination: Lozère
---
<!-- article-image-credit -->
*Photo: [Didier Azéma](https://commons.wikimedia.org/wiki/File:Mont_Loz%C3%A8re_panorama.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **13 au 27 février 2027**, le festival **Contes et Rencontres** revient en Lozère pour sa 36e édition. Pendant deux semaines, des conteuses et conteurs font vivre leurs histoires dans les villages du département. Une occasion de découvrir le spectacle vivant en famille, à condition de choisir une représentation adaptée à l'âge des enfants.

La [billetterie officielle de la soirée de clôture](https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027) confirme les dates du festival. Elle ne constitue toutefois pas le programme complet des séances.

## Des histoires racontées au plus près des habitants

Créé en 1992 et coordonné par la Fédération départementale des Foyers ruraux, Contes et Rencontres a la particularité de faire étape dans de petites communes. La scène peut prendre place dans une salle de village, loin des grands équipements culturels. Les récits jouent sur les voix, les personnages et l'imagination, avec des univers qui vont de l'humour aux sujets plus graves.

La [Fédération présente l'histoire et l'esprit itinérant du festival](https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/).

## Quels spectacles choisir avec des enfants ?

Un spectacle de contes n'est pas nécessairement destiné aux plus jeunes. Certains récits abordent des thèmes sensibles ou s'adressent avant tout aux adolescents et aux adultes.

À titre d'exemple, le [programme 2026](https://lozere.foyersruraux.org/contes-et-rencontres-en-lozere-2026/) présentait *Le Cœur-squelette*, conseillé dès 14 ans et d'une durée d'une heure. **Ce spectacle n'est pas annoncé ici comme faisant partie de l'édition 2027.**

Avant de réserver, regardez surtout l'âge recommandé, le sujet du récit et sa durée. Pour les plus petits, privilégiez une séance explicitement présentée comme familiale. Avec des adolescents, les récits plus contemporains peuvent aussi offrir une belle matière à discussion après la représentation.

Vérifiez également la commune et l'heure de la séance: le festival se déplace dans tout le département et certaines représentations peuvent se terminer tard.

## La clôture du 27 février: spectacle et tarifs annoncés

La soirée de clôture est annoncée à la **salle polyvalente de Saint-Étienne-du-Valdonnez**, près de Mende. Au programme: un tour de contes suivi de *La dernière danse de l'ours*, par **Olivier de Robert**.

La [réservation sur HelloAsso](https://www.helloasso.com/associations/federation-departementale-des-foyers-ruraux-de-lozere/evenements/la-soiree-de-cloture-festival-contes-et-rencontres-2027) affiche les tarifs suivants pour **cette soirée seulement**:

- **15 €** en plein tarif.
- **12 €** en tarif réduit, notamment pour les moins de 26 ans, les adhérents des foyers ruraux, les demandeurs d'emploi et les bénéficiaires du RSA.
- **8 €** pour les moins de 14 ans.

La billetterie ne précise pas d'âge minimum recommandé pour ce spectacle. **Le tarif enfant ne signifie donc pas qu'il convient à tous les âges.** Pour un jeune enfant, mieux vaut interroger l'organisateur avant l'achat.

## Où consulter le programme complet ?

Pour connaître les autres dates, lieux, horaires et éventuelles recommandations d'âge, consultez les annonces de la [Fédération des Foyers ruraux de Lozère](https://lozere.foyersruraux.org/presentation/nos-actions/contes-et-rencontres-en-lozere/). Au moment de cette vérification, les informations officielles accessibles ne permettent pas encore d'établir une liste complète et fiable des représentations 2027.

La billetterie peut varier selon la salle ou la commune. Ne considérez donc pas la page HelloAsso de clôture comme un guichet unique pour l'ensemble du festival.

Pour une question sur l'accueil des enfants ou l'accessibilité d'une salle, la Fédération indique le **04 66 49 23 93** et **foyersruraux48@gmail.com**.

## Préparer sa sortie en février

La Lozère est un département de relief. En hiver, prévoyez une marge pour les trajets, notamment si vous devez reprendre la route après un spectacle en soirée. Vérifiez la météo et l'état des routes avant de partir.

Pour une famille avec poussette ou une personne à mobilité réduite, demandez directement au lieu d'accueil les conditions d'accès. Les équipements varient d'une salle à l'autre.

## Dormir près de Mende après la clôture

Si vous venez de loin pour la soirée à Saint-Étienne-du-Valdonnez, une nuit dans le secteur de Mende peut rendre le déplacement plus confortable. Deux logements avec cuisine et couchages familiaux sont proposés:

- [Appartement calme, lumineux, 4 personnes, parking à Mende](https://www.booking.com/hotel/fr/appartement-calme-lumineux-4-personnes-parking.fr.html): une chambre, un canapé-lit et un parking privé.
- [Appartement Mende 2 Chambres Canapé lit WIFI Gratuit](https://www.booking.com/hotel/fr/appartement-mende.fr.html): deux chambres, un salon avec canapé-lit et une cuisine équipée.

**Ces hébergements sont situés à Mende, pas à la salle de spectacle.** Vérifiez le trajet, les tarifs et les disponibilités pour la date souhaitée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-plein-sens-a-charleville-mezieres-quels-spectacles-voir-en-famille-en-fevrier-2027/ | Festival Plein sens à Charleville-Mézières: quels spectacles voir en famille en février 2027 ? | evenements | Charleville-Mézières, Ardennes, Grand Est
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | Au Creux de l'Oreille 2026 à Noirlac: spectacles et ateliers en famille du 17 au 22 octobre | evenements | Bruère-Allichamps, Cher, Centre-Val de Loire
- /articles/evenements/cerfs-volants-de-berck-2027-organiser-sa-visite-en-famille/ | Cerfs-volants de Berck 2027: organiser sa visite en famille | evenements | Berck-sur-Mer, Pas-de-Calais, Hauts-de-France
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | Festival MARMOE 2026 à Montreuil: spectacles, ateliers et sorties jusqu'au 29 novembre | evenements | Montreuil, Seine-Saint-Denis, Île-de-France
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/voyages/aubrac-lozerien-en-famille-deux-jours-entre-nasbinals-lacs-et-cascade-du-deroc/ | Aubrac lozérien en famille: deux jours entre Nasbinals, lacs et cascade du Déroc | voyages | Nasbinals, Lozère, Occitanie
- /articles/sorties/vallon-du-villaret-en-famille-poussette-duree-et-budget-2026/ | Vallon du Villaret en famille: ce qui vous attend et comment préparer la visite | sorties | Bagnols-les-Bains, Lozère, Occitanie
- /articles/parentalite/premier-week-end-a-langogne-avec-un-bebe-ou-dormir-et-quoi-faire/ | Langogne avec un bébé: lac de Naussac, Filature et hébergement pratique | parentalite | Langogne, Lozère, Occitanie
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie
- /articles/evenements/carnaval-venitien-d-annecy-2027-en-famille-quel-jour-choisir/ | Carnaval vénitien d’Annecy 2027 en famille: quel jour choisir ? | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/ti-bwa-au-coeur-a-basse-terre-un-conte-musical-a-decouvrir-en-famille/ | Ti Bwa au cœur à Basse-Terre: un conte musical à découvrir en famille | evenements | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/evenements/les-petits-as-2027-a-tarbes-en-famille-onze-jours-de-tennis-en-acces-gratuit/ | Les Petits As 2027 à Tarbes en famille: onze jours de tennis en accès gratuit | evenements | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/evenements/moufl-et-compagnie-2027-une-sortie-en-famille-pres-de-saint-brieuc/ | Moufl’et Compagnie 2027: une sortie en famille près de Saint-Brieuc | evenements | Côtes-d'Armor, Bretagne

### Historique Radar lié

- opportunity | /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | 2026-10-14T13:49:08.708Z
- opportunity | /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | 2026-10-23T12:33:36.649Z
- opportunity | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-10-25T23:35:17.860Z
- refresh | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-11-14T05:32:38.580Z
- refresh | /articles/evenements/festival-marmoe-2026-a-montreuil-spectacles-et-ateliers-selon-l-age-des-enfants/ | 2026-11-14T22:34:11.752Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
