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
title: "Médiathèques de l'Oise: livres, films et activités numériques à la maison"
subtitle: Où s'inscrire près de chez vous, quelles ressources choisir selon l'âge et comment activer votre accès
summary: "La Médiathèque départementale de l'Oise accompagne 219 bibliothèques: trouvez la vôtre, activez les ressources gratuites pour vos enfants et empruntez livres, films et magazines à la maison."
slug: mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison
status: published
publishedAt: 2026-12-07T13:02:32+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Oise
  region: Hauts-de-France
topic:
  key: vie-pratique|oise|mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison|2026
  keywords:
    - médiathèque numérique Oise
    - bibliothèque Oise
    - livres numériques jeunesse
    - activités numériques famille
image:
  src: /images/articles/2026/12/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison.webp
  alt: Façade de la médiathèque Maurice Schumann à Nogent-sur-Oise
sources:
  - title: Département de l'Oise - Médiathèque départementale
    url: https://oise.fr/actions/culture-et-patrimoine/les-structures-departementales/mediatheque-departementale-de-loise
  - title: Médiathèque départementale de l'Oise - Ma Médiathèque numérique
    url: https://mdo.oise.fr/numerique/ma-mediatheque-numerique
  - title: Médiathèque départementale de l'Oise - Prêt de livres numériques
    url: https://mdo.oise.fr/numerique/pret-du-livre-numerique-en-bib/comment-proposer-ce-nouveau-service
  - title: Médiathèque Maurice Schumann de Nogent-sur-Oise - Ressources en ligne
    url: https://mediatheque.nogentsuroise.fr/en-ligne
  - title: Annuaire service-public - Médiathèque départementale de l'Oise
    url: https://lannuaire.service-public.gouv.fr/hauts-de-france/oise/4305ff7d-bb15-49d8-98f6-c65df92349c7
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(12)/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/index.md
  targetSha: d6a6aac96f8baa600ab1fc111520f3a611a0209a
  targetUrl: /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/
  decision: "Savoir par où commencer selon sa situation : déjà inscrit ou non dans une bibliothèque de l'Oise, quelle ressource utiliser selon l'âge de l'enfant, et comment faire venir un document absent de sa bibliothèque locale."
  affiliationPotential: "Absence d'affiliation naturelle : service public gratuit des bibliothèques, sans déplacement ni réservation marchande."
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: coverage_loss
    basis: "Visibilité récente : 71 impressions sur trois jours, puis 19 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.244), sans recul de classement comparable établi."
    peakStart: 2026-12-12
    peakEnd: 2026-12-14
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 71
    recentImpressions: 19
    commonQueries: 1
    positionDelta: 0.596
    impressionRatio: 0.244
    focusQueries:
      - mdo oise
      - mediatheque de l'oise
      - mediatheque
      - mediatheque oise
      - mdo oise.fr
---

<!-- article-image-credit -->
*Photo: [P.poschadel](https://commons.wikimedia.org/wiki/File:Nogent-sur-Oise_(60),_m%C3%A9diath%C3%A8que_Maurice_Schumann,_rue_Gambetta.jpg) - [CC BY-SA 2.0 fr](https://creativecommons.org/licenses/by-sa/2.0/fr/deed.en/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Vous cherchez la médiathèque de l'Oise? Le bon réflexe n'est pas de vous rendre à la Médiathèque départementale de l'Oise (MDO), mais de pousser la porte de la bibliothèque la plus proche de chez vous. C'est elle qui vous inscrit, vous prête des documents et vous ouvre l'accès aux ressources numériques gratuites à utiliser à la maison: histoires pour les enfants, films, magazines et livres numériques.

## La MDO, un service pour les bibliothèques, pas une médiathèque ouverte au public

Le [Département de l'Oise](https://oise.fr/actions/culture-et-patrimoine/les-structures-departementales/mediatheque-departementale-de-loise) présente la MDO comme le centre de ressources des 219 bibliothèques de son réseau. Ses deux sites, à Beauvais et à Senlis, conseillent et forment les bibliothécaires, prêtent des documents aux bibliothèques et animent le réseau. L'[annuaire service-public](https://lannuaire.service-public.gouv.fr/hauts-de-france/oise/4305ff7d-bb15-49d8-98f6-c65df92349c7) le confirme: sauf exception, ce type de service n'est pas directement ouvert au public.

Concrètement, plus de 320 000 documents, livres, DVD, expositions et matériels d'animation, circulent entre les bibliothèques par échanges sur site ou par navettes de réservation. Si le livre que vous cherchez n'est pas dans les rayons de votre bibliothèque, demandez au personnel s'il peut le faire venir par ce réseau au lieu de renoncer: les réservations passent par votre bibliothèque, qui reste votre interlocuteur.

Pour trouver la bibliothèque de votre commune, partez du portail [mdo.oise.fr](https://mdo.oise.fr), qui propose l'outil « Trouver sa bibliothèque », puis adressez-vous directement à l'établissement. Les ressources en ligne sont gratuites pour les adhérents du réseau, mais les conditions et le tarif éventuel de l'inscription sont fixés localement: demandez dès l'inscription l'activation de l'accès numérique, elle n'est pas toujours automatique.

## Histoires, films, presse: que peut-on consulter?

La [présentation officielle de Ma Médiathèque numérique](https://mdo.oise.fr/numerique/ma-mediatheque-numerique) et le [catalogue de services de la médiathèque de Nogent-sur-Oise](https://mediatheque.nogentsuroise.fr/en-ligne) donnent un aperçu de l'offre, accessible 24 h/24 en streaming pour les ressources concernées.

- **Ma petite médiathèque:** plus de 2 500 contenus pour les enfants, vidéos et séries animées, documentaires, livres numériques et audio, jeux, activités créatives et musique. Le Département met en avant un espace sécurisé avec deux sites dédiés aux 4-11 ans. Pratique pour alterner écran, écoute et activité manuelle.
- **BibliOdyssée:** livres de littérature jeunesse adaptés aux lecteurs présentant des troubles DYS, notamment de 6 à 15 ans, construits avec des orthophonistes.
- **ARTE VOD:** films et documentaires à regarder en famille, en streaming ou en téléchargement selon le titre, avec le catalogue ARTE et la collection UniversCiné, plus de 5 000 films français et étrangers selon la médiathèque de Nogent-sur-Oise.
- **Cafeyn:** plus de 600 titres de journaux et magazines à feuilleter en ligne dès leur sortie.
- **Toutapprendre / Mozaik:** contenus d'autoformation pour apprendre ou réviser, selon les ressources proposées sur le portail.

L'offre exacte et les modalités d'utilisation dépendent de la ressource et de la bibliothèque de rattachement. La plupart des ressources se consultent en ligne, sans téléchargement, tandis que le prêt d'ebooks et certains films suivent des règles particulières.

## Peut-on emprunter des livres numériques?

<!-- article-image-body:01 -->

![Une lectrice consulte un texte sur une liseuse électronique](/images/articles/2026/12/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison-body-01.webp)

*Photo: [Per Palmkvist Knudsen](https://commons.wikimedia.org/wiki/File:Woman_reading_a_book_on_an_eReader.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Oui, lorsque votre bibliothèque propose ce service. La [MDO précise les conditions du prêt numérique](https://mdo.oise.fr/numerique/pret-du-livre-numerique-en-bib/comment-proposer-ce-nouveau-service): jusqu'à cinq livres numériques par mois, pour une durée de 30 jours chacun. Le service ne doit donc pas être confondu avec une bibliothèque de livres en accès illimité.

Les ebooks peuvent être téléchargés pour être lus sur un appareil compatible, mais la lecture hors connexion et la procédure d'installation dépendent du format et du logiciel utilisé. Vérifiez ces points avant de partir en vacances avec une liseuse ou une tablette. Pour les vidéos, les conditions de streaming et de téléchargement peuvent être différentes.

## Comment activer son accès en trois étapes?

1. **Vérifiez votre inscription.** Vous devez être adhérent d'une bibliothèque du réseau de la MDO. Si vous n'êtes pas encore inscrit, trouvez votre bibliothèque via le portail de la MDO et demandez l'inscription sur place, en précisant que vous voulez aussi les ressources numériques. Si vous avez déjà une carte, vérifiez qu'elle est toujours valide et demandez si votre établissement participe au service qui vous intéresse.
2. **Demandez l'activation des ressources numériques.** Vous pouvez passer par la [préinscription proposée par la MDO](https://mdo.oise.fr/numerique/ma-mediatheque-numerique), qui doit ensuite être validée par votre bibliothèque de rattachement. À Nogent-sur-Oise, la médiathèque indique qu'il est aussi possible de s'adresser au personnel ou d'utiliser son formulaire de contact. Un courriel de confirmation est envoyé après activation.
3. **Connectez-vous au portail.** Rendez-vous sur [mdo.oise.fr](https://mdo.oise.fr) et ouvrez « Mon Compte ». Pour une première connexion à Nogent-sur-Oise, la médiathèque recommande de passer par « Mot de passe oublié » afin de définir son mot de passe.

Si une ressource reste inaccessible malgré une carte valide, adressez-vous d'abord à votre bibliothèque. L'inscription aux ressources en ligne peut nécessiter une validation distincte, et le prêt d'ebooks n'est pas forcément proposé par tous les établissements.

Pour choisir une activité adaptée à votre enfant, commencez par Ma petite médiathèque ou BibliOdyssée selon son âge et ses besoins. Vous pourrez ensuite explorer les films, magazines et livres disponibles avec votre compte.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(12)/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/index.md

---
title: "Médiathèques de l'Oise: livres, films et activités numériques à la maison"
subtitle: Les ressources gratuites à découvrir et la marche à suivre pour y accéder
summary: "Livres numériques, films, histoires et activités pour les enfants: découvrez les ressources des médiathèques de l'Oise et comment activer votre accès."
slug: mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison
status: published
publishedAt: 2026-12-07T13:02:32+01:00
updatedAt: null
category: vie-pratique
readingTime: 3
location:
  city: ""
  department: Oise
  region: Hauts-de-France
topic:
  key: vie-pratique|oise|mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison|2026
  keywords:
    - médiathèque numérique Oise
    - bibliothèque Oise
    - livres numériques jeunesse
    - activités numériques famille
image:
  src: "/images/articles/2026/12/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison.webp"
  alt: "Façade de la médiathèque Maurice Schumann à Nogent-sur-Oise"
sources:
  - title: Département de l'Oise - Médiathèque départementale
    url: https://oise.fr/actions/culture-et-patrimoine/les-structures-departementales/mediatheque-departementale-de-loise
  - title: Médiathèque départementale de l'Oise - Ma Médiathèque numérique
    url: https://mdo.oise.fr/numerique/ma-mediatheque-numerique
  - title: Médiathèque départementale de l'Oise - Prêt de livres numériques
    url: https://mdo.oise.fr/numerique/pret-du-livre-numerique-en-bib/comment-proposer-ce-nouveau-service
  - title: Médiathèque Maurice Schumann de Nogent-sur-Oise - Ressources en ligne
    url: https://mediatheque.nogentsuroise.fr/en-ligne
---
<!-- article-image-credit -->
*Photo: [P.poschadel](https://commons.wikimedia.org/wiki/File:Nogent-sur-Oise_(60),_m%C3%A9diath%C3%A8que_Maurice_Schumann,_rue_Gambetta.jpg) - [CC BY-SA 2.0 fr](https://creativecommons.org/licenses/by-sa/2.0/fr/deed.en/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Une histoire à écouter avant le coucher, un film à regarder en famille ou un roman à lire sur une tablette: dans l'Oise, la bibliothèque peut aussi vous accompagner à la maison. La Médiathèque départementale de l'Oise (MDO) propose des ressources numériques aux habitants inscrits dans une bibliothèque de son réseau.

Le [Département de l'Oise](https://oise.fr/actions/culture-et-patrimoine/les-structures-departementales/mediatheque-departementale-de-loise) indique que ce réseau dessert 219 bibliothèques. Son offre de ressources en ligne est gratuite pour les adhérents, mais les conditions et le tarif éventuel de l'inscription à la bibliothèque sont fixés localement. Un accès numérique doit ensuite être activé.

## Histoires, films, presse: que peut-on consulter?

La [présentation officielle de Ma Médiathèque numérique](https://mdo.oise.fr/numerique/ma-mediatheque-numerique) et le [catalogue de services de la médiathèque de Nogent-sur-Oise](https://mediatheque.nogentsuroise.fr/en-ligne) donnent un aperçu de l'offre.

- **Ma petite médiathèque:** vidéos, histoires audio, livres, jeux et activités créatives pour les 3-12 ans. Pratique pour alterner écran, écoute et activité manuelle.
- **BibliOdyssée:** livres de littérature jeunesse adaptés aux lecteurs présentant des troubles DYS, notamment de 6 à 15 ans.
- **ARTE VOD:** films et documentaires à découvrir en famille, en choisissant un programme adapté à l'âge des enfants.
- **Cafeyn:** journaux et magazines à lire sur écran.
- **Toutapprendre / Mozaik:** contenus d'autoformation pour apprendre ou réviser, selon les ressources proposées sur le portail.

L'offre exacte et les modalités d'utilisation dépendent de la ressource et de la bibliothèque de rattachement. Les films et certaines activités se consultent en ligne, tandis que le prêt d'ebooks suit des règles particulières.

## Peut-on emprunter des livres numériques?

<!-- article-image-body:01 -->

![Une lectrice consulte un texte sur une liseuse électronique](/images/articles/2026/12/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison-body-01.webp)

*Photo: [Per Palmkvist Knudsen](https://commons.wikimedia.org/wiki/File:Woman_reading_a_book_on_an_eReader.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Oui, lorsque votre bibliothèque propose ce service. La [MDO précise les conditions du prêt numérique](https://mdo.oise.fr/numerique/pret-du-livre-numerique-en-bib/comment-proposer-ce-nouveau-service): jusqu'à cinq livres numériques par mois, pour une durée de 30 jours chacun. Le service ne doit donc pas être confondu avec une bibliothèque de livres en accès illimité.

Les ebooks peuvent être téléchargés pour être lus sur un appareil compatible, mais la lecture hors connexion et la procédure d'installation dépendent du format et du logiciel utilisé. Vérifiez ces points avant de partir en vacances avec une liseuse ou une tablette. Pour les vidéos, les conditions de streaming et de téléchargement peuvent être différentes.

## Comment activer son accès en trois étapes?

1. **Vérifiez votre inscription.** Vous devez être adhérent d'une bibliothèque du réseau de la MDO. Si vous avez déjà une carte, vérifiez qu'elle est toujours valide et demandez si votre établissement participe au service qui vous intéresse.
2. **Demandez l'activation des ressources numériques.** Vous pouvez passer par la [préinscription proposée par la MDO](https://mdo.oise.fr/numerique/ma-mediatheque-numerique), qui doit ensuite être validée par votre bibliothèque de rattachement. À Nogent-sur-Oise, la médiathèque indique qu'il est aussi possible de s'adresser au personnel ou d'utiliser son formulaire de contact. Un courriel de confirmation est envoyé après activation.
3. **Connectez-vous au portail.** Rendez-vous sur [mdo.oise.fr](https://mdo.oise.fr) et ouvrez « Mon Compte ». Pour une première connexion à Nogent-sur-Oise, la médiathèque recommande de passer par « Mot de passe oublié » afin de définir son mot de passe.

Si une ressource reste inaccessible malgré une carte valide, adressez-vous d'abord à votre bibliothèque. L'inscription aux ressources en ligne peut nécessiter une validation distincte, et le prêt d'ebooks n'est pas forcément proposé par tous les établissements.

Pour choisir une activité adaptée à votre enfant, commencez par Ma petite médiathèque ou BibliOdyssée selon son âge et ses besoins. Vous pourrez ensuite explorer les films, magazines et livres disponibles avec votre compte.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/vie-pratique/bibliotheques-de-la-marne-en-famille-livres-jeux-et-services-numeriques/ | Bibliothèques de la Marne en famille: livres, jeux et services numériques | vie-pratique | Marne, Grand Est
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/evenements/biblis-en-folie-2026-en-famille/ | Biblis en folie 2026: trois jours pour découvrir la médiathèque avec les enfants | evenements
- /articles/activites/cet-ete-je-lis-2026-en-famille/ | « Cet été, je lis ! » 2026: livres, ressources et idées pour les vacances | activites
- /articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/ | Vacances de la Toussaint 2026 à la Cité des sciences: les ateliers numériques gratuits avec des enfants | sorties | Paris, Paris, Île-de-France
- /articles/cuisine/maison-de-la-salers-visite-degustation-et-budget-avec-des-enfants/ | Maison de la Salers: visite, dégustation et budget avec des enfants | cuisine | Saint-Bonnet-de-Salers, Cantal, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/activites/musee-de-la-nacre-a-meru-en-famille-des-dominos-aux-ateliers-creatifs/ | Musée de la Nacre à Méru en famille: des dominos aux ateliers créatifs | activites | Méru, Oise, Hauts-de-France
- /articles/evenements/chambly-kids-festival-2027-quatre-spectacles-pour-les-enfants-dates-et-ages/ | Chambly Kids Festival 2027: quatre spectacles pour les enfants, dates et âges | evenements | Chambly, Oise, Hauts-de-France
- /articles/voyages/domaine-de-chaalis-en-famille-que-visiter-pendant-les-travaux/ | Domaine de Chaalis en famille: que visiter pendant les travaux ? | voyages | Fontaine-Chaalis, Oise, Hauts-de-France
- /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | Noël de Casse-Noisette 2026 à Pierrefonds: visites, dates et tarifs en famille | evenements | Pierrefonds, Oise, Hauts-de-France
- /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille | evenements | Chantilly, Oise, Hauts-de-France
- /articles/evenements/retro-game-festival-2026-a-beauvais-quel-jour-choisir-en-famille/ | Rétro Game Festival 2026 à Beauvais: programme, billets famille et animations enfants | evenements | Beauvais, Oise, Hauts-de-France
- /articles/evenements/noel-gaulois-2026-au-parc-asterix-billet-malin-noel-ou-flex-en-famille/ | Noël Gaulois 2026 au Parc Astérix: billets, spectacles et extras en famille | evenements | Plailly, Oise, Hauts-de-France
- /articles/evenements/halloween-2026-a-la-mer-de-sable-spectacles-parcours-effrayant-et-billets/ | Halloween 2026 à la Mer de Sable: spectacles, frissons et billets en famille | evenements | Ermenonville, Oise, Hauts-de-France
- /articles/sorties/chateau-de-compiegne-en-famille-que-visiter-et-comment-organiser-la-journee/ | Château de Compiègne en famille: que visiter et comment organiser la journée? | sorties | Compiègne, Oise, Hauts-de-France
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/navigo-2027-en-seine-et-marne-ticket-liberte-ou-forfait-que-choisir-en-famille/ | Navigo 2027 en Seine-et-Marne: ticket, Liberté+ ou forfait, que choisir en famille ? | vie-pratique | Seine-et-Marne, Île-de-France
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- refresh | /articles/sorties/chateau-de-compiegne-en-famille-que-visiter-et-comment-organiser-la-journee/ | 2026-12-19T11:46:50.224Z
- refresh | /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | 2026-12-11T14:06:49.468Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-28T11:29:58.641Z
- refresh | /articles/evenements/noel-gaulois-2026-au-parc-asterix-billet-malin-noel-ou-flex-en-famille/ | 2026-11-18T08:32:35.637Z
- refresh | /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | 2026-11-16T12:48:08.556Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-12T18:32:15.897Z
- opportunity | /articles/evenements/noel-de-casse-noisette-2026-a-pierrefonds-visite-libre-feerie-ou-aventure-a-jouer/ | 2026-10-27T07:35:50.437Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-10-26T21:31:06.119Z
- opportunity | /articles/evenements/retro-game-festival-2026-a-beauvais-quel-jour-choisir-en-famille/ | 2026-10-26T10:34:36.317Z
- opportunity | /articles/evenements/noel-gaulois-2026-au-parc-asterix-billet-malin-noel-ou-flex-en-famille/ | 2026-10-24T09:33:57.174Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
