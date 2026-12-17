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
title: "Noël 2026 au château de Goulaine: dates, billets et conseils en famille"
subtitle: Un spectacle immersif d'environ une heure près de Nantes, avec un retour en car à anticiper
summary: "Noël au château de Goulaine jusqu'au 20 décembre 2026: billets dès 15,99 €, spectacle immersif, poussettes et dernier car 331 pendant les vacances."
category: evenements
location:
  city: Haute-Goulaine
  department: Loire-Atlantique
  region: Pays de la Loire
image:
  src: /images/articles/2026/11/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille.webp
  alt: Vue du château de Goulaine en Loire-Atlantique, hors spectacle de Noël 2026
sources:
  - title: Polaris Spectacles - La Merveilleuse Histoire du Père Noël
    url: https://www.goulaine-spectacles.com/spectacle-1
  - title: Polaris Spectacles - Informations pratiques
    url: https://www.goulaine-spectacles.com/pratique
  - title: Placeminute - Billetterie 2026
    url: https://www.placeminute.com/event/experience-immersive/polaris-presente-la-merveilleuse-histoire-du-pere-noel-2026-chateau-de-goulaine,47483.html
  - title: Aléop - Rechercher un horaire
    url: https://aleop.paysdelaloire.fr/je-recherche-un-horaire-aleop
  - title: Aléop - Fiche horaire 331 du 31 août 2026 au 2 juillet 2027
    url: https://api.aleop.paysdelaloire.fr/uploads/Horaires_Aleop_331_du_31_8_2026_au_2_7_2027_1ff7f07103.pdf
  - title: Hôtel de la Louée - Présentation
    url: https://www.hoteldelalouee.fr/
  - title: Hôtel de la Louée - Adresse
    url: https://www.hoteldelalouee.fr/page-contact/
eventEndsAt: 2026-12-20
topic:
  key: evenements|haute-goulaine|noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille|2026
  keywords:
    - Merveilleuse Histoire du Père Noël Goulaine 2026
    - spectacle Noël château de Goulaine enfants
    - billets horaires Noël Haute-Goulaine
slug: noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille
status: published
publishedAt: 2026-11-03T15:35:55.581Z
updatedAt: 2026-11-13T13:31:10.937Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Haute-Goulaine
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/index.md
  targetSha: 75fc39f31b37e9b754b6d70762f6664a07dab872
  targetUrl: /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/
  decision: Choisir une séance réellement disponible du 18 au 20 décembre, calculer le coût familial et confirmer un retour possible avant de réserver.
  affiliationPotential: "Aucune billetterie partenaire précise vérifiable pour le spectacle : garder la réservation Placeminute. Conserver l'Hôtel de la Louée sur Booking.com pour les familles qui séjournent, après contrôle de la catégorie et des couchages."
  gsc:
    retrievedAt: 2026-12-17T04:52:00.000Z
    dataThrough: 2026-12-15
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-23
    peakEnd: 2026-11-29
    recentStart: 2026-12-09
    recentEnd: 2026-12-15
    peakImpressions: 451
    recentImpressions: 254
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Merveilleuse Histoire du Père Noël Goulaine 2026
      - spectacle Noël château de Goulaine enfants
      - billets horaires Noël Haute-Goulaine
---

<!-- article-image-credit -->
*Photo: [Selbymay](https://commons.wikimedia.org/wiki/File:Haute-Goulaine_-_Chateau_08.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au château de Goulaine, près de Nantes, **La Merveilleuse Histoire du Père Noël** invite les familles à traverser des décors féériques avec des comédiens plutôt qu'à assister à un spectacle assis. Le parcours dure **environ une heure, à l'intérieur du château**. Avant de réserver, retenez deux contraintes importantes: **les poussettes doivent rester à l'accueil** et l'organisateur annonce un parcours **non accessible aux personnes à mobilité réduite**. Si vous venez de Nantes en car, vérifiez également le retour: **les horaires du dernier week-end imposent de choisir une séance en journée le samedi si vous comptez rentrer par la ligne 331**.

## Dates, séances et billets de Noël 2026

L'édition 2026 se déroule **du 13 novembre au 20 décembre**, selon la [billetterie Placeminute](https://www.placeminute.com/event/experience-immersive/polaris-presente-la-merveilleuse-histoire-du-pere-noel-2026-chateau-de-goulaine,47483.html). Pour le dernier week-end, du 18 au 20 décembre, seuls les créneaux encore proposés à la réservation font foi.

Les billets sont annoncés **à partir de 15,99 €**. À ce prix unitaire, quatre billets représenteraient 63,96 €, mais le montant réel dépend de la séance, des catégories et des frais éventuels. Aucun tarif enfant ni accès gratuit pour les tout-petits n'est confirmé.

Les plages d'ouverture habituelles annoncées sont le vendredi de 18 h 30 à 23 h, le samedi de 9 h à 23 h et le dimanche de 9 h à 21 h. Ce ne sont pas les heures de départ des séances: vérifiez le créneau exact et les places restantes avant de payer.

## À quoi s'attendre avec les enfants ?

<!-- article-image-body:01 -->

![Détail d'un plafond Renaissance à l'intérieur du château de Goulaine, hors spectacle de Noël](/images/articles/2026/11/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille-body-01.webp)

*Photo: [Caugris](https://commons.wikimedia.org/wiki/File:Plafond_au_ch%C3%A2teau_de_Goulaine.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le spectacle fait découvrir une dizaine de mises en scène autour de l'histoire du Père Noël, notamment des ateliers, des jouets, des lutins et des personnages costumés. C'est une formule à privilégier si vos enfants aiment avancer au fil d'une histoire vivante. Pour ceux qui supportent difficilement un parcours d'une heure, prenez en compte la durée avant d'acheter.

**Avec un bébé**, un porte-bébé peut être utile: Polaris précise que les poussettes ne sont pas admises dans le spectacle et doivent être déposées à l'accueil. Les **toilettes sont annoncées à l'issue du parcours**; anticipez les besoins des enfants avant d'entrer. Aucun espace de change n'est confirmé dans les informations publiées.

**Accessibilité:** l'organisateur indique expressément que le spectacle n'est pas accessible aux personnes à mobilité réduite. Si un membre de la famille rencontre des difficultés de déplacement, contactez Polaris avant de réserver. Aucun âge minimum n'est confirmé dans les informations officielles consultées.

## Venir de Nantes: attention au dernier car 331

Le château se trouve **allée du Château, 44115 Haute-Goulaine**, à environ quinze minutes de Nantes selon l'organisateur. Un parking est annoncé. Polaris mentionne le **car Aléop 331, arrêt « Allée du Château »**, mais la desserte ne convient pas à toutes les séances.

La [fiche officielle Aléop 331 pour 2026-2027](https://api.aleop.paysdelaloire.fr/uploads/Horaires_Aleop_331_du_31_8_2026_au_2_7_2027_1ff7f07103.pdf) distingue les périodes scolaires et les vacances, qui commencent le 19 décembre:

- Vendredi 18 décembre: dernier car vers Nantes à **17 h 20**, avant le début des spectacles.
- Samedi 19 décembre: dernier car à **17 h 20**, arrivée à Pirmil à 17 h 50. Le départ de 18 h 50 ne circule pas pendant les vacances scolaires. Choisissez une séance suffisamment tôt pour terminer le parcours et rejoindre l'arrêt avant 17 h 20.
- Dimanche 20 décembre: aucun service de la ligne 331 annoncé.

Ces horaires peuvent varier selon la date, les vacances et les perturbations. Avant de réserver, contrôlez **l'aller et le retour** sur le [calculateur officiel Aléop](https://aleop.paysdelaloire.fr/je-recherche-un-horaire-aleop). Si aucun retour compatible n'est proposé, choisissez une autre séance ou prévoyez un autre transport.

Une **buvette et de la restauration** sont annoncées sur place. La présence d'un repas complet, d'une offre pour bébé ou de services particuliers n'est toutefois pas confirmée: tenez-en compte pour une sortie à l'heure du dîner.

Si vous passez la journée dans la région, notre [guide de Noël à Nantes 2026](https://www.fam-space.fr/articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/) présente les animations de la ville.

## Dormir près du château

Pour une famille qui vient de plus loin, l'[Hôtel de la Louée à Haute-Goulaine sur Booking.com](https://www.booking.com/hotel/fr/ha-tel-de-la-loua-c-e.fr.html) se trouve au 11 rue Jean Mermoz. La fiche propose des chambres doubles et triples, ces dernières avec un lit double et un lit simple. Un parking privé gratuit est annoncé. Pour quatre personnes, vérifiez une configuration adaptée ou deux chambres; demandez les conditions du lit bébé ou du lit supplémentaire et convenez de votre arrivée avant la sortie, notamment le week-end. Vérifiez le prix, les disponibilités et les conditions d'annulation pour vos dates.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/index.md

---
title: "Noël 2026 au château de Goulaine: dates, billets et conseils en famille"
subtitle: Un spectacle immersif d'environ une heure près de Nantes, avec un retour en car à anticiper
summary: "Noël 2026 au château de Goulaine: réservation, durée, poussettes, accessibilité et horaires du car Aléop 331 pour préparer le retour vers Nantes."
category: evenements
location:
  city: Haute-Goulaine
  department: Loire-Atlantique
  region: Pays de la Loire
image:
  src: /images/articles/2026/11/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille.webp
  alt: Vue du château de Goulaine en Loire-Atlantique, hors spectacle de Noël 2026
sources:
  - title: Polaris Spectacles - La Merveilleuse Histoire du Père Noël
    url: https://www.goulaine-spectacles.com/spectacle-1
  - title: Polaris Spectacles - Informations pratiques
    url: https://www.goulaine-spectacles.com/pratique
  - title: Polaris Spectacles - Programmation 2026
    url: https://www.goulaine-spectacles.com/
  - title: Placeminute - Billetterie 2026
    url: https://polaris-horslesmurs.placeminute.com/event/immersive-experience/polaris-presente-la-merveilleuse-histoire-du-pere-noel-2026-chateau-de-goulaine,47483.html
  - title: Aléop - Rechercher un horaire
    url: https://aleop.paysdelaloire.fr/je-recherche-un-horaire-aleop
  - title: Horaires publiés ligne 331 à Allée du Château
    url: https://hbus.fr/stop/allee-du-chateau-3-2d9b16dd-6fac-4362-b10c-e4bc195a12b5
eventEndsAt: 2026-12-20
topic:
  key: evenements|haute-goulaine|noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille|2026
  keywords:
    - Merveilleuse Histoire du Père Noël Goulaine 2026
    - spectacle Noël château de Goulaine enfants
    - billets horaires Noël Haute-Goulaine
slug: noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille
status: published
publishedAt: 2026-11-03T15:35:55.581Z
updatedAt: 2026-11-13T13:31:10.937Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Haute-Goulaine
---

<!-- article-image-credit -->
*Photo: [Selbymay](https://commons.wikimedia.org/wiki/File:Haute-Goulaine_-_Chateau_08.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au château de Goulaine, près de Nantes, **La Merveilleuse Histoire du Père Noël** invite les familles à traverser des décors féériques avec des comédiens plutôt qu'à assister à un spectacle assis. Le parcours dure **environ une heure, à l'intérieur du château**. Avant de réserver, retenez deux contraintes importantes: **les poussettes doivent rester à l'accueil** et l'organisateur annonce un parcours **non accessible aux personnes à mobilité réduite**. Si vous venez de Nantes en car, vérifiez également le retour: **les horaires publiés de la ligne 331 ne permettent pas de rentrer après une séance du vendredi soir et ne prévoient aucun passage le dimanche**.

## Dates, séances et billets de Noël 2026

La programmation de Polaris présente des dates différentes selon ses pages: **du 13 novembre au 20 décembre 2026** sur une version de sa programmation, et **du 14 novembre au 21 décembre** sur d'autres pages. Pour choisir une sortie, fiez-vous aux **séances effectivement proposées dans la billetterie 2026**, indiquée dans les sources de l'article.

Les plages d'ouverture annoncées sont le vendredi de 18 h 30 à 23 h, le samedi de 9 h à 23 h et le dimanche de 9 h à 21 h. **Ce ne sont pas les heures de départ de chaque séance.** Vérifiez le prix et les conditions selon l'âge avant de payer: aucun tarif enfant ni accès gratuit pour les tout-petits n'a pu être confirmé de manière fiable.

## À quoi s'attendre avec les enfants ?

<!-- article-image-body:01 -->

![Détail d'un plafond Renaissance à l'intérieur du château de Goulaine, hors spectacle de Noël](/images/articles/2026/11/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille-body-01.webp)

*Photo: [Caugris](https://commons.wikimedia.org/wiki/File:Plafond_au_ch%C3%A2teau_de_Goulaine.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le spectacle fait découvrir une dizaine de mises en scène autour de l'histoire du Père Noël, notamment des ateliers, des jouets, des lutins et des personnages costumés. C'est une formule à privilégier si vos enfants aiment avancer au fil d'une histoire vivante. Pour ceux qui supportent difficilement un parcours d'une heure, prenez en compte la durée avant d'acheter.

**Avec un bébé**, un porte-bébé peut être utile: Polaris précise que les poussettes ne sont pas admises dans le spectacle et doivent être déposées à l'accueil. Les **toilettes sont annoncées à l'issue du parcours**; anticipez les besoins des enfants avant d'entrer. Aucun espace de change n'est confirmé dans les informations publiées.

**Accessibilité:** l'organisateur indique expressément que le spectacle n'est pas accessible aux personnes à mobilité réduite. Si un membre de la famille rencontre des difficultés de déplacement, contactez Polaris avant de réserver. Aucun âge minimum n'est confirmé dans les informations officielles consultées.

## Venir de Nantes: attention au dernier car 331

Le château se trouve **allée du Château, 44115 Haute-Goulaine**, à environ quinze minutes de Nantes selon l'organisateur. Un parking est annoncé. Polaris mentionne le **car Aléop 331, arrêt « Allée du Château »**, mais la desserte ne convient pas à toutes les séances.

Selon les [horaires théoriques publiés pour cet arrêt](https://hbus.fr/stop/allee-du-chateau-3-2d9b16dd-6fac-4362-b10c-e4bc195a12b5), les derniers passages **vers Nantes** sont à **17 h 20 du lundi au vendredi** et **18 h 50 le samedi**. **Aucun passage n'est indiqué le dimanche.** Cela exclut le retour en ligne 331 après une séance du vendredi soir et après les séances tardives du samedi. Même pour une séance du samedi en journée, comptez environ une heure de spectacle et le temps de rejoindre l'arrêt.

Ces horaires peuvent varier selon la date, les vacances et les perturbations. Avant de réserver, contrôlez **l'aller et le retour** sur le [calculateur officiel Aléop](https://aleop.paysdelaloire.fr/je-recherche-un-horaire-aleop). Si aucun retour compatible n'est proposé, choisissez une autre séance ou prévoyez un autre transport.

Une **buvette et de la restauration** sont annoncées sur place. La présence d'un repas complet, d'une offre pour bébé ou de services particuliers n'est toutefois pas confirmée: tenez-en compte pour une sortie à l'heure du dîner.

Si vous passez la journée dans la région, notre [guide de Noël à Nantes 2026](https://www.fam-space.fr/articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/) présente les animations de la ville.

## Dormir près du château

Pour une famille qui vient de plus loin, l'[Hôtel de la Louée à Haute-Goulaine sur Booking.com](https://www.booking.com/hotel/fr/ha-tel-de-la-loua-c-e.fr.html) constitue une piste de séjour à examiner. Vérifiez la capacité réelle de la chambre selon le nombre et l'âge des enfants, les disponibilités et le prix pour vos dates: une chambre triple ne convient pas automatiquement à quatre personnes.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/ | Noël à Trévarez 2026 en famille: dates, horaires et réservation | evenements | Saint-Goazec, Finistère, Bretagne
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/train-de-noel-de-la-haute-somme-2026-en-famille-dates-tarifs-et-reservation/ | Train de Noël de la Haute Somme 2026 en famille: dates, tarifs et réservation | evenements | La Neuville-les-Bray, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | Noël 2026 à Chantilly: Le Noël oublié, billets et séances en famille | evenements | Chantilly, Oise, Hauts-de-France
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/activites/marais-salants-de-guerande-en-famille-quelle-visite-choisir/ | Marais salants de Guérande en famille: quelle visite choisir? | activites | Guérande, Loire-Atlantique, Pays de la Loire
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/chateau-de-chateaubriant-en-famille-une-sortie-a-petit-budget/ | Château de Châteaubriant en famille, une sortie à petit budget | bons-plans | Châteaubriant, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine

### Historique Radar lié

- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- refresh | /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | 2026-12-14T01:34:07.421Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-10-26T21:31:06.119Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-12T18:32:15.897Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-chantilly-spectacle-equestre-seul-ou-visite-du-domaine/ | 2026-11-28T11:29:58.641Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
