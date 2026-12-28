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
title: "Montluçon sans voiture : bus Maelis, transport à la demande et vélo CVélo en famille"
subtitle: Rejoindre la gare, choisir ses tickets, réserver un trajet ou louer un vélo électrique avec siège enfant.
summary: "Bus, tarifs, poussettes, réservations et vélo électrique : découvrez comment vous déplacer en famille à Montluçon et dans son agglomération, même sans voiture."
slug: montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille
status: published
publishedAt: 2026-11-30T14:58:43+01:00
updatedAt: 2026-12-27T12:05:00+01:00
category: vie-pratique
readingTime: 6
location:
  city: Montluçon
  department: Allier
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|montlucon|montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille|2026
  keywords:
    - bus Montluçon Maelis
    - transport à la demande Montluçon
    - Montluçon sans voiture
image:
  src: /images/articles/2026/11/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille.webp
  alt: Deux bus bleus du réseau Maelis devant leur dépôt à Montluçon en 2013
sources:
  - title: "Montluçon Communauté : les bus et transports à la demande"
    url: https://www.montlucon-communaute.com/vivre-au-quotidien/la-mobilite-durable/les-bus-et-transports-a-la-demande/
  - title: "Maelis : horaires, lignes et trafic"
    url: https://www.maelis.eu/
  - title: "Maelis : tarifs"
    url: https://www.maelis.eu/tarifs/
  - title: "Maelis : tickets occasionnels et post-paiement"
    url: https://www.maelis.eu/tarifs/occasionnel-tickets/
  - title: "Maelis : le système billettique"
    url: https://www.maelis.eu/outils-et-services/le-systeme-billettique/
  - title: "Maelis : plan et guide du réseau"
    url: https://www.maelis.eu/media/filer_public/b5/cf/b5cf02e2-1e19-48f1-a695-06afa5d6d4a5/plan_pliable_maelis_500x600_12-23.pdf
  - title: "Maelis : transport à la demande"
    url: https://www.maelis.eu/tad/transport-a-la-demande/
  - title: "Maelis : formulaire de réservation et horaires des zones"
    url: https://www.maelis.eu/tad/resatad/
  - title: "Maelis : questions fréquentes"
    url: https://www.maelis.eu/contact/faq/
  - title: "Maelis : guide d'utilisation CVélo"
    url: https://www.maelis.eu/media/filer_public/0d/3d/0d3dc566-f165-4b44-8b75-4520d03ee0cc/mon_guide_cvelo.pdf
affiliate:
  enabled: true
  type: travel
  destination: Montluçon
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/index.md
  targetSha: 3b87680c57a0ccca47f09c3bd02a05980681fc6e
  targetUrl: /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/
  decision: Choisir à Montluçon entre bus Maelis, transport à la demande et vélo électrique CVélo, avec le bon titre selon la fréquence des trajets et l'âge des enfants
  affiliationPotential: "Conserver l'hébergement Booking.com Hôtel de la Gare et la location de voiture KAYAK déjà présents, sans ajouter de partenaire vélo : le service CVélo officiel couvre ce besoin local"
  gsc:
    retrievedAt: 2026-12-28T01:22:48.327Z
    dataThrough: 2026-12-26
    signal: uncertain
    basis: "Visibilité récente : 86 impressions sur trois jours, puis 30 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-24
    recentEnd: 2026-12-26
    peakImpressions: 86
    recentImpressions: 30
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.371
    focusQueries:
      - bus maelis
      - maelis bus
      - bus
      - bus montluçon
      - maelis transport à la demande
---

<!-- article-image-credit -->
*Photo: [Mckfq](https://commons.wikimedia.org/wiki/File:Bus_maelis_depot.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Montluçon, dans l'Allier, le réseau Maelis permet de rejoindre la gare, les commerces et plusieurs équipements de loisirs sans prendre la voiture. Il couvre les 21 communes de [Montluçon Communauté](https://www.montlucon-communaute.com/vivre-au-quotidien/la-mobilite-durable/les-bus-et-transports-a-la-demande/), avec des bus réguliers, un service sur réservation pour les secteurs moins bien desservis et la location de vélos électriques CVélo.

## Quel bus prendre depuis la gare de Montluçon?

<!-- article-image-body:01 -->

![Quais et voie ferrée de la gare de Montluçon-Ville en 2020](/images/articles/2026/11/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille-body-01.webp)

*Photo: [François GOGLINS](https://commons.wikimedia.org/wiki/File:Montlu%C3%A7on-FR-03-la_gare-b2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La ligne A dessert la gare SNCF, l'hôpital et le secteur du lycée Paul Constans. Elle constitue un bon point de départ pour organiser une correspondance en ville. La ligne C dessert notamment Domérat, tandis que la D permet de rejoindre le centre aqualudique de la Loue. La ligne F relie notamment les secteurs de Prémilhat, Quinssaines, Désertines et Saint-Victor en passant par Montluçon.

Le dimanche, recherchez la ligne DIM, qui dessert également la gare. Ne comptez pas sur les mêmes correspondances qu'en semaine: le réseau dominical est plus limité et le transport à la demande ne fonctionne ni le dimanche ni les jours fériés.

Le [site Maelis](https://www.maelis.eu/) permet de rechercher un arrêt, de consulter les horaires à la date souhaitée et de vérifier les perturbations. Pour une sortie au centre aqualudique, vérifiez également le dernier départ dans le sens du retour.

## Quels tickets choisir pour une famille?

Les [tarifs Maelis](https://www.maelis.eu/tarifs/) consultés le 28 décembre 2026 proposent plusieurs solutions pour les voyageurs occasionnels:

- **Ticket unité: 1,20 €**, valable une heure après validation, correspondances et aller-retour compris. Il s'achète auprès du conducteur, à l'Espace Maelis ou sur l'application Oùra, dans sa fonction M-Ticket. Acheté à bord, il est déjà validé: en correspondance, présentez son QR code au lecteur. Pensez à faire l'appoint avant de l'acheter auprès du conducteur.
- **Dix voyages: 10 €**, soit 1 € le voyage, pour des déplacements répétés. Le support rechargeable coûte **0,20 € au premier achat** et se conserve pour les recharges suivantes, en tickets unité, journée ou carnet de 10 voyages.
- **Ticket journée: 3 €**, valable 24 heures après la première validation, intéressant à partir de trois voyages payants pour une même personne.
- **Post-paiement: 1 € le voyage** au lieu de 1,20 €, pour les familles qui voyagent souvent sans vouloir calculer chaque titre. Une carte de transport personnalisée est créée à l'Espace Maelis, vous la validez à chaque montée, puis les voyages du mois sont facturés au réel et prélevés en fin de mois.

Pour une famille qui multiplie les déplacements, comparez le carnet de dix voyages, les tickets journée et le post-paiement selon le nombre de voyageurs payants.

La [page officielle des billets occasionnels](https://www.maelis.eu/tarifs/occasionnel-tickets/) confirme que **les enfants de moins de 5 ans circulent gratuitement**, sauf sur les lignes scolaires dédiées.

Attention pour le centre aqualudique de la Loue: la grille des tarifs affiche toujours un pass aller-retour en bus plus entrée à **4,50 € tout public et 3 € en tarif réduit**, mais elle indique aussi que **la vente de ce pass est suspendue jusqu'à nouvel ordre**. Ne comptez donc pas dessus pour votre sortie: prévoyez vos tickets de bus ordinaires et vérifiez la reprise de la vente avant de partir.

Les titres ordinaires sont également acceptés dans le transport à la demande. Dans les bus, pensez à valider votre titre à chaque montée, y compris lors d'une correspondance.

## Louer un vélo électrique CVélo avec un enfant

Pour les trajets où le bus ne passe pas au bon moment, **CVélo**, le service de location de vélos à assistance électrique de Montluçon Communauté géré par Maelis, peut dépanner un parent. Le [guide officiel d'utilisation CVélo](https://www.maelis.eu/media/filer_public/0d/3d/0d3dc566-f165-4b44-8b75-4520d03ee0cc/mon_guide_cvelo.pdf) précise que les vélos sont fournis avec antivol, casque, gilet réfléchissant, pompe et panier avant. Un **siège enfant ou une remorque enfant peuvent être demandés, selon les stocks disponibles**: faites confirmer leur disponibilité avant de compter dessus, car le vélo est prévu pour une seule personne, l'enfant voyageant uniquement sur un siège adapté.

Comptez un vélo par adulte, et vérifiez au moment de la réservation la durée proposée, le tarif et la caution en vigueur, qui ne sont pas affichés dans le guide. L'Espace Maelis, 21 rue du Faubourg Saint-Pierre à Montluçon, accueille le public du lundi au vendredi de 8 h 30 à 12 h et de 13 h 30 à 18 h, et le samedi de 8 h 30 à 12 h.

## Rejoindre une commune moins desservie: comment fonctionne la réservation?

Le transport à la demande (TAD) complète les lignes régulières du lundi au samedi. Il ne fonctionne pas comme un taxi à domicile: les trajets sont organisés entre des arrêts identifiés et des points de correspondance autorisés.

Le réseau distingue quatre grandes zones de fonctionnement (horaires détaillés sur le [formulaire Maelis](https://www.maelis.eu/tad/resatad/)):

- **Zone 1:** service de 7 h 30 à 19 h.
- **Zone 2:** en période scolaire, de 9 h à midi puis de 14 h à 17 h en semaine; de 7 h à 19 h le samedi et pendant les vacances scolaires.
- **Zone 3:** deux créneaux d'arrivée à Montluçon, à 8 h 15 et 13 h 45, et deux créneaux de retour, à 12 h 20 et 18 h 15.
- **Zone Actif:** créneaux de début et de fin de journée, de 6 h à 7 h 30 et de 19 h à 21 h 30, pour les arrêts éligibles.

Un dispositif complémentaire concerne aussi les lignes E, F et G. Consultez la carte sur la [page du transport à la demande](https://www.maelis.eu/tad/transport-a-la-demande/) pour identifier votre zone, puis vérifiez les conditions précises de votre arrêt.

Attention: Maelis peut refuser la réservation si une ligne régulière Maelis ou régionale assure déjà le même déplacement dans les trente minutes précédant ou suivant l'heure demandée.

### Réserver son aller et son retour

Vous pouvez joindre la centrale au **04 70 29 03 29** ou utiliser le [formulaire de réservation Maelis](https://www.maelis.eu/tad/resatad/). Indiquez les arrêts, le nombre de voyageurs et l'heure à laquelle vous devez partir ou arriver.

Les délais annoncés sont les suivants:

- En journée, réservation téléphonique possible jusqu'à deux heures avant le trajet, selon les places et réservations existantes.
- Pour un départ à 8 h, demande avant 18 h la veille.
- Pour un trajet le lundi, réservation avant 18 h le samedi précédent.

Le formulaire en ligne affiche deux délais contradictoires: deux heures avant le trajet en haut de page, mais la veille avant 18 h dans les conditions à accepter. Pour éviter un refus, réservez en ligne la veille avant 18 h, ou appelez la centrale pour une demande plus tardive. Pour le lundi, privilégiez le téléphone avant 18 h le samedi.

Par exemple, une famille relevant de la zone 3 qui souhaite passer l'après-midi à Montluçon peut demander une arrivée à 13 h 45 et un retour à 18 h 15. Il faut faire confirmer les deux trajets avant de prévoir une activité ou un rendez-vous. Présentez-vous à l'arrêt au moins trois minutes avant l'heure convenue.

## Voyager avec une poussette

Dans sa [FAQ](https://www.maelis.eu/contact/faq/), Maelis recommande une poussette légère, pliable, équipée de freins et d'une ceinture, ou un dispositif de portage adapté. Si vous voyagez avec une poussette volumineuse, demandez au réseau les conditions d'accueil avant de partir, surtout pour un véhicule de transport à la demande.

Lors de la réservation, signalez la présence d'un bébé, le matériel emporté et vos éventuels besoins d'accessibilité. Pour une correspondance ferroviaire, prévoyez une marge entre l'arrivée du bus et le départ du train: le créneau du transport à la demande doit être compatible avec votre horaire réel, pas seulement avec l'heure de départ du train.

## Dormir près de la gare ou prévoir une excursion hors du réseau

Pour une arrivée tardive ou un départ matinal, [l'Hôtel de la Gare sur Booking.com](https://www.booking.com/hotel/fr/de-la-gare-montlucon.fr.html), 42 avenue Marx Dormoy, est une piste d'hébergement à proximité immédiate de la gare. Des chambres familiales pour deux adultes et deux ou trois enfants y sont proposées, mais certaines sont signalées comme ne pouvant pas accueillir de lit bébé: vérifiez directement sur la fiche la chambre adaptée à votre famille, le lit bébé, les horaires d'arrivée, le prix et les disponibilités pour vos dates avant de réserver.

Si une excursion hors du réseau Maelis nécessite exceptionnellement une voiture, [comparez les locations à Montluçon sur KAYAK](https://www.kayak.fr/location-voiture-Montlucon.46236.cars.ksp), notamment les agences proches de la gare. Vérifiez les horaires de retrait et de restitution ainsi que la disponibilité et le coût des sièges enfants. Inutile de louer pour tout le séjour si les bus suffisent le reste du temps.

Pour prolonger votre séjour dans le département, retrouvez nos [idées de sorties et de voyages en famille dans l'Allier](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/allier/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/index.md

---
title: "Montluçon sans voiture: bus Maelis et transport à la demande en famille"
subtitle: Rejoindre la gare, choisir ses tickets et organiser ses déplacements dans les communes voisines.
summary: "Bus, tarifs, poussettes et réservations: découvrez comment vous déplacer en famille à Montluçon et dans son agglomération, même sans voiture."
slug: montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille
status: published
publishedAt: 2026-11-30T14:58:43+01:00
updatedAt: 2026-12-27T12:05:00+01:00
category: vie-pratique
readingTime: 5
location:
  city: Montluçon
  department: Allier
  region: Auvergne-Rhône-Alpes
topic:
  key: vie-pratique|montlucon|montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille|2026
  keywords:
    - bus Montluçon Maelis
    - transport à la demande Montluçon
    - Montluçon sans voiture
image:
  src: "/images/articles/2026/11/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille.webp"
  alt: "Deux bus bleus du réseau Maelis devant leur dépôt à Montluçon en 2013"
sources:
  - title: "Montluçon Communauté: les bus et transports à la demande"
    url: https://www.montlucon-communaute.com/vivre-au-quotidien/la-mobilite-durable/les-bus-et-transports-a-la-demande/
  - title: "Maelis: horaires, lignes et trafic"
    url: https://www.maelis.eu/
  - title: "Maelis: tarifs"
    url: https://www.maelis.eu/tarifs/
  - title: "Maelis: plan et guide du réseau"
    url: https://www.maelis.eu/media/filer_public/b5/cf/b5cf02e2-1e19-48f1-a695-06afa5d6d4a5/plan_pliable_maelis_500x600_12-23.pdf
  - title: "Maelis: transport à la demande"
    url: https://www.maelis.eu/tad/transport-a-la-demande/
  - title: "Maelis: formulaire de réservation et horaires des zones"
    url: https://www.maelis.eu/tad/resatad/
  - title: "Maelis: questions fréquentes"
    url: https://www.maelis.eu/contact/faq/
affiliate:
  enabled: true
  type: travel
  destination: Montluçon
---
<!-- article-image-credit -->
*Photo: [Mckfq](https://commons.wikimedia.org/wiki/File:Bus_maelis_depot.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Montluçon, dans l'Allier, le réseau Maelis permet de rejoindre la gare, les commerces et plusieurs équipements de loisirs sans prendre la voiture. Il couvre les 21 communes de [Montluçon Communauté](https://www.montlucon-communaute.com/vivre-au-quotidien/la-mobilite-durable/les-bus-et-transports-a-la-demande/), avec des bus réguliers et un service sur réservation pour les secteurs moins bien desservis.

## Quel bus prendre depuis la gare de Montluçon?

<!-- article-image-body:01 -->

![Quais et voie ferrée de la gare de Montluçon-Ville en 2020](/images/articles/2026/11/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille-body-01.webp)

*Photo: [François GOGLINS](https://commons.wikimedia.org/wiki/File:Montlu%C3%A7on-FR-03-la_gare-b2.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La ligne A dessert la gare SNCF, l'hôpital et le secteur du lycée Paul Constans. Elle constitue un bon point de départ pour organiser une correspondance en ville. La ligne C dessert notamment Domérat, tandis que la D permet de rejoindre le centre aqualudique de la Loue. La ligne F relie notamment les secteurs de Prémilhat, Quinssaines, Désertines et Saint-Victor en passant par Montluçon.

Le dimanche, recherchez la ligne DIM, qui dessert également la gare. Ne comptez pas sur les mêmes correspondances qu'en semaine: le réseau dominical est plus limité et le transport à la demande ne fonctionne ni le dimanche ni les jours fériés.

Le [site Maelis](https://www.maelis.eu/) permet de rechercher un arrêt, de consulter les horaires à la date souhaitée et de vérifier les perturbations. Pour une sortie au centre aqualudique, vérifiez également le dernier départ dans le sens du retour.

## Quels tickets choisir pour une famille?

Les [tarifs Maelis](https://www.maelis.eu/tarifs/) consultés le 30 novembre 2026 proposent trois solutions intéressantes pour les voyageurs occasionnels:

- **Ticket simple: 1,20 €**, disponible notamment auprès du conducteur ou sur l'application Oùra.
- **Dix voyages: 10 €**, hors éventuel coût du support rechargeable, pour des déplacements répétés.
- **Ticket journée: 3 €**, valable 24 heures, intéressant à partir de trois voyages payants pour une même personne.

Pour une famille qui multiplie les déplacements, comparez aussi la carte de dix voyages et les tickets journée selon le nombre de voyageurs payants.

La [page officielle des billets occasionnels](https://www.maelis.eu/tarifs/occasionnel-tickets/) confirme que **les enfants de moins de 5 ans circulent gratuitement**, sauf sur les lignes scolaires dédiées. La [grille des tarifs](https://www.maelis.eu/tarifs/) propose aussi un pass aller-retour en bus plus centre aquatique La Loue à **4,50 € tout public**, utile pour le trajet vers la piscine.

Les titres ordinaires sont également acceptés dans le transport à la demande. Dans les bus, pensez à valider votre titre à chaque montée, y compris lors d'une correspondance.

## Rejoindre une commune moins desservie: comment fonctionne la réservation?

Le transport à la demande (TAD) complète les lignes régulières du lundi au samedi. Il ne fonctionne pas comme un taxi à domicile: les trajets sont organisés entre des arrêts identifiés et des points de correspondance autorisés.

Le réseau distingue quatre grandes zones de fonctionnement (horaires détaillés sur le [formulaire Maelis](https://www.maelis.eu/tad/resatad/)):

- **Zone 1:** service de 7 h 30 à 19 h.
- **Zone 2:** en période scolaire, de 9 h à midi puis de 14 h à 17 h en semaine; de 7 h à 19 h le samedi et pendant les vacances scolaires.
- **Zone 3:** deux créneaux d'arrivée à Montluçon, à 8 h 15 et 13 h 45, et deux créneaux de retour, à 12 h 20 et 18 h 15.
- **Zone Actif:** créneaux de début et de fin de journée, de 6 h à 7 h 30 et de 19 h à 21 h 30, pour les arrêts éligibles.

Un dispositif complémentaire concerne aussi les lignes E, F et G. Consultez la carte sur la [page du transport à la demande](https://www.maelis.eu/tad/transport-a-la-demande/) pour identifier votre zone, puis vérifiez les conditions précises de votre arrêt.

Attention: Maelis peut refuser la réservation si une ligne régulière Maelis ou régionale assure déjà le même déplacement dans les trente minutes précédant ou suivant l'heure demandée.

### Réserver son aller et son retour

Vous pouvez joindre la centrale au **04 70 29 03 29** ou utiliser le [formulaire de réservation Maelis](https://www.maelis.eu/tad/resatad/). Indiquez les arrêts, le nombre de voyageurs et l'heure à laquelle vous devez partir ou arriver.

Les délais annoncés sont les suivants:

- En journée, réservation téléphonique possible jusqu'à deux heures avant le trajet, selon les places et réservations existantes.
- Pour un départ à 8 h, demande avant 18 h la veille.
- Pour un trajet le lundi, réservation avant 18 h le samedi précédent.

Le formulaire en ligne affiche deux délais contradictoires: deux heures avant le trajet en haut de page, mais la veille avant 18 h dans les conditions à accepter. Pour éviter un refus, réservez en ligne la veille avant 18 h, ou appelez la centrale pour une demande plus tardive. Pour le lundi, privilégiez le téléphone avant 18 h le samedi.

Par exemple, une famille relevant de la zone 3 qui souhaite passer l'après-midi à Montluçon peut demander une arrivée à 13 h 45 et un retour à 18 h 15. Il faut faire confirmer les deux trajets avant de prévoir une activité ou un rendez-vous. Présentez-vous à l'arrêt au moins trois minutes avant l'heure convenue.

## Voyager avec une poussette

Dans sa [FAQ](https://www.maelis.eu/contact/faq/), Maelis recommande une poussette légère, pliable, équipée de freins et d'une ceinture, ou un dispositif de portage adapté. Si vous voyagez avec une poussette volumineuse, demandez au réseau les conditions d'accueil avant de partir, surtout pour un véhicule de transport à la demande.

Lors de la réservation, signalez la présence d'un bébé, le matériel emporté et vos éventuels besoins d'accessibilité. Pour une correspondance ferroviaire, prévoyez une marge entre l'arrivée du bus et le départ du train: le créneau du transport à la demande doit être compatible avec votre horaire réel, pas seulement avec l'heure de départ du train.

## Dormir près de la gare ou prévoir une excursion hors du réseau

Pour une arrivée tardive ou un départ matinal, [l'Hôtel de la Gare sur Booking.com](https://www.booking.com/hotel/fr/de-la-gare-montlucon.fr.html) est une piste d'hébergement à proximité de la gare. Vérifiez directement sur la fiche les chambres disponibles pour votre famille, les restrictions d'âge, les équipements pour bébé et les conditions d'arrivée avant de réserver.

Si une excursion hors du réseau Maelis nécessite exceptionnellement une voiture, [comparez les locations à Montluçon sur KAYAK](https://www.kayak.fr/location-voiture-Montlucon.46236.cars.ksp), notamment les agences proches de la gare. Vérifiez les horaires de retrait et de restitution ainsi que la disponibilité et le coût des sièges enfants. Inutile de louer pour tout le séjour si les bus suffisent le reste du temps.

Pour prolonger votre séjour dans le département, retrouvez nos [idées de sorties et de voyages en famille dans l'Allier](https://www.fam-space.fr/destinations/auvergne-rhone-alpes/allier/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/se-deplacer-en-famille-en-haute-saone-sans-voiture-au-quotidien/ | Se déplacer en famille en Haute-Saône sans voiture au quotidien | vie-pratique | Haute-Saône, Bourgogne-Franche-Comté
- /articles/vie-pratique/se-deplacer-en-mayenne-avec-des-enfants-sans-voiture-bus-tad-et-ter/ | Se déplacer en Mayenne avec des enfants sans voiture: bus, TAD et TER | vie-pratique | Mayenne, Pays de la Loire
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/vie-pratique/se-deplacer-sans-voiture-dans-la-meuse-en-famille-cars-fluo-tarifs-et-reservation/ | Se déplacer sans voiture dans la Meuse en famille: cars Fluo, tarifs et réservation | vie-pratique | Meuse, Grand Est
- /articles/voyages/moulins-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-deux-jours/ | Moulins sans voiture avec des enfants: où dormir et comment organiser deux jours | voyages | Moulins, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/se-deplacer-a-nancy-en-famille-gratuites-bus-et-parkings-relais/ | Se déplacer à Nancy en famille: gratuités, bus et parkings relais | vie-pratique | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/vie-pratique/se-deplacer-a-digne-les-bains-en-famille-bus-train-ou-voiture-de-location/ | Se déplacer à Digne-les-Bains en famille: bus, train ou voiture de location? | vie-pratique | Digne-les-Bains, Alpes-de-Haute-Provence, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/a-mayotte-passer-de-petite-terre-a-grande-terre-en-famille/ | À Mayotte, passer de Petite-Terre à Grande-Terre en famille | vie-pratique | Mayotte, Mayotte
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/activites/le-pal-2027-en-famille-une-ou-deux-journees-entre-animaux-et-attractions/ | Le PAL 2027 en famille: ouverture, billets et Pass Saison | activites | Saint-Pourçain-sur-Besbre, Allier, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-cusset-2026-en-famille-quel-jour-choisir/ | Marché de Noël de Cusset 2026 en famille: quel jour choisir? | evenements | Cusset, Allier, Auvergne-Rhône-Alpes
- /articles/sorties/cncs-a-moulins-avec-des-enfants-gratuit-avant-12-ans-que-choisir-sur-place/ | CNCS à Moulins avec des enfants: gratuit avant 12 ans, que choisir sur place? | sorties | Moulins, Allier, Auvergne-Rhône-Alpes
- /articles/voyages/vichy-en-famille-ou-dormir-selon-votre-programme/ | Où dormir à Vichy en famille: quartiers et hôtels selon votre programme | voyages | Vichy, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/navigo-2027-en-seine-et-marne-ticket-liberte-ou-forfait-que-choisir-en-famille/ | Navigo 2027 en Seine-et-Marne: ticket, Liberté+ ou forfait, que choisir en famille ? | vie-pratique | Seine-et-Marne, Île-de-France
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/activites/le-pal-2027-en-famille-une-ou-deux-journees-entre-animaux-et-attractions/ | 2026-12-05T10:35:17.443Z
- refresh | /articles/activites/le-pal-2027-en-famille-une-ou-deux-journees-entre-animaux-et-attractions/ | 2026-11-15T18:30:50.697Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
