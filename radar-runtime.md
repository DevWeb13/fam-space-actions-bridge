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

## Candidat validé de la phase précédente

---
title: "Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires"
subtitle: "Lanternes seules ou journée zoo: tarifs, nouveautés et choix du billet selon la météo"
summary: Découvrez les nouveautés de Luminescences 2026-2027 à Amnéville, comparez les billets datés ou non, le Pass' Tribu et le pass annuel, et préparez les horaires de votre sortie familiale.
category: evenements
location:
  city: Amnéville
  department: Moselle
  region: Grand Est
image:
  src: /images/articles/2026/10/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes.webp
  alt: Entrée du zoo d'Amnéville photographiée en octobre 2010, lieu du festival Luminescences, sans montrer les lanternes de l'édition 2026-2027.
sources:
  - title: Zoo d'Amnéville - Festival Luminescences et conditions de visite
    url: https://zoo-amneville.com/festival-luminescences/
  - title: Zoo d'Amnéville - Horaires et animations
    url: https://zoo-amneville.com/horaires/
  - title: Zoo d'Amnéville - Tarifs, pass annuel et Pass' Tribu
    url: https://zoo-amneville.com/tarifs/
  - title: Zoo d'Amnéville - Accès et transports
    url: https://zoo-amneville.com/acces/
  - title: Zoo d'Amnéville - Accessibilité et tarifs adaptés
    url: https://zoo-amneville.com/accessibilite-et-inclusion/
  - title: Moselle Tourisme - Luminescences 2026-2027
    url: https://www.mosl.fr/fr/decouvrir-la-moselle/betes-et-sorcieres/f1368003428_festival-luminescences-le-monde-est-une-fete-amneville-les-thermes
  - title: Zoo d'Amnéville - Communiqué Luminescences 2026
    url: https://zoo-amneville.com/wp-content/uploads/CP-luminescences_2026.pdf
  - title: Klook - Conditions du billet journée zoo et Luminescences
    url: https://www.klook.com/fr/activity/106081-amneville-zoo-fast-track-ticket/
eventEndsAt: 2027-03-27
topic:
  key: evenements|amneville|luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes|2026
  keywords:
    - Luminescences Amnéville 2026 2027
    - festival lanternes zoo Amnéville enfants
    - Luminescences Amnéville tarifs
    - zoo Amnéville lanternes poussette
slug: luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes
status: published
publishedAt: 2026-10-22T09:37:18.454Z
updatedAt: 2026-11-13T10:29:36.940Z
readingTime: 5
affiliate:
  enabled: true
  type: travel
  destination: Amnéville
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/index.md
  targetSha: c1e2283387c4ced26b1df48837146ca8a372c361
  targetUrl: /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/
  decision: "Choisir une sortie Luminescences adaptée aux enfants : soirée de lanternes ou journée zoo suivie du parcours, billet flexible ou daté selon la météo et la formule, sans payer deux fois l'accès."
  affiliationPotential: Conserver le billet journée zoo + Luminescences Klook déjà lié (forfait affiché à 31 € lors du contrôle, valable à la date choisie, annulation gratuite avec 24 h de préavis selon l'offre). Comparer au billet direct et au Pass' Tribu, sans présenter Klook comme une offre pour les lanternes seules. Conserver l'hébergement B&B HOTEL via Booking.com pour les familles qui restent à Amnéville, sans promettre prix ni disponibilité.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-06
    peakEnd: 2026-11-12
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 205
    recentImpressions: 91
    commonQueries: 0
    positionDelta: null
    impressionRatio: 1
    focusQueries:
      - tarifs exacts
      - quel est le tarif
---

<!-- article-image-credit -->
*Photo: [Own work](https://commons.wikimedia.org/wiki/File:Amn%C3%A9ville_-_Zoo.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **17 octobre 2026 au 27 mars 2027**, **Luminescences** transforme une partie du **zoo d'Amnéville**, en Moselle, en parcours de lanternes. La cinquième édition, **« Le monde est une fête »**, réunit **12 univers** et plus de **12 000 installations lumineuses** sur **1,5 km en extérieur**. Comptez environ **1 h 30** pour la promenade.

En famille, le choix ne se limite pas à la soirée seule ou à une journée au zoo: **le pass annuel inclut également Luminescences**. Avant d'acheter un billet supplémentaire, vérifiez les accès dont vous disposez déjà et les horaires du jour choisi.

## Que découvrir avec les enfants cette saison?

L'édition 2026-2027 met les fêtes du monde à l'honneur. Le programme annoncé par le zoo comprend notamment le village du Père Noël, le Nouvel An chinois et des références aux légendes mosellanes, dont le Graoully. Une installation lumineuse interactive est également annoncée. Ces décors donnent un fil conducteur à la promenade avec les enfants, sans devoir prévoir une journée entière au parc.

## Quel billet choisir pour Luminescences ?

<!-- article-image-body:01 -->

![Tigre blanc photographié au zoo d'Amnéville en 2010, illustration de la visite animalière possible avant les lanternes.](/images/articles/2026/10/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes-body-01.webp)

<!-- /article-image-body:01 -->

**Pour les lanternes uniquement**, le tarif annoncé est de **22 € par adulte** et **20 € par enfant de 3 à 11 ans**. Les **moins de 3 ans entrent gratuitement**. Deux adultes avec deux enfants de 3 à 11 ans paient donc **84 €**, hors restauration et transport.

**Pour visiter aussi les animaux**, le billet **zoo + Luminescences** est annoncé **à partir de 29,50 €**. C'est un prix d'appel, pas un tarif familial fixe. Le tarif adulte s'applique **dès 12 ans**. Le zoo précise que Luminescences est inclus dans le billet d'entrée au zoo: après la journée animalière, rejoignez le parcours **près de la boutique**, sans quitter le parc, car **toute sortie est définitive**.

**Pour deux adultes et deux enfants**, le **Pass' Tribu à 116 €** comprend la journée au zoo et Luminescences. Il est **vendu uniquement en caisse**. Pour cette composition familiale, il coûte **32 € de plus que quatre billets lanternes seuls** aux tarifs annoncés. Vérifiez les catégories d'âge avant de choisir cette formule.

**Si vous possédez un pass annuel**, n'achetez pas automatiquement une entrée Luminescences: le zoo indique expressément que **le festival est compris dans le pass annuel**, valable un an pour les entrées au zoo. Vérifiez la validité de chaque pass ainsi que les modalités d'accès à votre date; l'inclusion du festival ne dispense pas de respecter son calendrier d'ouverture.

Pour la formule journée, [Klook propose un billet Zoo d'Amnéville avec accès à Luminescences](https://www.klook.com/fr/activity/106081-amneville-zoo-fast-track-ticket/) et aux présentations animalières prévues dans l'offre. Sélectionnez la date et les âges exacts des enfants, puis comparez **le total du panier** au Pass' Tribu. Aucun billet partenaire distinct pour **Luminescences seul** n'a été confirmé.

**Billet daté ou non daté:** le zoo annonce des billets Luminescences non datés. Cette formule permet de choisir une soirée selon la météo, dans les limites de validité du billet et du calendrier du festival. Les billets directs ne sont toutefois ni remboursables ni échangeables. Le forfait journée Klook est valable à la date sélectionnée et prévoit une annulation gratuite au moins 24 heures avant la visite. Vérifiez les conditions de l'offre choisie avant de payer.

## Zoo et festival: deux horaires à contrôler

Le **zoo animalier** et **Luminescences** n'ouvrent pas nécessairement aux mêmes heures ni les mêmes jours. Une date où le parc est fermé ne doit pas être interprétée comme une soirée lanternes disponible, et inversement. Avant le déplacement, sélectionnez **le jour précis** sur le calendrier du zoo et contrôlez séparément **l'ouverture du zoo**, **l'accès à Luminescences** et **l'heure de fermeture des caisses**.

Le festival commence **à la tombée de la nuit**. Le zoo annonce une **dernière entrée à 20 h**. Consultez le [calendrier des horaires](https://zoo-amneville.com/horaires/) pour connaître l'ouverture et la fermeture du parcours à votre date. Pour observer les animaux, arrivez suffisamment tôt: certaines espèces sont rentrées dès 16 h. Les animations animalières suivent également un programme quotidien, sans garantie de présence à toutes les séances.

Avec de jeunes enfants, entrer dès le début du parcours permet de terminer plus tôt. Si vous prévoyez les deux visites, gardez du temps pour une pause avant les **1,5 km** de marche nocturne et restez dans l'enceinte du parc entre les deux.

## Poussettes, fauteuils et services sur le parcours

Le festival se déroule **entièrement en extérieur**, sur des **chemins forestiers compactés**, des **sols naturels** et avec des **dénivelés**. Le zoo autorise les **poussettes et les fauteuils roulants**, mais prévient que leur progression **peut être difficile**. Il indique qu'un **accompagnateur en bonne condition physique est requis** pour une visite dans de bonnes conditions; l'accessibilité ne signifie pas un terrain plat partout.

Prévoyez des chaussures adaptées et des vêtements chauds ou imperméables. Pour les visiteurs en situation de handicap, le tarif Luminescences adapté est annoncé à **18,50 € par adulte et 18 € par enfant**, sur présentation d'un justificatif et **uniquement en caisse**.

Des **toilettes** sont disponibles sur le parcours. Le **restaurant Jungle** reste ouvert pendant Luminescences avec une offre de restauration rapide. Les **chiens sont interdits**, sauf les chiens guides d'aveugle.

## Venir à Amnéville et prolonger la sortie

Le zoo se trouve au **1, rue du Tigre, 57360 Amnéville**. Depuis Metz, l'itinéraire automobile conseillé emprunte l'**A31, sortie 37 Mondelange**; le **parking public** reste accessible pendant le festival.

Sans voiture, les gares de **Hagondange (TER)** et de **Metz (TER et TGV)** permettent de s'approcher, puis de finir en **bus ou taxi**. Le zoo cite la **ligne 77 Rombas-Metz** dans ses [informations d'accès](https://zoo-amneville.com/acces/). Avant de réserver une sortie nocturne, vérifiez surtout si votre transport retour circule à l'heure de fin de visite.

Pour rester sur place, le [B&B HOTEL Amneville-les-Thermes](https://www.booking.com/hotel/fr/roi-soleil-amneville-les-thermes.fr.html), dans le secteur de loisirs d'Amnéville, propose des **chambres familiales** et un **parking gratuit**. Vérifiez la capacité de la chambre selon le nombre et l'âge des enfants, la disponibilité et les conditions d'arrivée tardive.

Pour une autre sortie de lanternes en Moselle, notre guide de [Noël à Metz 2026 et du Sentier des Lanternes](/articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/) présente une promenade différente, accessible en centre-ville.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/index.md

---
title: "Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires"
subtitle: "Du 17 octobre au 27 mars: choisir le bon accès et vérifier le calendrier avant de partir"
summary: "Soirée lanternes, journée zoo, Pass' Tribu ou pass annuel: comparez les accès à Luminescences à Amnéville, les tarifs familiaux et les horaires propres à chaque date."
category: evenements
location:
  city: Amnéville
  department: Moselle
  region: Grand Est
image:
  src: /images/articles/2026/10/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes.webp
  alt: Entrée du zoo d'Amnéville photographiée en octobre 2010, lieu du festival Luminescences, sans montrer les lanternes de l'édition 2026-2027.
sources:
  - title: Zoo d'Amnéville - Festival Luminescences et conditions de visite
    url: https://zoo-amneville.com/festival-luminescences/
  - title: Zoo d'Amnéville - Horaires et animations
    url: https://zoo-amneville.com/horaires/
  - title: Zoo d'Amnéville - Tarifs, pass annuel et Pass' Tribu
    url: https://zoo-amneville.com/tarifs/
  - title: Zoo d'Amnéville - Accès et transports
    url: https://zoo-amneville.com/acces/
  - title: Zoo d'Amnéville - Accessibilité et tarifs adaptés
    url: https://zoo-amneville.com/accessibilite-et-inclusion/
  - title: Moselle Tourisme - Luminescences 2026-2027
    url: https://www.mosl.fr/fr/decouvrir-la-moselle/betes-et-sorcieres/f1368003428_festival-luminescences-le-monde-est-une-fete-amneville-les-thermes
eventEndsAt: 2027-03-27
topic:
  key: evenements|amneville|luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes|2026
  keywords:
    - Luminescences Amnéville 2026 2027
    - festival lanternes zoo Amnéville enfants
    - Luminescences Amnéville tarifs
    - zoo Amnéville lanternes poussette
slug: luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes
status: published
publishedAt: 2026-10-22T09:37:18.454Z
updatedAt: 2026-11-13T10:29:36.940Z
readingTime: 5
affiliate:
  enabled: true
  type: travel
  destination: Amnéville
---

<!-- article-image-credit -->
*Photo: [Own work](https://commons.wikimedia.org/wiki/File:Amn%C3%A9ville_-_Zoo.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **17 octobre 2026 au 27 mars 2027**, **Luminescences** transforme une partie du **zoo d'Amnéville**, en Moselle, en parcours de lanternes. La cinquième édition, **« Le monde est une fête »**, réunit **12 univers** et plus de **12 000 installations lumineuses** sur **1,5 km en extérieur**. Comptez environ **1 h 30** pour la promenade.

En famille, le choix ne se limite pas à la soirée seule ou à une journée au zoo: **le pass annuel inclut également Luminescences**. Avant d'acheter un billet supplémentaire, vérifiez les accès dont vous disposez déjà et les horaires du jour choisi.

## Quel billet choisir pour Luminescences ?

<!-- article-image-body:01 -->

![Tigre blanc photographié au zoo d'Amnéville en 2010, illustration de la visite animalière possible avant les lanternes.](/images/articles/2026/10/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes-body-01.webp)

<!-- /article-image-body:01 -->

**Pour les lanternes uniquement**, le tarif annoncé est de **22 € par adulte** et **20 € par enfant de 3 à 11 ans**. Les **moins de 3 ans entrent gratuitement**. Deux adultes avec deux enfants de 3 à 11 ans paient donc **84 €**, hors restauration et transport.

**Pour visiter aussi les animaux**, le billet **zoo + Luminescences** est annoncé **à partir de 29,50 €**. C'est un prix d'appel, pas un tarif familial fixe. Le tarif adulte s'applique **dès 12 ans**. Le zoo précise que Luminescences est inclus dans le billet d'entrée au zoo: après la journée animalière, rejoignez le parcours **près de la boutique**, sans quitter le parc, car **toute sortie est définitive**.

**Pour deux adultes et deux enfants**, le **Pass' Tribu à 116 €** comprend la journée au zoo et Luminescences. Il est **vendu uniquement en caisse**. Pour cette composition familiale, il coûte **32 € de plus que quatre billets lanternes seuls** aux tarifs annoncés. Vérifiez les catégories d'âge avant de choisir cette formule.

**Si vous possédez un pass annuel**, n'achetez pas automatiquement une entrée Luminescences: le zoo indique expressément que **le festival est compris dans le pass annuel**, valable un an pour les entrées au zoo. Vérifiez la validité de chaque pass ainsi que les modalités d'accès à votre date; l'inclusion du festival ne dispense pas de respecter son calendrier d'ouverture.

Pour la formule journée, [Klook propose un billet Zoo d'Amnéville avec accès à Luminescences](https://www.klook.com/fr/activity/106081-amneville-zoo-fast-track-ticket/) et aux présentations animalières prévues dans l'offre. Sélectionnez la date et les âges exacts des enfants, puis comparez **le total du panier** au Pass' Tribu. Aucun billet partenaire distinct pour **Luminescences seul** n'a été confirmé.

**Conditions d'annulation:** le zoo indique que **ses billets directs ne sont ni remboursables ni échangeables**. Le forfait journée affiché par Klook mentionnait une **annulation gratuite avec au moins 24 heures de préavis**; vérifiez cette condition sur **l'offre précise sélectionnée** avant de payer.

## Zoo et festival: deux horaires à contrôler

Le **zoo animalier** et **Luminescences** n'ouvrent pas nécessairement aux mêmes heures ni les mêmes jours. Une date où le parc est fermé ne doit pas être interprétée comme une soirée lanternes disponible, et inversement. Avant le déplacement, sélectionnez **le jour précis** sur le calendrier du zoo et contrôlez séparément **l'ouverture du zoo**, **l'accès à Luminescences** et **l'heure de fermeture des caisses**.

Le festival commence **à la tombée de la nuit**. Par exemple, le **13 novembre 2026**, l'accès aux lanternes est affiché de **17 h à 21 h**, avec caisse ouverte de **17 h à 20 h**. Le zoo annonce généralement une **dernière entrée à 20 h**; l'horaire applicable reste celui affiché pour votre date. Les animations animalières suivent également un programme quotidien, sans garantie de présence à toutes les séances.

Avec de jeunes enfants, entrer dès le début du parcours permet de terminer plus tôt. Si vous prévoyez les deux visites, gardez du temps pour une pause avant les **1,5 km** de marche nocturne et restez dans l'enceinte du parc entre les deux.

## Poussettes, fauteuils et services sur le parcours

Le festival se déroule **entièrement en extérieur**, sur des **chemins forestiers compactés**, des **sols naturels** et avec des **dénivelés**. Le zoo autorise les **poussettes et les fauteuils roulants**, mais prévient que leur progression **peut être difficile**. Il indique qu'un **accompagnateur en bonne condition physique est requis** pour une visite dans de bonnes conditions; l'accessibilité ne signifie pas un terrain plat partout.

Prévoyez des chaussures adaptées et des vêtements chauds ou imperméables. Pour les visiteurs en situation de handicap, le tarif Luminescences adapté est annoncé à **18,50 € par adulte et 18 € par enfant**, sur présentation d'un justificatif et **uniquement en caisse**.

Des **toilettes** sont disponibles sur le parcours. Le **restaurant Jungle** reste ouvert pendant Luminescences avec une offre de restauration rapide. Les **chiens sont interdits**, sauf les chiens guides d'aveugle.

## Venir à Amnéville et prolonger la sortie

Le zoo se trouve au **1, rue du Tigre, 57360 Amnéville**. Depuis Metz, l'itinéraire automobile conseillé emprunte l'**A31, sortie 37 Mondelange**; le **parking public** reste accessible pendant le festival.

Sans voiture, les gares de **Hagondange (TER)** et de **Metz (TER et TGV)** permettent de s'approcher, puis de finir en **bus ou taxi**. Le zoo cite la **ligne 77 Rombas-Metz**. Avant de réserver une sortie nocturne, vérifiez surtout si votre transport retour circule à l'heure de fin de visite.

Pour rester sur place, le [B&B HOTEL Amneville-les-Thermes](https://www.booking.com/hotel/fr/roi-soleil-amneville-les-thermes.fr.html), dans le secteur de loisirs d'Amnéville, propose des **chambres familiales** et un **parking gratuit**. Vérifiez la capacité de la chambre selon le nombre et l'âge des enfants, la disponibilité et les conditions d'arrivée tardive.

Pour une autre sortie de lanternes en Moselle, notre guide de [Noël à Metz 2026 et du Sentier des Lanternes](/articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/) présente une promenade différente, accessible en centre-ville.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/evenements/nuits-indiennes-2026-2027-au-jardin-d-acclimatation-en-famille/ | Nuits Indiennes 2026-2027 au Jardin d’Acclimatation: billets et horaires en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/activites/zoo-de-martinique-en-famille-tarifs-poussette-et-visite-de-l-habitation-latouche/ | Zoo de Martinique en famille: tarifs, poussette et visite de l'Habitation Latouche | activites | Le Carbet, Martinique, Martinique
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/festival-du-cirque-du-val-d-oise-2026-en-famille-tarifs-horaires-et-conseils/ | Festival du Cirque du Val d'Oise 2026 en famille: tarifs, horaires et conseils | evenements | Domont, Val-d'Oise, Île-de-France
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/voyages/dormir-au-parc-sainte-croix-avec-des-enfants-lodge-repas-et-acces-au-parc/ | Dormir au Parc Sainte-Croix avec des enfants: lodge, repas et accès au parc | voyages | Rhodes, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/activites/animation-estivale-metz-2026-enfants/ | Animation estivale Metz 2026: inscription et activités gratuites | activites | Metz, Moselle, Grand Est
- /articles/sorties/musee-cour-or-metz-ateliers-famille-ete-2026/ | Musée de La Cour d’Or à Metz en famille: prochains ateliers en septembre 2026 | sorties | Metz, Moselle, Grand Est
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie

### Historique Radar lié

- opportunity | /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | 2026-10-23T12:33:36.649Z
- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- opportunity | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-10-22T09:37:18.560Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-13T10:29:37.013Z
- opportunity | /articles/evenements/nuits-indiennes-2026-2027-au-jardin-d-acclimatation-en-famille/ | 2026-10-09T14:37:47.734Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
