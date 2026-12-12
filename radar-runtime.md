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
title: "Château de Sully-sur-Loire en famille: visites et activités pour les enfants"
subtitle: Jeux de piste, tarifs et conseils pour découvrir la forteresse du Loiret
summary: Découvrez les salles du château de Sully-sur-Loire avec les enfants, ses livrets-jeux et les informations pratiques pour organiser une visite en famille.
slug: chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants
status: published
publishedAt: 2026-11-19T11:58:16+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Sully-sur-Loire
  department: Loiret
  region: Centre-Val de Loire
topic:
  key: sorties|sully-sur-loire|chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants|2026
  keywords:
    - château de Sully-sur-Loire en famille
    - visite château Sully enfants
    - sortie famille Loiret
image:
  src: /images/articles/2026/11/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants.webp
  alt: Vue extérieure du château de Sully-sur-Loire, avec ses tours et ses douves
sources:
  - title: "Château de Sully-sur-Loire: visites et tarifs"
    url: https://www.chateausully.fr/preparer-sa-visite/visites-et-tarifs
  - title: "Château de Sully-sur-Loire: visites ludiques"
    url: https://www.chateausully.fr/preparer-sa-visite/visites-ludiques
  - title: "Château de Sully-sur-Loire: horaires d'ouverture"
    url: https://www.chateausully.fr/preparer-sa-visite/horaires-douverture-du-chateau
  - title: "Château de Sully-sur-Loire: accès et stationnement"
    url: https://www.chateausully.fr/preparer-sa-visite/acces
affiliate:
  enabled: true
  type: travel
  destination: Sully-sur-Loire
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/index.md
  targetSha: b2c181f908cd9f9ec5d1c15641ca508186452c65
  targetUrl: /articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/
  decision: Choisir une visite du château adaptée à l'âge des enfants pendant les vacances de Noël 2026, connaître les activités incluses dans le billet et éviter un déplacement pendant une fermeture.
  affiliationPotential: Conserver si utile l'option d'hébergement Booking.com déjà présente pour un séjour; aucune billetterie partenaire précise vérifiée pour le château, ne pas inventer d'offre.
  gsc:
    retrievedAt: 2026-12-12T07:29:17.554Z
    dataThrough: 2026-12-09
    signal: needs_query_check
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-04
    peakEnd: 2026-12-06
    recentStart: 2026-12-07
    recentEnd: 2026-12-09
    peakImpressions: 25
    recentImpressions: 6
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - château de Sully-sur-Loire en famille
      - visite château Sully enfants
      - sortie famille Loiret
---

## Mission retenue
Actualiser le guide familial du château de Sully-sur-Loire pour intégrer les animations de Noël 2026 sans transformer cette page pérenne en nouvel article saisonnier.

## Pourquoi cette mission
Le snapshot signale une baisse d'exposition, sans preuve de recul de classement. Lacune éditoriale indépendante: l'article ne signale pas deux activités officielles de décembre qui modifient concrètement le choix d'une visite en famille. Les premiers candidats à plus fort score, dont la ficelle picarde, les LAEP du Vaucluse et la Cité immersive des Fables, ont déjà fait l'objet de corrections très récentes sur master; les recettes et autres visites examinées n'offrent pas de manque aussi clair et utile à corriger.

## Décision du lecteur
Savoir si venir en décembre avec les enfants, quel jeu leur proposer selon leur âge et ce qui est compris dans le prix, en choisissant une date où le château est ouvert.

## Faits à traiter
- Du 5 au 31 décembre 2026: salles décorées sur le thème des jouets, accessibles avec le billet ordinaire, sans supplément; uniquement aux heures d'ouverture.
- Du 19 au 31 décembre 2026: livret-enquête « Noël à travers les âges » recommandé pour les 7-12 ans, remis gratuitement à la billetterie et inclus dans l'entrée. Ne pas le confondre avec l'escape game payant ni avec les livrets-jeux habituels.
- Signaler clairement le 25 décembre fermé et la fermeture du 1er au 31 janvier 2027; maintenir les horaires d'hiver, la dernière entrée, les tarifs 2026 et leur caractère daté.
- Préserver intégralement le choix visite libre/guidée, les 19 salles, les activités par âge, les 235 marches et le parcours bas, les conseils poussette/accessibilité, l'accès, le stationnement, les tarifs familles et les liens utiles. Insertion saisonnière courte, sans effacer les conseils pérennes; ne modifier updatedAt que si l'enrichissement est réellement significatif.

## Sources de départ
- Château de Sully-sur-Loire, Noël au Pays du Château: https://www.chateausully.fr/fiche-evenement/noel-au-pays-du-chateau-de-sully-sur-loire-0
- Château de Sully-sur-Loire, parcours « Noël à travers les âges »: https://www.chateausully.fr/fiche-evenement/parcours-enigmes-livret-jeux-enfant-noel-travers-les-ages
- Château de Sully-sur-Loire, horaires et fermetures: https://www.chateausully.fr/preparer-sa-visite/horaires-douverture-du-chateau
- Château de Sully-sur-Loire, tarifs/visites: https://www.chateausully.fr/preparer-sa-visite/visites-et-tarifs

## Affiliation
Le château vend sa propre entrée; aucune offre de billetterie affiliée vérifiée pour cette visite. Préserver le lien d'hébergement existant seulement dans la perspective naturelle d'un week-end et vérifier sa pertinence avant toute modification.

## Continuations internes
Rester dans l'URL existante: ne pas créer un second article pour ces mêmes animations temporaires; aucune autre continuation nécessaire.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/index.md

---
title: "Château de Sully-sur-Loire en famille: visites et activités pour les enfants"
subtitle: Jeux de piste, tarifs et conseils pour découvrir la forteresse du Loiret
summary: Découvrez les salles du château de Sully-sur-Loire avec les enfants, ses livrets-jeux et les informations pratiques pour organiser une visite en famille.
slug: chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants
status: published
publishedAt: 2026-11-19T11:58:16+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Sully-sur-Loire
  department: Loiret
  region: Centre-Val de Loire
topic:
  key: sorties|sully-sur-loire|chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants|2026
  keywords:
    - château de Sully-sur-Loire en famille
    - visite château Sully enfants
    - sortie famille Loiret
image:
  src: "/images/articles/2026/11/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants.webp"
  alt: "Vue extérieure du château de Sully-sur-Loire, avec ses tours et ses douves"
sources:
  - title: "Château de Sully-sur-Loire: visites et tarifs"
    url: https://www.chateausully.fr/preparer-sa-visite/visites-et-tarifs
  - title: "Château de Sully-sur-Loire: visites ludiques"
    url: https://www.chateausully.fr/preparer-sa-visite/visites-ludiques
  - title: "Château de Sully-sur-Loire: horaires d'ouverture"
    url: https://www.chateausully.fr/preparer-sa-visite/horaires-douverture-du-chateau
  - title: "Château de Sully-sur-Loire: accès et stationnement"
    url: https://www.chateausully.fr/preparer-sa-visite/acces
affiliate:
  enabled: true
  type: travel
  destination: Sully-sur-Loire
---
<!-- article-image-credit -->
*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Ch%C3%A2teau_de_Sully-sur-Loire_114.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Avec ses tours, ses douves et son grand donjon, le château de Sully-sur-Loire, dans le Loiret, ressemble à une forteresse sortie d'un livre d'aventures. À l'intérieur, les familles découvrent des salles historiques, une chambre royale et une charpente spectaculaire. Des livrets et des jeux d'observation aident les enfants à participer à la visite.

## Explorer le château à son rythme

<!-- article-image-body:01 -->

![Chambre du roi à l’intérieur du château de Sully-sur-Loire](/images/articles/2026/11/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants-body-01.webp)

*Photo: [Wouter Hagens](https://commons.wikimedia.org/wiki/File:Chateau_de_Sully_sur_Loire_F.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parcours traverse **19 salles**, du donjon aux pièces du petit château. On y croise l'histoire de Jeanne d'Arc, des rois de France et des anciens habitants.

La **visite libre dure environ 1 h 15**. Un plan, un film d'introduction de 12 minutes et des panneaux explicatifs permettent de découvrir les lieux à son rythme. C'est une formule pratique avec de jeunes enfants.

La **visite guidée dure 1 h 30**. Elle s'adresse plutôt aux enfants qui aiment écouter des histoires et suivre un groupe. Les guides adaptent leur discours aux familles; les places sont limitées à 20 personnes, et la réservation est conseillée.

Les durées et modalités sont précisées dans les [informations officielles sur les visites](https://www.chateausully.fr/preparer-sa-visite/visites-et-tarifs).

## Des jeux pour chaque âge

<!-- article-image-body:02 -->

![Salle d’honneur et tapisserie de la Danse des satyres au château de Sully-sur-Loire](/images/articles/2026/11/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants-body-02.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Sully-sur-Loire_-_ch%C3%A2teau,_int%C3%A9rieur_13.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Plusieurs activités accompagnent la découverte:

- **De 2 à 5 ans:** le sac sensoriel « Chatôcartes », prêté à l'accueil, propose de petits défis.
- **De 4 à 6 ans:** des livrets de coloriage sont disponibles.
- **De 7 à 12 ans:** des livrets-jeux en français invitent à résoudre des énigmes.
- **En famille:** le parcours GéoMotifs sur l'application Baludik fait rechercher 15 détails décoratifs. Un smartphone peut être prêté contre une pièce d'identité.

Un parcours en bande dessinée présente aussi des anecdotes historiques. Pendant certaines vacances scolaires, des ateliers créatifs sont proposés sur réservation, selon la programmation.

Le château organise également un [escape game](https://www.chateausully.fr/preparer-sa-visite/visites-ludiques), distinct de la visite classique: il coûte 25 € par personne, accueille de 4 à 8 joueurs et nécessite une réservation. Les 10-16 ans doivent être accompagnés d'un adulte.

## Escaliers, poussettes et accessibilité

**Le circuit complet compte 235 marches**, montées et descentes comprises. Pour éviter une grande partie des escaliers, demandez à l'accueil le « parcours bas »: il permet de voir les autres salles sans monter jusqu'à la charpente et économise environ 120 marches. Des assises sont présentes dans les pièces.

Les poussettes doivent être laissées dans l'espace prévu après la billetterie. Un porte-bébé peut être prêté sur demande. Pour toute difficulté de mobilité, contactez le château avant la visite afin de vérifier le parcours possible. Les mineurs doivent être accompagnés d'un adulte.

## Horaires et tarifs en 2026

En **novembre et décembre**, le château ouvre du mardi au vendredi de 13 h 30 à 17 h 30, et le week-end de 10 h à 12 h puis de 13 h 30 à 17 h 30. Il ferme généralement le lundi, sauf les lundis fériés. La visite guidée est programmée à 15 h; la billetterie ferme 30 minutes avant le site.

Le château est fermé le **25 décembre 2026** et **tout janvier 2027**. Vérifiez les [horaires officiels](https://www.chateausully.fr/preparer-sa-visite/horaires-douverture-du-chateau) avant de partir.

Pour 2026, la visite libre coûte **10 € par adulte** et **6 € au tarif réduit**. La visite guidée coûte respectivement **12 € et 8 €**. L'entrée est gratuite pour les moins de 6 ans. Le tarif réduit concerne notamment les 6-17 ans, les étudiants jusqu'à 25 ans, les demandeurs d'emploi et les bénéficiaires de certains minima sociaux, sur justificatif.

Le **forfait famille**, pour deux adultes et deux enfants payants, coûte **28 € en visite libre** au lieu de 32 € séparément, ou **34 € en visite guidée** au lieu de 40 €. Avec des enfants de moins de 6 ans, les billets adultes seuls peuvent être plus avantageux.

Les tarifs futurs ne sont pas encore confirmés. Pour réserver une visite ou un atelier, consultez la [billetterie du château](https://www.chateausully.fr/preparer-sa-visite/billetterie-en-ligne) ou contactez l'accueil au **02 38 36 36 86**.

## Accès et balade au bord de la Loire

Le château se situe **chemin de la Salle verte, 45600 Sully-sur-Loire**, à environ 45 minutes en voiture d'Orléans. Le parking P1, près du parc, est gratuit. Un autre stationnement gratuit existe à Saint-Père-sur-Loire, avec accès à pied par la passerelle.

La Loire à Vélo passe à proximité et des arceaux sont disponibles. Des liaisons en car existent depuis Orléans et Gien; vérifiez les horaires auprès du réseau de transport ou de l'office de tourisme. Retrouvez les indications sur la page [accès au château](https://www.chateausully.fr/preparer-sa-visite/acces).

Après la visite, une promenade autour du château et sur les bords de Loire peut prolonger la sortie, si la météo le permet.

## Rester une nuit à Sully-sur-Loire

Pour profiter du château puis explorer les bords de Loire le lendemain, vous pouvez consulter les [hébergements à Sully-sur-Loire sur Booking.com](https://www.booking.com/accommodation/city/fr/sully-sur-loire.fr.html). Hôtels et appartements permettent d'envisager une étape en famille; vérifiez la capacité d'accueil et les disponibilités pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/parc-floral-d-orleans-gratuit-en-hiver-horaires-et-sortie-avec-les-enfants/ | Parc floral d’Orléans gratuit en hiver: horaires et sortie avec les enfants | bons-plans | Orléans, Loiret, Centre-Val de Loire
- /articles/maison/maison-de-vacances-dans-le-loiret-en-famille-les-criteres-a-verifier-avant-de-reserver/ | Maison de vacances dans le Loiret en famille: les critères à vérifier avant de réserver | maison | Orléans, Loiret, Centre-Val de Loire
- /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | Aquarium de Touraine en famille: que voir avec les enfants ? | activites | Lussault-sur-Loire, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/chasse-motifs-loire-orleans-famille-2026/ | Chasse aux motifs de Loire à Orléans: une balade gratuite pour les 6 à 12 ans | sorties | Orléans, Loiret, Centre-Val de Loire
- /articles/parentalite/chateau-de-chamerolles-en-famille-visite-libre-ou-guidee-en-2026/ | Château de Chamerolles en famille: visite libre ou guidée en 2026 ? | parentalite | Chilleurs-aux-Bois, Loiret, Centre-Val de Loire
- /articles/voyages/refuge-de-l-arche-en-famille-decouvrir-les-animaux-recueillis-et-preparer-sa-visite/ | Refuge de l’Arche en famille: découvrir les animaux recueillis et préparer sa visite | voyages | Château-Gontier-sur-Mayenne, Mayenne, Pays de la Loire
- /articles/sorties/chateau-de-boutheon-avec-des-enfants-chateau-parc-ou-billet-couple/ | Château de Bouthéon avec des enfants: château, parc ou billet couplé? | sorties | Andrézieux-Bouthéon, Loire, Auvergne-Rhône-Alpes
- /articles/activites/mobe-d-orleans-en-famille-fossiles-jeux-et-biodiversite/ | MOBE d’Orléans en famille: fossiles, jeux et biodiversité | activites | Orléans, Loiret, Centre-Val de Loire
- /articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/ | Château de Sully-sur-Loire en famille: visites et activités pour les enfants | sorties | Sully-sur-Loire, Loiret, Centre-Val de Loire
- /articles/maison/dechets-alimentaires-a-orleans-metropole-s-organiser-avec-ou-sans-jardin/ | Déchets alimentaires à Orléans Métropole: s’organiser avec ou sans jardin | maison | Loiret, Centre-Val de Loire
- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/cuisine/cueillir-pommes-et-poires-a-mezieres-lez-clery-ce-qu-il-faut-verifier-avant-de-partir/ | Cueillir pommes et poires à Mézières-lez-Cléry: ce qu'il faut vérifier avant de partir | cuisine | Mézières-lez-Cléry, Loiret, Centre-Val de Loire
- /articles/maison/composteur-gratuit-a-orleans-metropole-comment-en-profiter-en-2026/ | Composteur gratuit à Orléans Métropole: comment en profiter en 2026 | maison | Orléans, Loiret, Centre-Val de Loire
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/sorties/sea-life-val-d-europe-en-famille-que-voir-et-comment-preparer-la-visite/ | SEA LIFE Val d’Europe en famille: que voir et comment préparer la visite | sorties | Serris, Seine-et-Marne, Île-de-France
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/sorties/pressoria-en-famille-a-ay-champagne-de-la-vigne-aux-bulles/ | Pressoria en famille à Aÿ-Champagne: de la vigne aux bulles | sorties | Aÿ-Champagne, Marne, Grand Est

### Historique Radar lié

- refresh | /articles/activites/aquarium-de-touraine-en-famille-que-voir-avec-les-enfants/ | 2026-11-23T10:30:48.998Z
- opportunity | /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | 2026-10-25T07:29:47.050Z
- refresh | /articles/bons-plans/parc-floral-d-orleans-gratuit-en-hiver-horaires-et-sortie-avec-les-enfants/ | 2026-11-08T07:28:43.032Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
