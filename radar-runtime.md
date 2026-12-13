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
title: "Illusion Nantes en famille: jouer avec les trompe-l’œil"
subtitle: Des défis à partager et les repères pour préparer cette sortie dans le centre de Nantes.
summary: Que découvre-t-on à Illusion Nantes? Des idées pour explorer les trompe-l’œil avec les enfants, prévoir le budget et choisir son créneau.
slug: illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil
status: published
publishedAt: 2026-11-27T14:07:42+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: sorties|nantes|illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil|2026
  keywords:
    - Illusion Nantes en famille
    - sortie enfants Nantes
    - illusions d’optique
image:
  src: /images/articles/2026/11/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil.webp
  alt: La place Royale et sa fontaine dans le centre de Nantes
sources:
  - title: "Illusion Nantes: présentation, tarifs et accès"
    url: https://illusionnantes.fr/fr/
  - title: "Illusion Nantes: questions fréquentes"
    url: https://illusionnantes.fr/fr/faq
  - title: "Illusion Nantes: réservation officielle"
    url: https://illusionnantes.fr/fr/reservation
  - title: "Oceania Hôtel de France Nantes: accès et contact"
    url: https://www.oceaniahotels.com/oceania-hotel-de-france-nantes/acces-contact
affiliate:
  enabled: true
  type: travel
  destination: Nantes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/index.md
  targetSha: cee2aa370d6f94835b87b4c63ab3b1bd94884999
  targetUrl: /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/
  decision: Savoir si Illusion Nantes convient à sa famille, calculer le coût réel de la visite et du vestiaire, prévoir une durée adaptée aux enfants et choisir un billet/créneau en connaissant les conditions de report; si l'on dort sur place, identifier une configuration de couchages adaptée.
  affiliationPotential: "Billet d'entrée Illusion Nantes déjà présent chez Tiqets et vérifié: billet non remboursable et non reprogrammable; conserver la proposition pratique sans promettre les tarifs du site. Pour un week-end, conserver l'Oceania Hôtel de France Nantes sur Booking.com: même établissement au 24 rue Crébillon et option familiale de deux chambres communicantes (un grand lit double, deux lits simples), vérifiées par recherche web de la fiche exacte et recoupées avec le site de l'hôtel; prix, disponibilité, caution et annulation non validés sans dates."
  gsc:
    retrievedAt: 2026-12-13T07:27:52.740Z
    dataThrough: 2026-12-10
    signal: coverage_loss
    basis: "Visibilité récente : 63 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.211), sans recul de classement comparable établi."
    peakStart: 2026-12-05
    peakEnd: 2026-12-07
    recentStart: 2026-12-08
    recentEnd: 2026-12-10
    peakImpressions: 63
    recentImpressions: 12
    commonQueries: 1
    positionDelta: -2
    impressionRatio: 0.211
    focusQueries:
      - musee de l'illusion nantes tarif
      - illusion nantes
      - illusion nantes - musée de l'illusion photos
      - photos de illusion nantes - musée de l'illusion
      - illusion nantes musée de l illusion
---

## Mission retenue

Refresh de l'article existant « Illusion Nantes en famille: jouer avec les trompe-l’œil »: visite interactive de plus de 50 illusions au 3 rue Contrescarpe, et décision pratique de réservation en famille.

## Pourquoi cette mission

Le snapshot GSC consolidé au 10 décembre montre 63 impressions du 5 au 7 décembre, puis 12 du 8 au 10 décembre. Signal « coverage_loss »: exposition en baisse sur les requêtes liées à « illusion nantes », aux photos et aux tarifs, sans preuve d'un recul de classement ni d'une cause SEO précise. L'article manque cependant de détails indépendamment vérifiés sur les coûts annexes, les horaires économiques et la durée: amélioration utile, pas un rafraîchissement artificiel de date. La fougasse d'Aigues-Mortes, première du snapshot, a déjà été traitée dans les passages précédents; Optymo apparaît également dans l'historique récent.

## Décision du lecteur

Permettre à des parents d'évaluer si les enfants profiteront de la sortie et de budgéter billets et éventuel vestiaire, de réserver un horaire réaliste et de comprendre les conditions propres à chaque vendeur avant de payer.

## Faits à traiter

- Conserver les trois jeux familiaux proposés comme suggestions et non comme animations officielles, la salle renversée, l'accès en tram, les horaires avec exceptions, l'accessibilité en fauteuil, l'incertitude sur les poussettes, les photos et leurs crédits, le lien interne vers le musée Dobrée.
- Sur le site officiel: 15 € adulte, 12 € de 7 à 17 ans, 14 € réduit sur justificatif, gratuit pour les 6 ans et moins à raison d'un enfant par adulte payant ou réduit. Le budget-type 2 adultes + 2 enfants de 7 à 17 ans reste 54 € avant éventuels frais; des créneaux creux peuvent coûter moins, sans garantie pour une date donnée.
- FAQ officielle: vestiaire facultatif à 1 € par article (sacs aussi autorisés en visite); visite normalement de 45 minutes à 1 h 45 selon photos et rythme. Compléter le repère actuel « environ une heure » sans inventer de durée fixe.
- Distinguer les conditions: FAQ officielle évoque un report jusqu'à 3 heures avant la séance, mais l'accueil mentionne des billets non modifiables en cas d'annulation. Le billet Tiqets vérifié est non remboursable et non reprogrammable. Ne pas étendre le report évoqué par la FAQ à Tiqets; faire confirmer les conditions du vendeur choisi.
- Billetterie et hébergement: maintenir les liens partenaires actuels. Pour Oceania Hôtel de France au 24 rue Crébillon, la fiche Booking exacte retrouvée par la recherche web confirme « Hébergement Familial - 2 Chambres Communicantes », deux lits simples et un grand lit double. L'hôtel confirme son adresse et des équipements bébé, ainsi qu'un parking public Graslin à environ 300 m, mais aucune disponibilité, politique d'annulation précise, caution ou prix pour des dates particulières n'est confirmée: demander leur vérification au moment de réserver. Aucun lien concurrent de réservation officielle à ajouter.

## Sources de départ

- Illusion Nantes, tarifs, horaires, adresse, durée et accessibilité: https://illusionnantes.fr/fr/
- Illusion Nantes, FAQ (vestiaire, tarifs réduits, créneaux, report): https://illusionnantes.fr/fr/faq
- Tiqets, fiche exacte du billet et conditions: https://www.tiqets.com/fr/activites-attractions-nantes-c66776/billets-pour-musee-de-l-illusion-de-nantes-billet-d-entree-p1135329/
- Booking.com, fiche de l'hébergement familial: https://www.booking.com/hotel/fr/de-france-nantes.fr.html
- Oceania Hôtel de France, adresse, accès, équipements bébé et parking: https://www.oceaniahotels.com/oceania-hotel-de-france-nantes/acces-contact

## Affiliation

Conserver le billet Tiqets et la proposition Booking.com existants, car ils correspondent à la visite et à un éventuel week-end. Ni tarifs de séjour, ni disponibilité, ni suivi de commission ne sont réputés vérifiés. Éviter d'ajouter un lien de réservation officielle concurrent dans le corps.

## Continuations internes

- Orienter vers le guide existant du musée Dobrée à Nantes pour une autre visite familiale, sans répéter ses parcours par âge.
- Ne pas dupliquer dans cet article les idées générales du séjour à Nantes ni les autres sorties locales: rester centré sur Illusion Nantes et la décision de visite.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/index.md

---
title: "Illusion Nantes en famille: jouer avec les trompe-l’œil"
subtitle: Des défis à partager et les repères pour préparer cette sortie dans le centre de Nantes.
summary: Que découvre-t-on à Illusion Nantes? Des idées pour explorer les trompe-l’œil avec les enfants, prévoir le budget et choisir son créneau.
slug: illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil
status: published
publishedAt: 2026-11-27T14:07:42+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: Nantes
  department: Loire-Atlantique
  region: Pays de la Loire
topic:
  key: sorties|nantes|illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil|2026
  keywords:
    - Illusion Nantes en famille
    - sortie enfants Nantes
    - illusions d’optique
image:
  src: "/images/articles/2026/11/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil.webp"
  alt: "La place Royale et sa fontaine dans le centre de Nantes"
sources:
  - title: "Illusion Nantes: présentation, tarifs et accès"
    url: https://illusionnantes.fr/fr/
  - title: "Illusion Nantes: questions fréquentes"
    url: https://illusionnantes.fr/fr/faq
  - title: "Illusion Nantes: réservation officielle"
    url: https://illusionnantes.fr/fr/reservation
  - title: "Oceania Hôtel de France Nantes: accès et contact"
    url: https://www.oceaniahotels.com/oceania-hotel-de-france-nantes/acces-contact
affiliate:
  enabled: true
  type: travel
  destination: Nantes
---
<!-- article-image-credit -->
*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Place_Royale_-_Nantes_(FR44)_-_2022-09-19_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au 3 rue Contrescarpe, dans le centre de Nantes, Illusion Nantes propose plus de 50 illusions et installations interactives. On y observe des trompe-l’œil, on prend la pose et on photographie des effets visuels surprenants. Une sortie à l’abri pour les jours pluvieux, avec un plaisir à partager: découvrir que, devant la même illusion, parents et enfants ne voient pas forcément la même chose.

## Trois façons de jouer ensemble

<!-- article-image-body:01 -->

![Exemple de salle à double perspective à la Cité des sciences de Paris, illustrant une illusion optique](/images/articles/2026/11/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil-body-01.webp)

*Photo: [mosso](https://commons.wikimedia.org/wiki/File:Ames_room_forced_perspective.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parcours fait une large place aux photos et présente notamment une salle renversée. Voici trois jeux à improviser selon les installations et l’envie des enfants.

**Comparer ses impressions.** Devant un trompe-l’œil, chacun décrit ce qu’il voit avant d’écouter les autres. Quelle partie semble étrange? Voyez-vous la même chose? Laissez à chacun le temps de défendre son impression: découvrir que le parent hésite aussi fait partie du plaisir.

**Tester une hypothèse.** Lorsqu’une installation invite à manipuler ou à changer de position, choisissez une seule chose à modifier. L’effet tient-il encore si l’on se décale? Que remarque-t-on de près? Les enfants proposent un essai, les adultes le réalisent, puis on inverse les rôles.

**Construire une image impossible.** Dans la salle renversée, imaginez ensemble une pose avant de prendre la photo. Confiez ensuite le cadrage à l’enfant et comparez le résultat à ce que vous voyez dans la pièce. Quel détail permet de comprendre l’illusion?

Ces jeux sont des suggestions pour votre visite, pas des animations annoncées par le lieu. Quelques installations explorées à fond peuvent suffire, sans transformer tout le parcours en exercice.

## Est-ce une sortie pour votre famille?

L’expérience conviendra surtout aux enfants qui aiment chercher une astuce, prendre la pose ou faire essayer quelque chose à leurs parents. Avec les plus jeunes, privilégiez la surprise et l’imitation, sans attendre qu’ils expliquent les phénomènes.

La FAQ du lieu conseille de prévoir environ une heure, davantage si votre famille s’attarde sur les photos. La réservation est recommandée, surtout les week-ends et pendant les vacances scolaires.

## Le budget et la réservation

Les tarifs annoncés par le lieu, vérifiés le 27 novembre 2026, sont:

- 15 € par adulte à partir de 18 ans;
- 12 € pour les 7 à 17 ans;
- 14 € pour les étudiants, enseignants et personnes à mobilité réduite, sur justificatif.

Comptez donc **54 € pour deux adultes et deux enfants de 7 à 17 ans**, sur cette base tarifaire.

Les moins de 7 ans entrent gratuitement, avec une limite à connaître pour les fratries: **un seul enfant gratuit par adulte payant, y compris au tarif réduit**. Les petits supplémentaires sont facturés au tarif enfant.

Vous pouvez [consulter les disponibilités du billet d’entrée à Illusion Nantes sur Tiqets](https://www.tiqets.com/fr/activites-attractions-nantes-c66776/billets-pour-musee-de-l-illusion-de-nantes-billet-d-entree-p1135329/). Vérifiez les catégories et le total pour votre famille: les montants ci-dessus sont ceux du lieu, pas un devis Tiqets. **L’offre Tiqets consultée ne permet ni remboursement ni report.**

Pour les achats directs, les informations du musée restent contradictoires: l’accueil annonce des billets non modifiables en cas d’annulation, tandis que la FAQ autorise un déplacement sans frais jusqu’à trois heures avant la visite. Si cette souplesse compte pour vous, faites confirmer les conditions du billet choisi avant l’achat. La possibilité évoquée dans la FAQ ne doit pas être présumée applicable au billet Tiqets.

## Choisir son horaire et venir

<!-- article-image-body:02 -->

![Croisement des tramways au pôle Commerce dans le centre de Nantes](/images/articles/2026/11/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil-body-02.webp)

*Photo: [BN&Cie](https://commons.wikimedia.org/wiki/File:Crois%C3%A9e_trams_Nantes.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le site officiel annonce une ouverture de **10 h à 18 h du lundi au jeudi**, et de **9 h à 20 h du vendredi au dimanche**. Il affiche également 9 h à 20 h pendant les vacances scolaires, en juillet et août et les jours fériés. Pour votre date, vérifiez le créneau proposé: la FAQ précise que le calendrier de réservation fait référence pour les ouvertures effectives. La dernière entrée est annoncée 45 minutes avant la fermeture.

Le musée se trouve près de la place Royale. L’arrêt de tramway Commerce permet de poursuivre à pied jusqu’au 3 rue Contrescarpe.

L’établissement annonce que tout le parcours est accessible en fauteuil roulant, avec un ascenseur desservant les niveaux. Les informations consultées ne précisent pas les conditions d’accueil des poussettes: contactez le lieu si vous avez besoin d’en garder une pendant la visite.

## Rester une nuit dans le centre de Nantes

Si cette sortie s’inscrit dans un week-end, le secteur Royale-Graslin permet de poursuivre les découvertes à pied. L’Oceania Hôtel de France se trouve au 24 rue Crébillon, près de la place Graslin. Pour quatre personnes, vous pouvez [examiner son offre familiale avec deux chambres communicantes sur Booking](https://www.booking.com/hotel/fr/de-france-nantes.fr.html). Renseignez l’âge des enfants et sélectionnez cette catégorie pour vérifier la disponibilité, le prix total et les conditions d’annulation à vos dates.

Pour compléter le séjour, notre [guide du musée Dobrée en famille](/articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/) présente les jeux et parcours selon l’âge, ainsi que le jardin pour une pause dehors.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/musee-de-l-illusion-de-bordeaux-en-famille-experiences-et-conseils-de-visite/ | Musée de l'Illusion de Bordeaux en famille: expériences et conseils de visite | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/utopiales-2026-a-nantes-en-famille-dates-billets-et-conseils-pour-preparer-la-visite/ | Utopiales 2026 à Nantes en famille: dates, billets et conseils pour préparer la visite | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/activites/musee-dobree-en-famille-a-nantes-jeux-et-parcours-selon-l-age/ | Musée Dobrée en famille à Nantes: jeux et parcours selon l’âge | activites | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | Pass Nantes en famille en 2026: tarifs, visites incluses et alternatives gratuites | bons-plans | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/cuisine/atelier-cuisine-parent-enfant-a-nantes-gratuit-au-breil-ou-cours-prive/ | Ateliers cuisine parent-enfant à Nantes: où cuisiner ensemble? | cuisine | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | LAEP à Nantes: où aller avec un enfant de moins de 6 ans ? | parentalite | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes: vacances de février et mars 2027 | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | Festi'Mômes 2026 à Nantes: séances, spectacles et tarifs en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/maison/broyeur-de-vegetaux-a-nantes-metropole-acheter-a-plusieurs-ou-profiter-des-operations-gratuites/ | Broyeur de végétaux à Nantes Métropole: acheter à plusieurs ou profiter des opérations gratuites ? | maison | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/tarification-solidaire-naolib-a-nantes-combien-paie-une-famille-et-comment-faire-la-demande/ | Tarification solidaire Naolib à Nantes: combien paie une famille et comment faire la demande? | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/folie-plantes-nantes-2026-famille/ | Folie des plantes 2026 à Nantes: un week-end gratuit à découvrir en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/voyages/saint-nazaire-en-famille-paquebots-sous-marin-et-balade-en-bord-de-mer/ | Saint-Nazaire en famille: paquebots, sous-marin et balade en bord de mer | voyages | Saint-Nazaire, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | Noël 2026 au château de Goulaine: dates, billets et conseils en famille | evenements | Haute-Goulaine, Loire-Atlantique, Pays de la Loire
- /articles/sorties/ocearium-du-croisic-en-famille-animations-tarifs-et-visite/ | Océarium du Croisic en famille: animations, tarifs et visite | sorties | Le Croisic, Loire-Atlantique, Pays de la Loire
- /articles/bons-plans/chateau-de-chateaubriant-en-famille-une-sortie-a-petit-budget/ | Château de Châteaubriant en famille, une sortie à petit budget | bons-plans | Châteaubriant, Loire-Atlantique, Pays de la Loire
- /articles/sorties/abbaye-de-jumieges-en-famille-quelle-visite-choisir-avec-les-enfants/ | Abbaye de Jumièges en famille: quelle visite choisir avec les enfants? | sorties | Jumièges, Seine-Maritime, Normandie
- /articles/sorties/musee-de-la-marine-a-toulon-en-famille-navires-plongee-et-jeux/ | Musée de la Marine à Toulon en famille: navires, plongée et jeux | sorties | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse

### Historique Radar lié

- opportunity | /articles/evenements/festi-momes-2026-a-nantes-quelle-seance-choisir-selon-l-age-des-enfants/ | 2026-10-17T11:48:00.184Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-10-17T18:40:41.973Z
- refresh | /articles/parentalite/laep-a-nantes-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | 2026-11-02T06:34:10.210Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-03T15:36:10.146Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-goulaine-le-spectacle-immersif-vaut-il-la-sortie-en-famille/ | 2026-11-13T13:31:11.034Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z
- refresh | /articles/bons-plans/pass-nantes-en-famille-en-2026-tarifs-visites-incluses-et-alternatives-gratuites/ | 2026-11-11T11:27:51.931Z
- refresh | /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | 2026-12-10T03:29:43.787Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
