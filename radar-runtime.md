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
title: "Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire"
subtitle: Âge conseillé, accessibilité, téléphones et réservation pour jouer dans Intra-Muros
summary: "De la porte Saint-Vincent au bastion de la Hollande: les repères pour choisir la formule, vérifier l'accessibilité et préparer ce jeu de piste à Saint-Malo avec des ados."
slug: saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire
status: published
publishedAt: 2026-12-04T08:31:07+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: Saint-Malo
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|saint-malo|saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire|2026
  keywords:
    - Saint-Malo avec des ados
    - Dans le sillage du Corsaire
    - jeu de piste en famille
image:
  src: /images/articles/2026/12/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire.webp
  alt: Porte Saint-Vincent dans les remparts de Saint-Malo, passage vers la ville intra-muros
sources:
  - title: "Escape the City: Dans le sillage du Corsaire à Saint-Malo"
    url: https://escapethecity.fr/escape-game-exterieur/saint-malo/dans-le-sillage-du-corsaire/
  - title: "Escape the City: questions fréquentes"
    url: https://escapethecity.fr/faq/
  - title: "Escape the City: FAQ des escape games extérieurs"
    url: https://escapethecity.fr/actualites/escape-the-city/faq-escape-game-exterieur/
  - title: "Hôtel France et Chateaubriand: les chambres"
    url: https://www.hotel-chateaubriand-st-malo.com/hotel/nos-chambres/
  - title: "Hôtel France et Chateaubriand: contact et accès"
    url: https://www.hotel-chateaubriand-st-malo.com/contact-acces/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Malo
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(12)/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/index.md
  targetSha: 1e4c7b80a326a7e02bcbe4de1ff1bbeceb9ab374
  targetUrl: /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/
  decision: Choisir la formule de jeu adaptée aux âges et au nombre de participants, savoir quand démarrer et prévoir un itinéraire praticable de la porte Saint-Vincent au bastion de la Hollande.
  affiliationPotential: Conserver le produit GetYourGuide exact Dans le sillage du Corsaire et la fiche Booking Hôtel France et Chateaubriand, vérifiés. Comparer les règles de réservation et le nombre de participants de la plateforme avec les formules de l'organisateur ; ne pas présenter les 30/60 € comme le tarif GetYourGuide.
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: uncertain
    basis: "Visibilité récente : 27 impressions sur trois jours, puis 1 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-13
    peakEnd: 2026-12-15
    recentStart: 2026-12-16
    recentEnd: 2026-12-18
    peakImpressions: 27
    recentImpressions: 1
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.04
    focusQueries:
      - chasse au trésor saint malo
      - chasse au trésor st malo
      - escape game saint-malo
---

À Saint-Malo, « Dans le sillage du Corsaire » transforme une promenade dans la ville fortifiée en jeu de piste familial. L'aventure d'Escape the City se déroule dehors, à pied, avec des énigmes guidées sur smartphone. Pour des ados qui aiment chercher ensemble, elle donne un objectif à la découverte d'Intra-Muros, sans imposer le rythme d'une visite guidée.

## De la porte Saint-Vincent au bastion de la Hollande

<!-- article-image-body:01 -->

![Place du Marché aux Légumes dans les rues de la ville fortifiée de Saint-Malo](/images/articles/2026/12/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire-body-01.webp)

*Photo: [IgorCalzone1](https://commons.wikimedia.org/wiki/File:Saint-Malo_Place_du_march%C3%A9_aux_l%C3%A9gumes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le départ est fixé **porte Saint-Vincent**. Le jeu mène notamment vers la place du Marché aux légumes et les remparts, avant de se terminer au **bastion de la Hollande**. Connaître ce point d'arrivée aide à prévoir le trajet du retour, surtout avec des enfants fatigués.

Dans le scénario, Surcouf doit faire face à une menace de pirates. Les décisions de l'équipe influencent la fin de l'aventure: c'est une fiction inspirée de l'univers corsaire, pas une reconstitution historique. Prenez aussi le temps de regarder les lieux avant de revenir aux réponses sur l'écran.

**Accessibilité:** l'organisateur indique ce parcours comme accessible aux personnes à mobilité réduite. Cela ne garantit pas pour autant que chaque pavé, pente, accès aux remparts ou détour conviendra à tous les fauteuils ou poussettes. Pour un besoin précis, faites confirmer l'itinéraire praticable avec Escape the City avant l'achat.

## Quel âge et quelle formule pour la famille?

La FAQ générale de l'organisateur indique que la plupart de ses jeux extérieurs conviennent dès **12 ans avec un adulte**, ou vers **16 ans en autonomie**. Ce sont des repères généraux, pas un âge minimum certifié pour ce scénario. Un enfant plus jeune peut aider à observer et chercher, à condition d'être accompagné dans les énigmes.

L'organisateur conseille de ne pas compter les moins de 12 ans comme des joueurs à part entière dans la dynamique d'équipe. **Ce conseil n'est pas une garantie de gratuité**: vérifiez la façon dont les enfants sont comptabilisés dans la formule réellement réservée.

Deux façons de jouer sont proposées:
- **Duo:** deux joueurs, avec un seul téléphone connecté.
- **Équipe:** trois à six joueurs, avec au moins un téléphone. Dès trois appareils connectés, certains indices peuvent être distribués entre les participants.

Avec un seul écran, alternez lecture des consignes, observation des lieux et saisie des réponses pour que chacun participe. Le code donne accès à **une seule partie**: il ne permet pas de rejouer le scénario une deuxième fois.

La FAQ d'Escape the City mentionne **30 € pour le duo et 60 € pour l'équipe de trois à six joueurs** en réservation directe. Ces montants ne sont pas les prix garantis sur les plateformes partenaires. Pour [réserver « Dans le sillage du Corsaire » sur GetYourGuide](https://www.getyourguide.com/fr-fr/saint-malo-l35279/saint-malo-escape-game-en-exterieur-dans-le-sillage-du-corsaire-t783725/), contrôlez le nombre de participants facturés, le total et les conditions du billet avant de payer.

## Peut-on commencer quand on veut?

Pour les achats directs, Escape the City explique que ses missions sont autonomes, sans horaire imposé sauf exception: les accès sont envoyés par courriel après la commande. **Sur GetYourGuide, la fiche demande de choisir une date et présente des heures de début.** Ne partez donc pas du principe que les conditions de l'organisateur s'appliquent automatiquement à un billet acheté sur cette plateforme.

Un point mérite une vérification supplémentaire si vous réservez longtemps à l'avance: la FAQ principale de l'organisateur mentionne **deux mois** pour utiliser le code, tandis que sa FAQ consacrée aux jeux extérieurs annonce **un an**. Ces indications officielles se contredisent. Faites confirmer la validité applicable à votre réservation, en particulier si vous comptez reporter la sortie.

## Durée, météo et téléphone: préparer le départ

Le scénario annonce une durée moyenne de **1 h 45**. Prévoyez environ deux heures, davantage si vous faites une pause goûter ou si les plus jeunes participent. Une partie commencée peut être mise en pause puis reprise.

Emportez un téléphone chargé avec accès à Internet, un carnet et un crayon. D'après la FAQ de l'organisateur, le jeu fonctionne à partir d'**iOS 12 ou Android 8**, dans un navigateur compatible; vérifiez aussi la connexion avant de partir. Le tutoriel peut être fait à l'avance et une batterie externe évite de devoir choisir entre les énigmes, les photos et le trajet du retour.

Le parcours se joue dehors toute l'année. En hiver, partez suffisamment tôt pour finir de jour; en cas de pluie ou de vent, prévoyez chaussures adaptées et veste imperméable. Une météo défavorable peut justifier de décaler la sortie, sous réserve de la durée de validité de votre accès.

## Dormir à Saint-Malo après le jeu

Pour prolonger l'enquête par une nuit dans la vieille ville, l'[Hôtel France et Chateaubriand](https://www.booking.com/hotel/fr/de-france-et-chateaubriand.fr.html) est situé **12 place Chateaubriand, Intra-Muros**, au pied des remparts. L'établissement présente plusieurs catégories familiales, notamment des chambres avec grand lit et canapé-lit, ou des couchages séparés. La fiche Booking retrouvée confirme l'établissement et ses chambres familiales: vérifiez toutefois la capacité exacte selon l'âge des enfants et la configuration proposée pour vos dates.

Booking mentionne un parking privé, mais cela ne signifie pas qu'une place soit incluse ou disponible pour toute réservation. L'hôtel recommande également le parking Duguay-Trouin et indique qu'un dépôt des bagages en voiture est possible. Vérifiez le stationnement, le tarif total et les conditions d'annulation avant de réserver.

Pour comparer les quartiers sans multiplier les trajets, le guide [où dormir à Saint-Malo en famille](/articles/voyages/saint-malo-en-famille-ou-dormir-pour-profiter-de-la-plage-et-d-intra-muros-a-pied/) présente les avantages d'Intra-Muros et du Sillon, ainsi que les contraintes de stationnement.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(12)/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/index.md

---
title: "Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire"
subtitle: Une enquête sur smartphone pour explorer la ville fortifiée en famille
summary: "Âge conseillé, téléphones, budget et durée: les repères utiles pour découvrir Saint-Malo avec des ados grâce à ce jeu de piste autonome."
slug: saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire
status: published
publishedAt: 2026-12-04T08:31:07+01:00
updatedAt: null
category: voyages
readingTime: 4
publicationOrigin: region
location:
  city: Saint-Malo
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|saint-malo|saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire|2026
  keywords:
    - Saint-Malo avec des ados
    - Dans le sillage du Corsaire
    - jeu de piste en famille
image:
  src: "/images/articles/2026/12/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire.webp"
  alt: "Porte Saint-Vincent dans les remparts de Saint-Malo, passage vers la ville intra-muros"
sources:
  - title: "Escape the City: Dans le sillage du Corsaire à Saint-Malo"
    url: https://escapethecity.fr/escape-game-exterieur/saint-malo/dans-le-sillage-du-corsaire/
  - title: "Escape the City: questions fréquentes"
    url: https://escapethecity.fr/faq/
  - title: "Ille-et-Vilaine Tourisme: Dans le Sillage du Corsaire"
    url: https://www.ille-et-vilaine-tourisme.bzh/a-voir-a-faire/activites/toutes-les-activites/dans-le-sillage-du-corsaire-escape-the-city-saint-malo-saint-malo-fr-5522032/
  - title: "Hôtel France et Chateaubriand: présentation des chambres"
    url: https://www.hotel-chateaubriand-st-malo.com/hotel/
  - title: "Hôtel France et Chateaubriand: situation dans Saint-Malo"
    url: https://www.hotel-chateaubriand-st-malo.com/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Malo
---

À Saint-Malo, en Bretagne, « Dans le sillage du Corsaire » transforme la promenade dans la ville fortifiée en enquête familiale. Ce jeu de piste d’Escape the City se joue à pied, dehors, avec un maître du jeu numérique sur smartphone. Pour des adolescents qui aiment les énigmes, il donne un objectif commun à la découverte d’Intra-Muros, le quartier situé à l’intérieur des remparts.

## Une aventure dans les rues de Saint-Malo

<!-- article-image-body:01 -->

![Place du Marché aux Légumes dans les rues de la ville fortifiée de Saint-Malo](/images/articles/2026/12/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire-body-01.webp)

*Photo: [IgorCalzone1](https://commons.wikimedia.org/wiki/File:Saint-Malo_Place_du_march%C3%A9_aux_l%C3%A9gumes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le départ se situe porte Saint-Vincent. Le parcours annoncé par l’organisateur passe notamment par la place du Marché aux légumes et les remparts. Le scénario met en scène Surcouf face à une menace de pirates, avec une fin qui dépend des choix des joueurs. Il s’agit d’une fiction d’aventure, pas d’une reconstitution historique.

Après l’achat, vous recevez par courriel le lien et le code d’accès au jeu. La famille avance ensuite en autonomie, guidée par une conversation numérique.

Pour profiter des lieux autant que de l’enquête, laissez un temps d’observation autour de vous avant de revenir à l’écran. L’intérêt est de chercher ensemble, pas seulement de saisir les bonnes réponses.

## Une difficulté à envisager avec ses ados

La FAQ d’Escape the City précise que ses jeux extérieurs sont conçus pour les adultes et que la plupart sont jouables dès 12 ans avec un accompagnateur adulte. Ce repère est général: il ne constitue pas un âge minimum confirmé pour le scénario malouin.

Le bon critère est surtout l’envie de chercher, de confronter des hypothèses et d’accepter de ne pas trouver immédiatement. Laissez aux ados le temps de proposer une piste avant d’intervenir. Un enfant plus jeune peut participer aux recherches avec de l’aide, mais mieux vaut éviter de lui promettre une succession de défis faciles.

## Quelle formule et combien de téléphones?

Le mode duo est prévu pour deux joueurs; le mode équipe accueille trois à six personnes. En duo, un seul appareil peut se connecter. En équipe, un téléphone suffit, mais trois appareils connectés ou davantage permettent des interactions supplémentaires, avec certains indices répartis entre les joueurs.

Avec un seul écran, faites tourner les rôles:

- une personne lit les consignes à voix haute;
- une autre cherche les éléments utiles dans les lieux;
- une troisième rassemble les hypothèses et saisit la réponse après discussion.

Changez à l’étape suivante pour que le téléphone ne reste pas entre les mêmes mains. Avec plusieurs appareils, prenez le temps de partager vos découvertes.

Côté budget, Ille-et-Vilaine Tourisme affiche 30 € pour le duo et 60 € pour l’équipe de trois à six joueurs, des montants également indiqués dans la FAQ de l’organisateur. Ce sont des repères, pas une garantie du prix proposé par chaque plateforme.

Vous pouvez [réserver Dans le sillage du Corsaire à Saint-Malo sur GetYourGuide](https://www.getyourguide.com/fr-fr/saint-malo-l35279/saint-malo-escape-game-en-exterieur-dans-le-sillage-du-corsaire-t783725/). Vérifiez la capacité de la formule sélectionnée, le prix total et les conditions pour l’ensemble de votre famille avant de payer.

## Prévoir deux heures et une météo favorable

L’organisateur annonce un temps moyen de 1 h 45. Gardez environ deux heures devant vous, davantage si vous souhaitez une pause goûter. Une partie peut être interrompue puis reprise.

Prévoyez un smartphone chargé avec accès à Internet, un carnet et un crayon. Faites le tutoriel avant de partir pour découvrir l’interface au calme. Une batterie externe peut être utile si le téléphone sert aussi aux photos et au trajet.

La fiche touristique annonce l’activité toute l’année, mais le parcours reste extérieur. En hiver, choisissez un départ assez tôt pour terminer de jour et une météo permettant de rester dehors pendant les arrêts de réflexion. Des chaussures confortables et une veste chaude, imperméable et coupe-vent seront plus utiles qu’un programme chargé après l’enquête.

## Prolonger la sortie par une nuit sur place

Pour un week-end centré sur la vieille ville, l’[Hôtel France et Chateaubriand](https://www.booking.com/hotel/fr/de-france-et-chateaubriand.fr.html), place Chateaubriand dans Intra-Muros, propose des chambres familiales au pied des remparts. Vérifiez la capacité, les couchages et le tarif pour vos dates et l’âge de vos ados avant de réserver.

Si vous hésitez entre rester dans la ville fortifiée ou dormir près de la plage, notre guide [où dormir à Saint-Malo en famille](/articles/voyages/saint-malo-en-famille-ou-dormir-pour-profiter-de-la-plage-et-d-intra-muros-a-pied/) compare Intra-Muros et le Sillon, avec les contraintes de stationnement à intégrer au choix.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/quai-des-bulles-2026-a-saint-malo-en-famille-tarifs-programme-et-conseils/ | Quai des Bulles 2026 à Saint-Malo en famille: tarifs, programme et conseils | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/terra-aletia-saint-malo-famille-2026/ | Terra Aletia 2026 à Saint-Malo: un voyage immersif dans l’univers des corsaires | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-en-famille-ou-dormir-pour-profiter-de-la-plage-et-d-intra-muros-a-pied/ | Saint-Malo en famille: où dormir pour profiter de la plage et d'Intra-Muros à pied | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | Halloween 2026 à France Miniature avec des enfants: billets et visite | sorties | Élancourt, Yvelines, Île-de-France
- /articles/voyages/dinard-en-famille-pendant-3-jours-plages-balades-et-escapade-a-saint-malo/ | Dinard en famille pendant 3 jours: plages, balades et escapade à Saint-Malo | voyages | Dinard, Ille-et-Vilaine, Bretagne
- /articles/sorties/cncs-a-moulins-avec-des-enfants-gratuit-avant-12-ans-que-choisir-sur-place/ | CNCS à Moulins avec des enfants: gratuit avant 12 ans, que choisir sur place? | sorties | Moulins, Allier, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | Noël au château de Cheverny 2026: billets, mapping et animations en famille | evenements | Cheverny, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/petit-archeologue-puilaurens-famille-2026/ | Le petit archéologue à Puilaurens: un jeu de piste en famille | sorties | Puilaurens, Aude, Occitanie
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel | voyages | Cherrueix, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/bons-plans/fougeres-en-famille-a-petit-prix-chateau-coursive-et-balade-gratuite/ | Fougères en famille à petit prix: château, Coursive et balade gratuite | bons-plans | Fougères, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | Parc en Folie 2026 à Rennes: tarifs, espace 0-3 ans et infos pratiques en famille | sorties | Bruz, Ille-et-Vilaine, Bretagne
- /articles/cuisine/ferme-marine-de-cancale-avec-des-enfants-quelle-visite-choisir-a-la-toussaint-2026/ | Ferme Marine de Cancale avec des enfants: quelle visite choisir à la Toussaint 2026? | cuisine | Cancale, Ille-et-Vilaine, Bretagne
- /articles/maison/ecotravo-a-rennes-metropole-qui-peut-obtenir-jusqu-a-15-000-pour-renover-sa-maison/ | écoTravo à Rennes Métropole: qui peut obtenir jusqu'à 15 000 € pour rénover sa maison? | maison | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/les-baux-de-provence-en-famille-un-week-end-entre-chateau-medieval-et-carrieres-des-lumieres/ | Les Baux-de-Provence en famille: un week-end entre château médiéval et Carrières des Lumières | voyages | Les Baux-de-Provence, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/voyages/musee-d-alencon-en-famille-dentelle-peinture-et-collections-du-cambodge/ | Musée d’Alençon en famille: dentelle, peinture et collections du Cambodge | voyages | Alençon, Orne, Normandie
- /articles/voyages/la-piscine-de-roubaix-en-famille-decouvrir-l-art-dans-une-ancienne-piscine/ | La Piscine de Roubaix en famille: découvrir l’art dans une ancienne piscine | voyages | Roubaix, Nord, Hauts-de-France
- /articles/voyages/un-week-end-a-montargis-en-famille-canaux-musee-et-balades-sans-voiture/ | Un week-end à Montargis en famille: canaux, musée et balades sans voiture | voyages | Montargis, Loiret, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | 2026-12-05T14:30:52.349Z
- opportunity | /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | 2026-10-08T18:25:52.752Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | 2026-10-23T19:58:30.214Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | 2026-11-13T19:31:25.370Z
- opportunity | /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | 2026-10-07T09:18:46.414Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
