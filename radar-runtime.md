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
  src: /images/articles/2026/12/abbaye-de-fontfroide-en-famille-une-chasse-au-tresor-au-coeur-du-moyen-age.webp
  alt: Galerie voûtée et colonnes du cloître de l’abbaye de Fontfroide, près de Narbonne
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
radar:
  schemaVersion: 1
  phase: 1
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
---

## Mission retenue
Améliorer le guide familial de l'abbaye de Fontfroide, près de Narbonne, sans changer de sujet ni refaire l'article.

## Pourquoi cette mission
Le signal GSC « uncertain » (21 puis 4 impressions sur deux fenêtres de trois jours) ne prouve aucune perte de classement. En revanche, des lacunes pratiques ont été constatées indépendamment dans l'article : le paragraphe transport évoque un bus saisonnier Narbonne-Fontfroide, alors que la FAQ actuelle de l'abbaye ne confirme aucun bus direct. La ligne 12 affichée par Citibus dans ses horaires 2026-2027 dessert Narbonne-Gruissan, et non l'abbaye. Les modalités et coûts du jeu et des différentes visites restent également à distinguer clairement.

## Décision du lecteur
Savoir quelle formule convient à l'âge des enfants, combien payer réellement selon leur âge et la composition familiale, et s'il est possible de rejoindre le monument sans voiture.

## Faits à traiter
- Recontrôler à la billetterie la différence entre le jeu de chasse au trésor (+5 € selon la FAQ, unité non précisée) et le tarif d'entrée annoncé « à partir de 10 € » sur la page famille : ne pas les additionner ou les confondre sans preuve. Vérifier également l'éligibilité des enfants de six ans, la grille famille à 42 € / 51 € et le prix adulte de 14 € présent dans la grille face aux 14,50 € cités ailleurs.
- Présenter la durée et les contraintes de chaque formule selon les sources actuelles (libre environ 1 h à 1 h 30; visite guidée classique et visite Fayet distinctes; la FAQ donne une durée différente). Ne pas annoncer une activité disponible à une date donnée sans contrôle de la billetterie.
- Corriger l'information de transport : aucun bus direct confirmé; ne pas affirmer l'existence d'une navette estivale ou conseiller une ligne 12 vers Bizanet sans itinéraire 2026-2027 vérifié. Pour une visite sans voiture, prévoir l'organisation d'un taxi aller-retour et son coût avant l'achat des billets.
- Conserver les explications du patrimoine, la chasse au trésor, l'accessibilité et ses réserves, les horaires hivernaux sous réserve de vérification, le stationnement, la restauration, les deux images et crédits, ainsi que l'hébergement existant. Ne modifier `updatedAt` que si la correction éditoriale est significative.

## Sources de départ
- Exploitant, visites et grille : https://www.fontfroide.com/visiter-labbaye-de-fontfroide/
- Exploitant, FAQ transport, jeu et accessibilité : https://www.fontfroide.com/faq/
- Billetterie organisateur : https://www.billetweb.fr/pro/abbayedefontfroide
- Transporteur Citibus, itinéraire ligne 12 et horaires en vigueur : https://www.citibus.fr/se-deplacer/lignes/ligne-bus-12-0
- Hôtelier Accor, chambre familiale : https://all.accor.com/hotel/2572/index.fr.shtml

## Affiliation
Conserver https://www.booking.com/hotel/fr/etap-narbonne-sud.fr.html : la recherche web alternative a retrouvé la même adresse (rue Becquerel, ZI La Coupe, Narbonne), des chambres familiales de quatre personnes et le stationnement gratuit; Accor corrobore la capacité familiale. Les prix, disponibilités et conditions d'annulation pour les dates des lecteurs restent à vérifier à la réservation. Aucun billet partenaire précis pour l'abbaye n'a été vérifié.

## Continuations internes
Le guide « Narbonne en famille hors saison » peut prendre le relais pour l'organisation plus large d'un week-end : /articles/voyages/narbonne-en-famille-hors-saison-un-week-end-entre-romains-halles-et-canal/.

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
