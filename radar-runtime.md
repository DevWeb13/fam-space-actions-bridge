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
  src: /images/articles/2026/12/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire.webp
  alt: Porte Saint-Vincent dans les remparts de Saint-Malo, passage vers la ville intra-muros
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
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Améliorer l'article existant consacré à « Dans le sillage du Corsaire », jeu de piste autonome sur smartphone à Saint-Malo. Rafraîchissement ciblé, sans nouveau sujet ni modification des autres articles.

## Pourquoi cette mission
Le signal GSC « uncertain » (27 impressions puis 1) ne prouve aucune perte de classement. Le texte couvre déjà histoire, âge approximatif, mode duo/équipe, durée, équipement et réservation, mais omet des critères familiaux décisifs vérifiés directement : parcours officiellement indiqué accessible aux personnes à mobilité réduite, point d'arrivée, démarrage libre et recommandation de l'organisateur pour les moins de 12 ans.

## Décision du lecteur
Permettre à une famille d'estimer si l'expérience convient à ses enfants et à ses besoins de mobilité, de choisir le bon nombre de joueurs et de téléphones, puis d'organiser le départ et le retour sans mauvaise surprise.

## Faits à traiter
- Selon la fiche précise du scénario, départ **porte Saint-Vincent** et arrivée **bastion de la Hollande**, avec passage par les remparts ; accessibilité PMR déclarée « oui ». Rester prudent sur l'état réel des pavés, marches, poussettes et détours : l'accessibilité individuelle nécessite une confirmation avec l'organisateur.
- La FAQ officielle dit que les parties sont autonomes, sans créneau imposé sauf exception et que l'accès est transmis par courriel. Mais la plateforme GetYourGuide demande une date et présente des heures de début : distinguer règles de l'organisateur et conditions du billet acheté, au lieu de garantir toute heure pour toutes les plateformes.
- La FAQ de l'organisateur conseille de ne pas compter les **moins de 12 ans comme joueurs à part entière**, même s'ils aident ; c'est un conseil général, **pas** une interdiction ou une exemption tarifaire garantie. Vérifier le nombre facturé dans le panier partenaire.
- Un code correspond à une seule partie. Compatibilité mobile indiquée dans la FAQ : iOS 12 minimum / Android 8 minimum, navigateur compatible et accès à Internet ; conserver la durée 1 h 45 et la possibilité de pause, les astuces d'équipe, le tutoriel, la météo et la distinction fiction/histoire.
- Préserver l'explication des modes duo (2 personnes, un téléphone) et équipe (3 à 6, indices répartis à partir de trois appareils), les prix indicatifs 30/60 € de l'organisateur et le lien GetYourGuide vers la prestation exacte ; ne pas confondre prix officiel et prix au moment de la réservation.
- Pour l'hôtel, la fiche Booking correspond à l'Hôtel France et Chateaubriand, **12 place Chateaubriand, Intra-Muros**. Les chambres familiales comprennent plusieurs configurations dont 1 grand lit + canapé-lit, capacité à contrôler pour les âges réels. La recherche Booking confirme des chambres familiales et un parking privé disponible ; le site de l'hôtel conseille le parking Duguay-Trouin. Ne pas promettre parking inclus, prix, lits ou annulation sans vérifier l'option réservée.

## Sources de départ
- Escape the City, page précise du jeu : https://escapethecity.fr/escape-game-exterieur/saint-malo/dans-le-sillage-du-corsaire/
- Escape the City, FAQ : https://escapethecity.fr/faq/
- Escape the City, FAQ des escape games extérieurs : https://escapethecity.fr/actualites/escape-the-city/faq-escape-game-exterieur/
- Hôtel France et Chateaubriand, accès : https://www.hotel-chateaubriand-st-malo.com/contact-acces/
- Hôtel France et Chateaubriand, chambres : https://www.hotel-chateaubriand-st-malo.com/hotel/nos-chambres/

## Affiliation
Le produit [GetYourGuide](https://www.getyourguide.com/fr-fr/saint-malo-l35279/saint-malo-escape-game-en-exterieur-dans-le-sillage-du-corsaire-t783725/) est bien la même aventure, depuis la porte Saint-Vincent ; il affiche réservation datée et conditions propres, à vérifier avant paiement. Préserver le lien partenaire sans ajouter de bouton d'achat concurrent sur le site de l'organisateur. [Booking](https://www.booking.com/hotel/fr/de-france-et-chateaubriand.fr.html) identifie bien le même hôtel et plusieurs chambres familiales ; contrôler capacité, couchages, éventuel parking et conditions pour les dates voulues. Pas de nouveau partenaire nécessaire.

## Continuations internes
- Garder le lien existant vers le guide Fam Space « où dormir à Saint-Malo en famille » : il traite déjà les quartiers Intra-Muros/Sillon et le stationnement ; ne pas dupliquer ces conseils.
- Ne pas créer un deuxième guide du jeu ou un nouveau sujet sur les autres jeux de piste ; la cible est l'article existant.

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
