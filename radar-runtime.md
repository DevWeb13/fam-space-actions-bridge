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
title: "Festival de l'illusion à Deauville 2027: le spectacle de magie en famille"
subtitle: Tarifs enfants, choix des places et organisation du dimanche de Pâques
summary: Le Mandrake Tour arrive à Deauville le 28 mars 2027. Découvrez le spectacle, les tarifs enfants et nos conseils pour choisir vos places en famille.
slug: festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille
status: published
publishedAt: 2026-12-02T01:35:15+01:00
updatedAt: null
eventEndsAt: 2027-03-28
category: evenements
readingTime: 4
location:
  city: Deauville
  department: Calvados
  region: Normandie
topic:
  key: evenements|deauville|festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille|2026
  keywords:
    - festival international de l'illusion Deauville 2027
    - Mandrake Tour
    - spectacle magie famille Calvados
image:
  src: /images/articles/2026/12/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille.webp
  alt: Photographie d'archive du Casino de Deauville en 1934, avec des voitures d'époque devant la façade
sources:
  - title: Barrière - Festival International de l'Illusion
    url: https://www.casinosbarriere.com/deauville/spectacle/festival-international-de-l-illusion
  - title: France Billet - Festival International de L'Illusion
    url: https://www.francebillet.com/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/
  - title: France Billet - détail des catégories
    url: https://www.francebillet.com/en/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/
  - title: Normandie Tourisme - Festival International de l'Illusion
    url: https://www.normandie-tourisme.fr/agenda/festival-international-de-lillusion/
  - title: THEATREonline - Théâtre Casino Barrière à Deauville
    url: https://www.theatreonline.com/Theatre/Theatre-Casino-Barriere-a-Deauville/824
affiliate:
  enabled: true
  type: travel
  destination: Deauville
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(12)/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/index.md
  targetSha: edea6bf5e1e9c2a2e51dbd758b327851bd342fae
  targetUrl: /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/
  decision: Savoir si le spectacle du 28 mars 2027 convient à ses enfants, combien coûte réellement la famille selon la catégorie, et comment organiser l'arrivée et la nuit à Deauville
  affiliationPotential: Hébergement Booking.com existant à revérifier en capacité familiale réelle, à remplacer par une offre partenaire vérifiable si la fiche ou la capacité ne se confirme pas; billetterie du spectacle hors partenaires, aucun lien concurrent à ajouter
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: needs_query_check
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-05
    peakEnd: 2026-12-07
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 23
    recentImpressions: 2
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - festival international de l'illusion Deauville 2027
      - Mandrake Tour
      - spectacle magie famille Calvados
---

## Mission retenue
Refresh de l'article du Festival international de l'illusion, Mandrake Tour, au théâtre du Casino Barrière de Deauville le dimanche 28 mars 2027 à 16 h.

## Pourquoi cette mission
Candidat rapidDrop du snapshot du jour (23 impressions au pic des 5 au 7 décembre, 2 sur les 23 au 25 décembre, signal needs_query_check: la baisse ne prouve pas la cause). L'amélioration repose sur des lacunes indépendantes vérifiées le 27 décembre: les prix relevés le 2 décembre restent contradictoires entre vendeurs (Barrière dès 39 €, Normandie Tourisme dès 35 €, France Billet dès 41 €), la durée et l'âge minimal restent non confirmés, l'article ne dit ni comment venir (gare, stationnement) ni où acheter sur place, et l'hébergement cité n'a pas de capacité familiale démontrée. Les candidats devant lui sont déjà complets ou mis à jour très récemment (Strasbourg rafraîchi le 11 décembre, Pass'Alsace mis à jour le 26 décembre).

## Décision du lecteur
Choisir en connaissance de cause: le spectacle vaut-il le déplacement avec ses enfants, quelle catégorie prendre pour bien voir sans surpayer, et comment arriver et éventuellement dormir sur place le week-end de Pâques.

## Faits à traiter
- Revérifier sur les sources officielles la date, l'heure, le lieu et le prix d'appel actuel de chaque vendeur, et expliquer l'écart 35, 39 et 41 € au lieu de le laisser en l'état: quelle catégorie et quel tarif enfant correspondent à chaque prix, frais compris ou non.
- Chercher si la durée, l'entracte, l'âge conseillé et les artistes de l'édition sont désormais publiés par Barrière ou la billetterie; si rien n'est confirmé, le dire simplement sans inventer.
- Ajouter l'accès pratique absent de l'article: gare de Trouville-Deauville et marche jusqu'au 2 rue Edmond Blanc, stationnement à Deauville selon la mairie (parkings, règles du dimanche et de la saison qui commence le 1er avril, donc encore hors saison le 28 mars), arrêt minute devant le casino.
- Mentionner les points de vente sur place si la source officielle de l'office de tourisme inDeauville les confirme.
- Préserver ce qui fonctionne: le choix des places selon la visibilité, le rappel du passage à l'heure d'été le matin même, l'interdiction des espaces de jeux aux enfants, le téléphone de la salle, les simulations de budget famille une fois les tarifs revérifiés.

## Sources de départ
- Barrière, page officielle du spectacle: https://www.casinosbarriere.com/deauville/spectacle/festival-international-de-l-illusion
- Normandie Tourisme, fiche agenda (tarif dès 35 € au 27 décembre): https://www.normandie-tourisme.fr/agenda/festival-international-de-lillusion/
- France Billet, catégories et tarif moins de 12 ans déjà cités dans l'article.
- Mairie de Deauville, stationnement: https://www.mairie-deauville.fr/ville/stationnement
- Office de tourisme inDeauville pour les points de vente et l'accès, à retrouver sur son site officiel.

## Affiliation
L'article cite l'hôtel Le Chantilly sur Booking.com pour la nuit du 27 au 28 mars. Revérification obligatoire: identité de la fiche (120 avenue de la République, Deauville), capacité réelle des chambres pour une famille, couchages, petit-déjeuner, stationnement (les fiches consultées le 27 décembre indiquent des chambres triples et pas de parking, à confirmer sur la fiche Booking.com par la recherche web de repli si l'accès direct est bloqué). Si la capacité familiale ou l'identité reste invérifiable, remplacer par un hébergement partenaire pertinent et vérifiable à Deauville, sans affirmer tarifs ni disponibilités non consultés. Aucun lien de billetterie concurrent dans le corps: les vendeurs du spectacle restent cités comme sources d'information.

## Continuations internes
- L'article Les Franciscaines à Deauville peut prendre le relais pour la matinée ou le lendemain en famille, sans le redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(12)/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/index.md

---
title: "Festival de l'illusion à Deauville 2027: le spectacle de magie en famille"
subtitle: Tarifs enfants, choix des places et organisation du dimanche de Pâques
summary: Le Mandrake Tour arrive à Deauville le 28 mars 2027. Découvrez le spectacle, les tarifs enfants et nos conseils pour choisir vos places en famille.
slug: festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille
status: published
publishedAt: 2026-12-02T01:35:15+01:00
updatedAt: null
eventEndsAt: 2027-03-28
category: evenements
readingTime: 4
location:
  city: Deauville
  department: Calvados
  region: Normandie
topic:
  key: evenements|deauville|festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille|2026
  keywords:
    - festival international de l'illusion Deauville 2027
    - Mandrake Tour
    - spectacle magie famille Calvados
image:
  src: "/images/articles/2026/12/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille.webp"
  alt: "Photographie d'archive du Casino de Deauville en 1934, avec des voitures d'époque devant la façade"
sources:
  - title: Barrière - Festival International de l'Illusion
    url: https://www.casinosbarriere.com/deauville/spectacle/festival-international-de-l-illusion
  - title: France Billet - Festival International de L'Illusion
    url: https://www.francebillet.com/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/
  - title: France Billet - détail des catégories
    url: https://www.francebillet.com/en/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/
  - title: Normandie Tourisme - Festival International de l'Illusion
    url: https://www.normandie-tourisme.fr/agenda/festival-international-de-lillusion/
  - title: THEATREonline - Théâtre Casino Barrière à Deauville
    url: https://www.theatreonline.com/Theatre/Theatre-Casino-Barriere-a-Deauville/824
affiliate:
  enabled: true
  type: travel
  destination: Deauville
---

Des objets qui disparaissent, des tours de manipulation et des illusions à grande échelle: le Festival international de l'illusion fait étape au théâtre du Casino Barrière de Deauville, dans le Calvados, le dimanche 28 mars 2027 à 16 h. Ce gala du Mandrake Tour rassemble des magiciens récompensés par le Mandrake d'Or. Une idée de sortie pour le dimanche de Pâques, notamment avec des enfants curieux de découvrir la magie autrement qu'à travers un écran.

## Quel spectacle découvrir avec les enfants ?

Créé par le magicien Gilles Arthur, le Mandrake Tour fait se succéder des artistes aux spécialités différentes. Les numéros visuels alternent avec des passages humoristiques et poétiques. Il ne s'agit donc pas d'un festival où l'on circule librement entre plusieurs animations, mais d'une représentation assise dans un théâtre.

La [présentation du spectacle par Barrière](https://www.casinosbarriere.com/deauville/spectacle/festival-international-de-l-illusion) s'adresse aux petits comme aux grands, sans préciser d'âge minimal ni de durée. Si vous venez avec un tout-petit, renseignez-vous auprès de la salle avant de réserver, notamment sur la durée et les éventuels effets sonores ou lumineux.

Les enfants peuvent accéder au théâtre avec un adulte, mais pas aux espaces de jeux du casino, comme le précise la [fiche du théâtre](https://www.theatreonline.com/Theatre/Theatre-Casino-Barriere-a-Deauville/824).

## Combien coûtent les places pour une famille ?

Les prix relevés le 2 décembre 2026 varient selon le vendeur. Barrière annonce des billets dès 39 €, tandis que [Normandie Tourisme](https://www.normandie-tourisme.fr/agenda/festival-international-de-lillusion/) indique un prix de départ de 35 €. Pour établir votre budget, regardez surtout le tarif correspondant aux sièges que vous souhaitez réellement réserver.

La [billetterie France Billet](https://www.francebillet.com/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/) propose un tarif de 37 € pour les moins de 12 ans dans certaines zones. Son [détail des catégories](https://www.francebillet.com/en/event/festival-international-de-lillusion-casino-barriere-deauville-22403122/) affiche les tarifs normaux suivants:

- Catégorie 3: 41 €.
- Catégorie 2: 46 €.
- Catégorie 1: 51,50 €.
- Carré or orchestre: 56,50 €.

Pour deux adultes et deux enfants de moins de 12 ans bénéficiant du tarif réduit, comptez 156 € en catégorie 3 contre 177 € en catégorie 1, avant les frais de billetterie. La catégorie 3 correspond aux balcons latéraux, tandis que la catégorie 1 comprend notamment l'orchestre et le balcon de face. Ces montants restent indicatifs: les prix et les disponibilités peuvent évoluer.

## Quelles places choisir avec un enfant ?

Dans un spectacle de magie, la visibilité compte particulièrement: un geste discret ou un accessoire de petite taille peut faire partie du numéro. Le plan de salle permet de comparer les sièges de face et les zones latérales. Avec un enfant de petite taille, privilégiez autant que possible une vue dégagée plutôt que la seule proximité de la scène.

Réservez les places ensemble et contrôlez leur position avant de payer. Une catégorie encore disponible ne garantit pas que quatre sièges voisins le soient. Pour une personne à mobilité réduite, contactez directement le théâtre afin de choisir un emplacement adapté.

## Organiser son dimanche à Deauville

<!-- article-image-body:01 -->

![Promenade des Planches de Deauville le long de la plage en novembre 2021](/images/articles/2026/12/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Promenade_Planches_-_Deauville_(FR14)_-_2021-11-12_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le théâtre se trouve au 2 rue Edmond Blanc, à proximité du front de mer. La [fiche du théâtre sur THEATREonline](https://www.theatreonline.com/Theatre/Theatre-Casino-Barriere-a-Deauville/824) indique une ouverture habituelle des portes 45 minutes avant les représentations, soit 15 h 15 pour cette séance si cet horaire est maintenu. Vérifiez votre billet avant de partir. Attention, le passage à l'heure d'été intervient aussi ce dimanche matin. Une tenue correcte est demandée.

Vous pouvez profiter de la matinée pour vous promener sur les Planches ou sur la plage si la météo le permet, puis déjeuner avant le spectacle. Évitez de prévoir une activité trop serrée juste après: la durée de la représentation n'est pas encore confirmée.

Si vous venez de loin, une nuit du samedi au dimanche dans le centre de Deauville permet de limiter les trajets le jour du spectacle. Pour cette étape, vous pouvez consulter les [chambres familiales de l'hôtel Le Chantilly sur Booking.com](https://www.booking.com/hotel/fr/le-chantilly.fr.html), dans le centre de Deauville. Vérifiez les disponibilités pour la nuit du 27 au 28 mars, le prix pour toute la famille et les conditions d'annulation avant de vous engager.

Pour toute question concernant l'accueil des enfants, les places accessibles ou les horaires, la salle est joignable au 02 31 14 31 14.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/les-franciscaines-a-deauville-en-famille-musee-mediatheque-et-cloitre-a-l-abri/ | Les Franciscaines à Deauville en famille: musée, médiathèque et cloître à l'abri | activites | Deauville, Calvados, Normandie
- /articles/evenements/equidays-2026-en-famille-dans-le-calvados-villages-gratuits-parade-et-animations/ | Équidays 2026 en famille dans le Calvados: villages gratuits, parade et animations | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/sorties/conde-cote-plage-2026-famille/ | Condé Côté Plage 2026 en Normandie: activités gratuites en famille jusqu’au 23 août | sorties | Condé-en-Normandie, Calvados, Normandie
- /articles/sorties/paleospace-de-villers-sur-mer-en-famille-fossiles-planetarium-et-visites/ | Paléospace de Villers-sur-Mer en famille: fossiles, planétarium et visites | sorties | Villers-sur-Mer, Calvados, Normandie
- /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | Festival des Jeux de Cannes 2027 en famille: billets, âges et visite | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/bd-boum-2026-a-blois-en-famille-ateliers-bd-expositions-et-cinema-selon-l-age/ | bd BOUM 2026 à Blois en famille: ateliers, expositions et cinéma | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | Festival de la Sainte-Barbe 2026 à Lens-Liévin: programme en famille du 4 au 6 décembre | evenements | Lens, Pas-de-Calais, Hauts-de-France
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/voyages/honfleur-en-famille-hors-saison-que-faire-le-temps-d-un-week-end/ | Honfleur en famille hors saison: que faire le temps d'un week-end ? | voyages | Honfleur, Calvados, Normandie
- /articles/bons-plans/visiter-falaise-en-famille-a-petit-prix-quel-pass-choisir/ | Visiter Falaise en famille à petit prix: quel pass choisir ? | bons-plans | Falaise, Calvados, Normandie
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | Noël à Bayeux 2026 en famille: marché et Galopades | evenements | Bayeux, Calvados, Normandie
- /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | Ferry Ouistreham-Portsmouth en famille: préparer le départ et la traversée | vie-pratique | Ouistreham, Calvados, Normandie
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe
- /articles/evenements/longueur-d-ondes-2027-a-brest-en-famille-atelier-micro-des-5-ans-ecoutes-3-6-ans-et-mineurs-gratuits/ | Longueur d'ondes 2027 à Brest en famille: atelier micro dès 5 ans, écoutes 3-6 ans et mineurs gratuits | evenements | Brest, Finistère, Bretagne
- /articles/evenements/festival-victor-hugo-2027-a-besancon-quels-rendez-vous-choisir-en-famille/ | Festival Victor Hugo 2027 à Besançon: quels rendez-vous choisir en famille ? | evenements | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire

### Historique Radar lié

- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-29T10:31:17.436Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- refresh | /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | 2026-11-23T04:33:14.996Z
- refresh | /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | 2026-11-16T19:27:53.506Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-14T12:29:40.480Z
- refresh | /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | 2026-11-07T07:35:04.984Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- opportunity | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-10-30T15:36:05.374Z
- opportunity | /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | 2026-10-28T09:26:08.391Z
- opportunity | /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | 2026-10-27T04:28:31.006Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
