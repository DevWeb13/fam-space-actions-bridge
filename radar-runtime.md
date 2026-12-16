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
title: "Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge"
subtitle: Choisir la visite, comparer les billets et préparer l'accès depuis Narbonne
summary: "Chasse au trésor, visite libre ou guidée: comparez les durées, les tarifs familiaux et les transports pour découvrir l'abbaye de Fontfroide avec les enfants."
slug: abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age
status: published
publishedAt: 2026-12-03T01:58:35+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Narbonne
  department: Aude
  region: Occitanie
topic:
  key: activites|narbonne|abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age|2026
  keywords:
    - abbaye de Fontfroide en famille
    - chasse au trésor Fontfroide
    - activité enfants Narbonne
    - visite abbaye Aude
image:
  src: /images/articles/2026/12/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age.webp
  alt: Galerie voûtée et colonnes du cloître de l’abbaye de Fontfroide, près de Narbonne
sources:
  - title: "Abbaye de Fontfroide: visites, tarifs et horaires"
    url: https://www.fontfroide.com/visiter-labbaye-de-fontfroide/
    accessedAt: 2026-12-16
  - title: "Abbaye de Fontfroide: questions fréquentes"
    url: https://www.fontfroide.com/faq/
    accessedAt: 2026-12-16
  - title: "Office de tourisme de Carcassonne: abbaye de Fontfroide"
    url: https://www.tourisme-carcassonne.fr/activite-loisir/abbaye-de-fontfroide/
  - title: Billetterie officielle de Fontfroide
    url: https://www.billetweb.fr/pro/abbayedefontfroide
    accessedAt: 2026-12-16
  - title: "Abbaye de Fontfroide: annonce concernant le marché de Noël"
    url: https://www.fontfroide.com/
  - title: "Tourisme Occitanie: ligne liO car 407"
    url: https://www.tourisme-occitanie.com/rail-tour/car/ligne-407-lio-car/
    accessedAt: 2026-12-16
  - title: "Accor: ibis budget Narbonne Sud"
    url: https://all.accor.com/hotel/2572/index.fr.shtml
    accessedAt: 2026-12-16
affiliate:
  enabled: true
  type: travel
  destination: Narbonne
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/activites/(2026)/(12)/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/index.md
  targetSha: 524092caf9368e4480b97a21de7c5a35c6ae22b4
  targetUrl: /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/
  decision: Choisir entre chasse au trésor, visite libre et guidée, calculer le bon tarif familial et organiser un accès réaliste à Fontfroide avec les enfants.
  affiliationPotential: Conserver l'ibis budget Narbonne Sud A9/A61 sur Booking.com, fiche identifiée et chambre familiale de quatre places corroborée. Aucun billet Fontfroide pertinent identifié sur Tiqets, GetYourGuide ou Klook.
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: uncertain
    basis: "Visibilité récente : 21 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-12
    recentEnd: 2026-12-14
    peakImpressions: 21
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - abadía de fontfroide
      - abbaye de fontfroide tarif
      - abbaye de fontfroide visite
reviewAt: 2027-01-02
---

<!-- article-image-credit -->
*Photo: [Emmanuel Verhaque](https://commons.wikimedia.org/wiki/File:Cloitre_Abbaye_de_Fontfroide.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans les collines boisées des Corbières, près de Narbonne, l'abbaye de Fontfroide permet aux enfants de découvrir le Moyen Âge autrement qu'avec un livre d'histoire. On y explore les lieux où vivaient les moines cisterciens. Pour une sortie réussie, il faut surtout choisir entre une découverte libre, une chasse au trésor et une visite commentée, puis calculer le budget selon l'âge des enfants.

## Explorer le cloître et comprendre la vie des moines

<!-- article-image-body:01 -->

![Salle capitulaire de l’abbaye de Fontfroide et sa voûte gothique](/images/articles/2026/12/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age-body-01.webp)

*Photo: [Calblas78](https://commons.wikimedia.org/wiki/File:Sala_Capitular_de_la_Abad%C3%ADa_Fonfroide,_cuya_crucer%C3%ADa_g%C3%B3tica_fue_construida_entre_1180_y_1280.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le cloître, galerie entourant une cour, reliait les principaux espaces de vie. Dans le réfectoire, les religieux prenaient leurs repas; dans la salle capitulaire, ils se réunissaient pour discuter des affaires de la communauté. L'église était consacrée à la prière.

Avec les enfants, cherchez les différences entre les ouvertures arrondies et pointues, observez les colonnes du cloître et comparez la hauteur des salles. Pourquoi une église est-elle si haute alors que les autres pièces ont des proportions plus modestes ? Ces questions donnent du sens aux pierres sans transformer la promenade en cours d'histoire.

Fontfroide ne raconte pas seulement le Moyen Âge. Comme le rappelle [l'office de tourisme de Carcassonne](https://www.tourisme-carcassonne.fr/activite-loisir/abbaye-de-fontfroide/), Gustave Fayet, artiste et collectionneur, a acquis le monument en 1908. Les jardins et le patrimoine artistique témoignent aussi de cette seconde vie.

## Chasse au trésor, visite libre ou visite guidée ?

**La chasse au trésor** est le choix le plus ludique pour des enfants qui aiment chercher des indices et résoudre des énigmes. L'[abbaye présente son parcours familial](https://www.fontfroide.com/visiter-labbaye-de-fontfroide/) comme une activité d'environ 1 h à 1 h 30. Sa FAQ mentionne un supplément de 5 € pour le jeu proposé à l'accueil, tandis que la rubrique « visites en famille » affiche « à partir de 10 € ». Ces indications ne précisent pas clairement si le supplément se paie par enfant ou par support ni comment il se combine avec le billet d'entrée. Faites confirmer le coût total, la disponibilité du jeu et l'âge conseillé avant de réserver; un adulte pourra aider les enfants qui ne lisent pas encore.

**La visite libre** dure en moyenne 1 h à 1 h 30. Elle permet de parcourir les salles et les jardins à son rythme avec un plan ou un dépliant. C'est l'option la plus souple avec de jeunes enfants, notamment si l'on souhaite prévoir des pauses.

**La visite guidée classique** aide à comprendre l'architecture et la vie monastique, mais demande davantage d'attention. La page des visites annonce environ une heure; la FAQ évoque plutôt 1 h 15 à 1 h 30, avec une durée réduite pour certaines visites estivales. Vérifiez la durée du créneau choisi. Les parcours artistiques consacrés à Gustave Fayet et aux œuvres de Fontfroide constituent une autre option, avec des conditions et parfois un billet distincts: ils ne remplacent pas automatiquement la visite familiale.

## Combien coûte la visite pour une famille ?

La grille générale publiée par [l'abbaye](https://www.fontfroide.com/visiter-labbaye-de-fontfroide/) indique, pour **la visite libre**:

- Adulte: 14 €.
- Jeune de 6 à 25 ans: 10 €.
- Petit enfant: gratuit selon la tranche « 0-6 ans » affichée.
- Forfait de deux adultes et deux enfants: 42 €.

Deux adultes avec deux enfants payant chacun 10 € dépenseraient 48 € à l'unité: le forfait à 42 € économise alors 6 €. Avec un enfant de 4 ans et un autre de 9 ans, les billets à l'unité totalisent en revanche 38 €. Le forfait n'est donc pas automatiquement avantageux. **À 6 ans exactement**, les tranches « 0-6 ans » et « 6-25 ans » se chevauchent sur la grille: demandez quel tarif s'applique.

Pour **la visite guidée**, la grille affiche 17,50 € par adulte, 12 € par jeune et 51 € pour deux adultes et deux enfants. Un autre passage de la page détaille le prix adulte sous la forme « entrée à 14,50 € + 3 € de guidage », tandis que la visite libre est annoncée à 14 € dans le tableau. Ce décalage appelle une vérification du prix réellement facturé. Le site présente aussi des parcours thématiques plus chers ou à réserver séparément.

Ces montants sont des repères affichés, pas un devis de réservation. La chasse au trésor, lorsqu'elle fait l'objet d'un supplément, n'est pas incluse dans ces comparaisons. Pour éviter une mauvaise surprise, confirmez les billets familiaux, l'âge des enfants et le jeu auprès de la billetterie ou au 04 68 45 11 08.

## Quand venir en hiver ?

Pour la période de novembre à mars, l'abbaye annonce une ouverture de 10 h 30 à 17 h et une dernière admission trente minutes avant la fermeture. Avec des enfants, arriver avant 15 h permet de profiter du monument sans terminer la visite à la hâte.

Le calendrier officiel indique une fermeture le **25 décembre 2026**, le **1er janvier 2027** et du **4 au 10 janvier 2027**. Avant de partir, vérifiez toujours les dates d'ouverture et les créneaux réservables: certaines anciennes pages de billetterie affichent encore des sessions estivales.

Prévoyez des vêtements chauds et des chaussures adaptées aux pavements parfois humides. Le cloître est ouvert sur sa cour; les jardins peuvent compléter la sortie si la météo le permet.

## Accès, poussettes et restauration

L'abbaye se trouve sur la route départementale 613, à Narbonne. En voiture, suivez la direction de Fontfroide depuis la sortie Narbonne Sud des autoroutes A9 ou A61. **Le parking est gratuit.**

**Sans voiture, la saison est décisive.** La [ligne régionale liO 407 Narbonne-Lagrasse](https://www.tourisme-occitanie.com/rail-tour/car/ligne-407-lio-car/) dessert l'arrêt « Abbaye de Fontfroide » **en été**, selon l'office régional de tourisme. Ne transposez pas ses horaires de juillet-août au reste de l'année. Avant un voyage estival, consultez le calendrier et les horaires de l'aller **et du retour** sur liO. Hors saison, ne comptez pas sur une liaison directe: organisez plutôt un taxi aller-retour depuis Narbonne et vérifiez son tarif avant d'acheter les billets. Bizanet se trouve à plusieurs kilomètres du monument et n'est pas un arrêt de remplacement pratique à pied avec de jeunes enfants.

Les pavements anciens et les cours gravillonnées compliquent parfois les déplacements avec une poussette; un porte-bébé peut être plus pratique sur certains passages. Des rampes desservent les principales salles, mais le dortoir des convers à l'étage et les jardins en terrasses ne sont pas accessibles en fauteuil roulant. Une dépose-minute facilite l'accès à l'accueil. Les familles ayant des besoins d'accessibilité particuliers peuvent demander un parcours adapté.

Un restaurant et un espace de restauration rapide sont annoncés sur place. Vérifiez leurs jours d'ouverture en basse saison; la réservation est conseillée pour le restaurant, surtout si vous prévoyez de déjeuner à une heure précise.

## Faire étape au sud de Narbonne

Pour intégrer Fontfroide à un week-end dans l'Aude, l'[ibis budget Narbonne Sud A9/A61](https://www.booking.com/hotel/fr/etap-narbonne-sud.fr.html), rue Becquerel dans la zone de La Coupe, propose des chambres familiales pour quatre personnes et un parking gratuit. Comparez les couchages réellement proposés, les tarifs, les disponibilités et les conditions d'annulation pour vos dates, avec l'âge des enfants.

Pour organiser les autres visites du séjour sans rallonger inutilement cette sortie, retrouvez notre guide [Narbonne en famille hors saison](https://www.fam-space.fr/articles/voyages/narbonne-en-famille-hors-saison-un-week-end-entre-romains-halles-et-canal/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/activites/(2026)/(12)/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/index.md

---
title: "Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge"
subtitle: Choisir son parcours et préparer une visite près de Narbonne
summary: "Explorez l’abbaye de Fontfroide avec vos enfants: chasse au trésor, vie des moines, tarifs familiaux et conseils pour organiser votre visite."
slug: abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age
status: published
publishedAt: 2026-12-03T01:58:35+01:00
updatedAt: null
category: activites
readingTime: 4
location:
  city: Narbonne
  department: Aude
  region: Occitanie
topic:
  key: activites|narbonne|abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age|2026
  keywords:
    - abbaye de Fontfroide en famille
    - chasse au trésor Fontfroide
    - activité enfants Narbonne
    - visite abbaye Aude
image:
  src: "/images/articles/2026/12/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age.webp"
  alt: "Galerie voûtée et colonnes du cloître de l’abbaye de Fontfroide, près de Narbonne"
sources:
  - title: "Abbaye de Fontfroide: visites, tarifs et horaires"
    url: https://www.fontfroide.com/visiter-labbaye-de-fontfroide/
  - title: "Abbaye de Fontfroide: questions fréquentes"
    url: https://www.fontfroide.com/faq/
  - title: "Office de tourisme de Carcassonne: abbaye de Fontfroide"
    url: https://www.tourisme-carcassonne.fr/activite-loisir/abbaye-de-fontfroide/
  - title: Billetterie officielle de Fontfroide
    url: https://www.billetweb.fr/pro/abbayedefontfroide
  - title: "Abbaye de Fontfroide: annonce concernant le marché de Noël"
    url: https://www.fontfroide.com/
affiliate:
  enabled: true
  type: travel
  destination: Narbonne
---
<!-- article-image-credit -->
*Photo: [Emmanuel Verhaque](https://commons.wikimedia.org/wiki/File:Cloitre_Abbaye_de_Fontfroide.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au milieu des collines boisées des Corbières, près de Narbonne, l’abbaye de Fontfroide offre un décor idéal pour découvrir le Moyen Âge autrement qu’à travers un manuel scolaire. Dans cet ancien monastère cistercien, les enfants peuvent explorer les lieux où les religieux priaient, mangeaient et se réunissaient, mais aussi partir à la recherche d’indices grâce à une chasse au trésor.

## Remonter le temps dans les salles de l’abbaye

<!-- article-image-body:01 -->

![Salle capitulaire de l’abbaye de Fontfroide et sa voûte gothique](/images/articles/2026/12/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age-body-01.webp)

*Photo: [Calblas78](https://commons.wikimedia.org/wiki/File:Sala_Capitular_de_la_Abad%C3%ADa_Fonfroide,_cuya_crucer%C3%ADa_g%C3%B3tica_fue_construida_entre_1180_y_1280.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le cloître, galerie entourant une cour, reliait les principaux espaces de vie. Dans le réfectoire, les religieux prenaient leurs repas; dans la salle capitulaire, ils se réunissaient pour discuter des affaires de la communauté. L’église était consacrée à la prière.

Avec les enfants, cherchez les différences entre les ouvertures arrondies et pointues, observez les colonnes du cloître et comparez la hauteur des salles. Pourquoi une église est-elle si haute alors que les autres pièces ont des proportions plus modestes ? Ces questions donnent du sens aux pierres sans transformer la promenade en cours d’histoire.

Fontfroide ne raconte pas seulement le Moyen Âge. Comme le rappelle [l’office de tourisme de Carcassonne](https://www.tourisme-carcassonne.fr/activite-loisir/abbaye-de-fontfroide/), Gustave Fayet, artiste et collectionneur, a acquis le monument en 1908. Les jardins et le patrimoine artistique témoignent aussi de cette seconde vie.

## Chasse au trésor, visite libre ou visite guidée ?

**La chasse au trésor** invite les enfants à observer les détails du monument et à résoudre des énigmes. Comptez entre une heure et une heure et demie. La [FAQ de l’abbaye](https://www.fontfroide.com/faq/) annonce un supplément de 5 € pour le jeu disponible à l’accueil, sans préciser si ce montant s’applique par enfant ou par support. Renseignez-vous sur ce point et sur l’âge conseillé avant l’achat. Un adulte peut accompagner les enfants qui ne lisent pas encore.

**La visite libre** permet de découvrir les salles à son rythme, avec un document de visite. Elle convient notamment aux familles avec un tout-petit.

**La visite guidée** intéressera davantage les enfants déjà curieux d’histoire et les adolescents. Comptez environ une heure à une heure et demie selon le parcours annoncé et vérifiez le créneau choisi lors de la réservation.

## Quel budget prévoir ?

La grille de visite libre consultée le 3 décembre 2026 sur la [page officielle des visites](https://www.fontfroide.com/visiter-labbaye-de-fontfroide/) indique les montants suivants, également repris par l’office de tourisme:

- Adulte: 14 €.
- Jeune de 6 à 25 ans: 10 €.
- Enfant de moins de 6 ans: gratuit.
- Forfait pour deux adultes et deux enfants: 42 €.

Pour deux adultes accompagnés de deux enfants payants, le forfait économise 6 € sur les billets individuels. Avec un enfant de 4 ans et un autre de 9 ans, les entrées individuelles reviennent en revanche à 38 €. Ces montants ne comprennent pas le jeu.

La visite guidée est affichée à 17,50 € par adulte, 12 € par jeune et 51 € pour le forfait familial. Le site mentionne aussi une entrée adulte à 14,50 € avant supplément de guidage, contre 14 € dans sa grille. Le tarif applicable aux enfants de 6 ans est également ambigu. Vérifiez donc le montant définitif et les conditions du forfait sur la [billetterie officielle](https://www.billetweb.fr/pro/abbayedefontfroide) ou auprès de l’accueil (04 68 45 11 08).

## Préparer une visite en hiver

En décembre 2026, le monument est ouvert de 10 h 30 à 17 h, sauf le 25 décembre. La dernière admission est à 16 h 30, mais mieux vaut arriver avant 15 h pour profiter du parcours. L’abbaye ferme également le 1er janvier et du 4 au 10 janvier 2027.

Attention si vous aviez prévu une sortie festive: le [site de Fontfroide](https://www.fontfroide.com/) annonce l’annulation du marché de Noël des 5 et 6 décembre 2026.

Prévoyez des vêtements chauds et des chaussures adaptées aux pavements humides. Le cloître est ouvert sur sa cour et les jardins peuvent compléter la visite lorsque la météo le permet.

## Accès, poussettes et restauration

Les pavements anciens et les cours gravillonnées compliquent parfois les déplacements avec une poussette. Un porte-bébé peut être plus pratique sur ces portions. Des rampes desservent les principales salles, mais le dortoir des convers à l’étage et les jardins en terrasses ne sont pas accessibles en fauteuil roulant. Une dépose-minute facilite l’accès à l’accueil.

L’abbaye se trouve sur la route départementale 613, à Narbonne. Le parking est gratuit. Selon l’exploitant, le bus depuis Narbonne ne circule qu’en juillet et août: en hiver, prévoyez une voiture ou un taxi si vous arrivez en train.

Un restaurant et un espace de restauration rapide sont annoncés sur place. Vérifiez leurs jours d’ouverture en basse saison et réservez si vous souhaitez déjeuner au restaurant.

## Faire étape au sud de Narbonne

Pour intégrer Fontfroide à un week-end dans l’Aude, l’[ibis budget Narbonne Sud A9/A61](https://www.booking.com/hotel/fr/etap-narbonne-sud.fr.html), près de la sortie d’autoroute, propose des chambres familiales pouvant accueillir quatre personnes et un parking gratuit. Vérifiez les disponibilités et les tarifs selon vos dates et l’âge des enfants.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/narbonne-en-famille-hors-saison-un-week-end-entre-romains-halles-et-canal/ | Narbonne en famille hors saison: un week-end entre Romains, Halles et canal | voyages | Narbonne, Aude, Occitanie
- /articles/bons-plans/propriano-en-famille-une-chasse-au-tresor-gratuite-pour-decouvrir-la-ville/ | Propriano en famille: une chasse au trésor gratuite pour découvrir la ville | bons-plans | Propriano, Corse-du-Sud, Corse
- /articles/sorties/chasse-tresor-lisle-sur-tarn-famille-2026/ | Chasse au trésor à Lisle-sur-Tarn: une balade gourmande en famille | sorties | Lisle-sur-Tarn, Tarn, Occitanie
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/activites/chateau-du-haut-koenigsbourg-en-famille-explorer-la-vie-au-moyen-age/ | Château du Haut-Koenigsbourg en famille: explorer la vie au Moyen Âge | activites | Orschwiller, Bas-Rhin, Grand Est
- /articles/bons-plans/vira-vasa-a-hossegor-quelle-chasse-au-tresor-gratuite-choisir/ | Vira & Vasa à Hossegor: quelle chasse au trésor gratuite choisir? | bons-plans | Soorts-Hossegor, Landes, Nouvelle-Aquitaine
- /articles/evenements/monument-jeu-d-enfant-2026-comment-choisir-une-visite-adaptee-a-l-age-des-enfants/ | Monument jeu d'enfant 2026: comment choisir une visite adaptée à l'âge des enfants | evenements
- /articles/activites/monastere-royal-de-brou-en-famille-jeux-cloitres-et-tarifs/ | Monastère royal de Brou en famille: jeux, cloîtres et tarifs | activites | Bourg-en-Bresse, Ain, Auvergne-Rhône-Alpes
- /articles/activites/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age/ | Abbaye de Fontfroide en famille: une chasse au trésor au cœur du Moyen Âge | activites | Narbonne, Aude, Occitanie
- /articles/sorties/chateau-et-remparts-de-carcassonne-en-famille-preparer-la-visite-en-hiver/ | Château et remparts de Carcassonne en famille: préparer la visite en hiver | sorties | Carcassonne, Aude, Occitanie
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/evenements/carnaval-de-limoux-2027-en-famille-dates-fecos-et-conseils-pratiques/ | Carnaval de Limoux 2027 en famille: dates, Fécos et conseils pratiques | evenements | Limoux, Aude, Occitanie
- /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | Saint-Nicolas 2026 à Carcassonne: campements médiévaux et marche aux flambeaux en famille | evenements | Carcassonne, Aude, Occitanie
- /articles/voyages/gouffre-geant-de-cabrespine-en-famille-quelle-visite-choisir-en-2026/ | Gouffre Géant de Cabrespine en famille: quelle visite choisir en 2026? | voyages | Cabrespine, Aude, Occitanie
- /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | Réserve Africaine de Sigean: combien de temps prévoir entre safari et visite à pied ? | sorties | Sigean, Aude, Occitanie
- /articles/voyages/carcassonne-en-famille-1-ou-2-jours-billets-et-budget-a-prevoir/ | Carcassonne en famille: 1 ou 2 jours, billets et budget à prévoir | voyages | Carcassonne, Aude, Occitanie
- /articles/sorties/petit-archeologue-puilaurens-famille-2026/ | Le petit archéologue à Puilaurens: un jeu de piste en famille | sorties | Puilaurens, Aude, Occitanie
- /articles/activites/les-alignements-de-carnac-en-famille-comprendre-les-menhirs-et-choisir-sa-visite/ | Les alignements de Carnac en famille: comprendre les menhirs et choisir sa visite | activites | Carnac, Morbihan, Bretagne
- /articles/activites/chateau-de-savigny-les-beaune-en-famille-avions-voitures-et-pompiers/ | Château de Savigny-lès-Beaune en famille: avions, voitures et pompiers | activites | Savigny-lès-Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/marais-salants-de-guerande-en-famille-quelle-visite-choisir/ | Marais salants de Guérande en famille: quelle visite choisir? | activites | Guérande, Loire-Atlantique, Pays de la Loire
- /articles/activites/le-lagon-de-mayotte-en-famille-choisir-sa-journee-en-bateau/ | Le lagon de Mayotte en famille: choisir sa journée en bateau | activites | Mayotte
- /articles/activites/jardin-de-balata-en-famille-colibris-plantes-etonnantes-et-passerelles/ | Jardin de Balata en famille: colibris, plantes étonnantes et passerelles | activites | Fort-de-France, Martinique, Martinique

### Historique Radar lié

- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-10-02T18:25:59.965Z
- refresh | /articles/sorties/reserve-africaine-de-sigean-combien-de-temps-prevoir-entre-safari-et-visite-a-pied/ | 2026-11-21T13:54:20.292Z
- opportunity | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-10-27T00:35:14.931Z
- refresh | /articles/evenements/saint-nicolas-2026-a-carcassonne-marche-aux-flambeaux-ou-campements-medievaux-avec-les-enfants/ | 2026-11-17T06:29:57.590Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
