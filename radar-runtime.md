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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Ludothèque Ricochet à Sainte-Sigolène: jouer et emprunter en famille"
subtitle: Jeux sur place, prêt de jouets, tarifs et conseils pour préparer une visite en Haute-Loire
summary: À Sainte-Sigolène, la ludothèque Ricochet permet de découvrir des jeux, de les emprunter et de partager un moment en famille. Tarifs, activités et informations pratiques.
slug: ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille
status: published
publishedAt: 2026-11-17T09:03:25+01:00
updatedAt: null
category: vie-pratique
readingTime: 3
location:
  city: Sainte-Sigolène
  department: Haute-Loire
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|sainte-sigolene|ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille|2026
  keywords:
    - ludothèque Ricochet Sainte-Sigolène
    - emprunter jeux Haute-Loire
    - ludothèque famille
image:
  src: /images/articles/2026/11/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille.webp
  alt: Parvis et façade de l'église de Sainte-Sigolène en Haute-Loire, vue de la commune
sources:
  - title: Ville de Sainte-Sigolène - Ludothèque Ricochet
    url: https://www.sainte-sigolene.fr/decouvrir-bouger/culture/ludotheque-ricochet/
  - title: Gorges de la Loire - Ludothèque Ricochet
    url: https://www.gorgesdelaloire.fr/equipement/ludotheque-ricochet/
  - title: My Haute-Loire - Ludothèque Ricochet
    url: https://www.myhauteloire.fr/activite-auvergne/ludotheque-ricochet/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/index.md
  targetSha: e4fe197b2790b6ad8affdfd91ac82e4f5a201e20
  targetUrl: /articles/vie-pratique/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/
  decision: Savoir quand venir à Ricochet en 2027 selon l'âge de l'enfant, ce que couvre l'adhésion familiale annuelle et comment fonctionne l'emprunt, à Sainte-Sigolène ou lors d'une itinérance
  affiliationPotential: Absence d'affiliation naturelle pour ce service local de vie pratique; conserver le maillage interne vers le guide de jeux de cartes, sans hébergement ni billet partenaire
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: needs_query_check
    basis: "Visibilité récente : 21 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-21
    peakEnd: 2026-12-23
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 21
    recentImpressions: 2
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - ludothèque Ricochet Sainte-Sigolène
      - emprunter jeux Haute-Loire
      - ludothèque famille
---

## Mission retenue
Refresh de l'article sur la ludothèque intercommunale et itinérante Ricochet à Sainte-Sigolène, en Haute-Loire. Remplacer les informations présentées comme non garanties par les horaires et conditions désormais publiés pour 2027, sans changer le sujet ni supprimer ce qui reste vrai sur le jeu sur place, les anniversaires et les animations.

## Pourquoi cette mission
Le signal Search Console est une chute rapide mais de cause non établie, avec 21 impressions du 21 au 23 décembre puis 2 du 24 au 26 décembre. Il ne justifie rien à lui seul. La lacune indépendante est dans l'article lui-même, publié le 17 novembre 2026 et jamais actualisé: il dit que les horaires publiés concernent janvier à juillet 2026 et ne garantissent pas ceux de novembre, que les tarifs famille n'ont pas de confirmation datée, et que l'inscription, le nombre de jeux et la durée de prêt ne sont pas précisés. Ces points sont maintenant vérifiables. Les candidats classés avant lui ont été écartés pour ce passage: Strasbourg déjà rafraîchi le 11 décembre avec les horaires de Lingolsheim, Guyane actualisé le 27 décembre, Mayotte le 28 décembre, Pass'Alsace le 26 décembre, et les articles Yonne et Landes déjà à jour sur les fermetures et reprises de janvier 2027.

## Décision du lecteur
Une famille doit pouvoir choisir son créneau de visite en 2027 selon l'âge de l'enfant et la période scolaire ou de vacances, comprendre ce que l'adhésion familiale annuelle lui donne pendant un an, et savoir si elle peut emprunter et réserver des jeux sans se déplacer pour rien pendant la fermeture entre Noël et le jour de l'an.

## Faits à traiter
- Horaires 2027 à Sainte-Sigolène, 14 avenue Marinéo: les fiches touristiques Gorges de la Loire et My Haute-Loire indiquent, du 2 janvier au 31 décembre 2027, mardi 9 h à 12 h, mercredi 14 h à 18 h et samedi 9 h à 12 h, avec fermeture entre Noël et le jour de l'an et 15 jours en été. Retirer la mention selon laquelle les horaires ne sont pas garantis.
- Précision décisive du site officiel de la ludothèque: le mardi en période scolaire est réservé à l'accueil des 0-4 ans, le mardi pendant les vacances est ouvert à tous, et le mercredi après-midi comme le samedi matin sont ouverts à tous. Une famille avec un enfant de plus de 4 ans ne doit donc pas viser le mardi en période scolaire.
- Itinérance: le site officiel indique un déplacement chaque mois dans quatre communes du territoire Marches du Velay-Rochebaron, avec temps de jeux et prêt aux familles, et publie un planning de janvier à juillet 2027 en image. Lire ce planning en phase suivante et n'en retenir que les communes et le rythme réellement lisibles, sans recopier un calendrier entier qui périmera.
- Adhésion et emprunt: la commune de Beauzac indique qu'en adhérant à l'association Ricochet, on peut pendant un an jouer sur place dans toutes les communes lors des animations tout public et emprunter des jeux, avec réservation possible sur catalogue. Vérifier si le catalogue est accessible en ligne et ce qu'il permet exactement avant de le décrire.
- Tarifs: les fiches touristiques 2027 confirment le forfait famille de 20 € pour la communauté de communes Marches du Velay-Rochebaron et 25 € hors de ce territoire, avec gratuité pour les moins de 1 an. Les présenter comme le forfait famille annuel seulement si la source le confirme; sinon garder la formulation prudente sur ce qu'ils comprennent.
- Contacts: le site officiel et les fiches touristiques donnent 04 71 58 47 70 et 06 70 05 80 20, ainsi que anim@ludothequericochet.fr. La page de la Ville de Sainte-Sigolène affiche un autre numéro, 04 71 66 63 12: ne pas l'ajouter sans établir à quoi il correspond.
- Collection: la Ville annonce plus de 3 000 jeux et jouets, le site officiel affiche 2 300 jeux. Ne pas trancher ce désaccord sans source qui l'explique; soit garder l'attribution à la Ville, soit reformuler sans chiffre précis.
- À préserver: le jeu sur place avec conseil des ludothécaires, les espaces sensoriels, d'imitation et de construction, les anniversaires sur réservation avec privatisation possible, les soirées jeux et ateliers, le parking à proximité, et l'avertissement que le guide de jeux de cartes ne prouve pas la disponibilité de ces titres à Ricochet.
- Piège à éviter: ne rien reprendre de l'association Ricochet du Bouscat, en Gironde, dont les inscriptions, tarifs, caution et horaires apparaissent dans les mêmes recherches. Seules les sources de Sainte-Sigolène et des Marches du Velay-Rochebaron font foi ici.

## Sources de départ
- Site officiel de la ludothèque Ricochet, accueils, itinérance, planning de janvier à juillet 2027 et contacts: https://www.ludothequericochet.fr/
- Gorges de la Loire, fiche Ricochet avec horaires 2027, fermetures et forfait famille: https://www.gorgesdelaloire.fr/equipement/ludotheque-ricochet/
- My Haute-Loire, même fiche départementale: https://www.myhauteloire.fr/activite-auvergne/ludotheque-ricochet/
- Ville de Sainte-Sigolène, présentation et collection: https://www.sainte-sigolene.fr/decouvrir-bouger/culture/ludotheque-ricochet/
- Commune de Beauzac, adhésion d'un an, jeu sur place, emprunt et réservation sur catalogue: https://www.ville-beauzac.fr/association-f634-.html

## Affiliation
Aucune affiliation naturelle: c'est un service local d'adhésion familiale, sans billet ni séjour à réserver. Ne pas ajouter d'hébergement. Conserver uniquement le lien interne existant vers le guide Papageno, Dékal, Hilo et Pixies, avec son avertissement de disponibilité.

## Continuations internes
- Garder le renvoi au guide de jeux de cartes familiaux pour aider à choisir un titre à essayer, sans le redévelopper.
- Si le planning d'itinérance nomme des communes déjà couvertes par Fam Space, un lien interne vers l'article de la commune concernée peut suffire, sans créer de nouvel article sur Ricochet.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/index.md

---
title: "Ludothèque Ricochet à Sainte-Sigolène: jouer et emprunter en famille"
subtitle: Jeux sur place, prêt de jouets, tarifs et conseils pour préparer une visite en Haute-Loire
summary: À Sainte-Sigolène, la ludothèque Ricochet permet de découvrir des jeux, de les emprunter et de partager un moment en famille. Tarifs, activités et informations pratiques.
slug: ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille
status: published
publishedAt: 2026-11-17T09:03:25+01:00
updatedAt: null
category: vie-pratique
readingTime: 3
location:
  city: Sainte-Sigolène
  department: Haute-Loire
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|sainte-sigolene|ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille|2026
  keywords:
    - ludothèque Ricochet Sainte-Sigolène
    - emprunter jeux Haute-Loire
    - ludothèque famille
image:
  src: "/images/articles/2026/11/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille.webp"
  alt: "Parvis et façade de l'église de Sainte-Sigolène en Haute-Loire, vue de la commune"
sources:
  - title: Ville de Sainte-Sigolène - Ludothèque Ricochet
    url: https://www.sainte-sigolene.fr/decouvrir-bouger/culture/ludotheque-ricochet/
  - title: Gorges de la Loire - Ludothèque Ricochet
    url: https://www.gorgesdelaloire.fr/equipement/ludotheque-ricochet/
  - title: My Haute-Loire - Ludothèque Ricochet
    url: https://www.myhauteloire.fr/activite-auvergne/ludotheque-ricochet/
---

À Sainte-Sigolène, en Haute-Loire, la ludothèque intercommunale Ricochet invite petits et grands à découvrir des jeux, à jouer ensemble et à en emprunter pour la maison. Avec plus de 3 000 jeux et jouets annoncés par la [Ville de Sainte-Sigolène](https://www.sainte-sigolene.fr/decouvrir-bouger/culture/ludotheque-ricochet/), c'est une façon de varier les activités familiales sans acheter une nouvelle boîte à chaque envie.

## Jouer sur place ou emprunter des jeux

Sur place, les familles peuvent essayer différents jeux et demander conseil aux ludothécaires. C'est particulièrement pratique pour découvrir les règles d'un jeu de société, trouver une activité qui plaise à plusieurs âges ou simplement partager un moment autour d'une table.

Le prêt permet ensuite de prolonger la découverte à la maison. Avant un premier emprunt, renseignez-vous sur les conditions d'inscription, le nombre de jeux autorisés et la durée de prêt: ces modalités ne sont pas suffisamment précisées dans les informations publiques consultées.

Ricochet propose aussi une activité itinérante. Les lieux et dates d'intervention sont à vérifier auprès de l'équipe, indépendamment de l'accueil à Sainte-Sigolène.

## Des jeux pour les petits comme pour les grands

Les plus jeunes peuvent découvrir des jeux d'éveil, de manipulation ou d'imitation. Pour les enfants d'âge scolaire, les constructions et les jeux à règles simples sont de bonnes portes d'entrée. Les plus grands peuvent explorer des jeux de cartes, de stratégie ou d'ambiance.

Les ludothécaires peuvent aider à choisir selon l'âge, le nombre de joueurs et les envies de chacun. Si vous souhaitez comparer quelques jeux de cartes familiaux avant de faire votre choix, notre [guide Papageno, Dékal, Hilo et Pixies](https://www.fam-space.fr/cadeaux/guides/papageno-dekal-hilo-ou-pixies-quel-jeu-de-cartes-familial-choisir/) présente leurs différences. Il ne faut toutefois pas en déduire que ces quatre titres sont disponibles à Ricochet.

## Anniversaires et animations

La ludothèque propose également des anniversaires sur réservation. D'après [Gorges de la Loire](https://www.gorgesdelaloire.fr/equipement/ludotheque-ricochet/), les formules comprennent un anniversaire pendant un accueil tout public, un après-midi de jeux privatisé ou une découverte autour d'un escape game.

Ces prestations ont leurs propres conditions. Contactez la structure pour connaître les âges concernés, les tarifs, les places disponibles et les modalités de réservation. Des animations ponctuelles et des soirées jeux peuvent aussi être organisées, mais elles ne correspondent pas à des horaires d'accueil permanents.

## Adresse, tarifs et horaires

**Adresse:** 14 avenue Marinéo, 43600 Sainte-Sigolène. La fiche touristique [My Haute-Loire](https://www.myhauteloire.fr/activite-auvergne/ludotheque-ricochet/) signale un parking à proximité et indique le téléphone **04 71 58 47 70**.

Les tarifs famille actuellement affichés par les fiches touristiques sont les suivants:

- **20 €** pour les familles de la communauté de communes Marches du Velay-Rochebaron (CCMVR).
- **25 €** pour les familles extérieures à la CCMVR.
- **Gratuité annoncée pour les enfants de moins d'un an.**

Ces montants ne sont pas accompagnés d'une confirmation datée pour novembre 2026. Vérifiez leur validité et ce qu'ils comprennent exactement, notamment le jeu sur place et le prêt, avant de vous déplacer.

**Horaires:** les plages d'ouverture publiées sur certaines fiches concernent une période antérieure, notamment janvier à juillet 2026. Elles ne permettent pas de garantir les horaires de novembre. Un appel avant la visite est donc préférable, surtout pendant les vacances scolaires.

## Bien préparer sa première visite

Pour profiter de Ricochet, indiquez simplement à l'équipe l'âge des enfants et les types de jeux recherchés. Si vous souhaitez repartir avec des jeux, demandez les justificatifs nécessaires, les règles de prêt et les modalités de retour.

Pour les familles avec un bébé ou une poussette, les conditions précises d'accueil et l'accessibilité n'ont pas pu être confirmées dans les sources consultées. Mieux vaut les vérifier directement avec la ludothèque.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | Ludothèque du Choletais: jouer sur place et emprunter en famille | parentalite | Cholet, Maine-et-Loire, Pays de la Loire
- /articles/vie-pratique/ludotheques-dans-le-gers-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques dans le Gers: où jouer et emprunter des jeux en famille | vie-pratique | Auch, Gers, Occitanie
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ? | vie-pratique | Val-de-Marne, Île-de-France
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/voyages/le-puy-en-velay-avec-des-enfants-ou-dormir-pour-visiter-la-ville-a-pied/ | Le Puy-en-Velay avec des enfants: où dormir pour visiter la ville à pied | voyages | Le Puy-en-Velay, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Grand Nancy: où jouer en famille et emprunter des jeux | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/sorties/parc-family-aventure-en-haute-loire-tarifs-parcours-et-conseils-en-famille/ | Parc Family Aventure La Séauve: tarifs 2026 et parcours dès 3 ans | sorties | La Séauve-sur-Semène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/ | Ludothèque Ricochet à Sainte-Sigolène: jouer et emprunter en famille | vie-pratique | Sainte-Sigolène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/maison/composter-en-haute-loire-quelles-solutions-avec-ou-sans-jardin/ | Composter en Haute-Loire: quelles solutions avec ou sans jardin? | maison | Haute-Loire, Auvergne-Rhône-Alpes
- /articles/activites/lac-du-bouchet-en-famille-tour-du-lac-baignade-et-activites/ | Lac du Bouchet en famille: tour du lac, baignade et activités | activites | Cayres, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-du-mazet-saint-voy-preparer-le-week-end-des-28-et-29-novembre/ | Marché de Noël du Mazet-Saint-Voy: préparer le week-end des 28 et 29 novembre | evenements | Mazet-Saint-Voy, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/maison/renovation-en-haute-loire-demarches-a-faire-avant-le-3-aout/ | Rénovation en Haute-Loire: comment reprendre ses démarches France Rénov après la maintenance | maison | Le Puy-en-Velay, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/cars-nomad-dans-le-calvados-en-famille-lignes-utiles-billets-et-limites-a-connaitre/ | Cars Nomad dans le Calvados en famille: lignes utiles, billets et limites à connaître | vie-pratique | Calvados, Normandie
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/navigo-2027-en-seine-et-marne-ticket-liberte-ou-forfait-que-choisir-en-famille/ | Navigo 2027 en Seine-et-Marne: ticket, Liberté+ ou forfait, que choisir en famille ? | vie-pratique | Seine-et-Marne, Île-de-France
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | 2026-12-11T20:34:07.155Z
- refresh | /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-12-11T09:27:28.259Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-24T19:32:32.814Z
- refresh | /articles/activites/lac-du-bouchet-en-famille-tour-du-lac-baignade-et-activites/ | 2026-11-10T18:29:12.894Z
- refresh | /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | 2026-11-10T03:33:47.847Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-09T12:50:22.314Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
