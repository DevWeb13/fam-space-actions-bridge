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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Château fort de Sedan en famille: parcours, tarifs et conseils de visite"
subtitle: Un château médiéval à explorer dans les Ardennes, avec une visite immersive et des escaliers à anticiper
summary: Que découvrir au château fort de Sedan avec des enfants? Parcours immersif, choix de la visite, accessibilité, prix et conseils pour organiser la sortie.
slug: chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite
status: published
publishedAt: 2026-10-22T07:00:11+02:00
updatedAt: 2026-11-07T15:31:39.836Z
category: sorties
readingTime: 7
location:
  city: Sedan
  department: Ardennes
  region: Grand Est
topic:
  key: sorties|sedan|chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite|2026
  keywords:
    - château fort de Sedan en famille
    - visite château fort Sedan
    - parcours immersif Sedan
image:
  src: /images/articles/2026/10/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite.webp
  alt: Vue du château fort de Sedan et de ses fortifications photographiés en août 2012.
sources:
  - title: Château fort de Sedan - Histoire de la forteresse
    url: https://www.chateau-fort-sedan.fr/histoire/
  - title: Château fort de Sedan - Parcours immersif permanent
    url: https://www.chateau-fort-sedan.fr/parcours-immersif/
  - title: Château fort de Sedan - Visites individuelles et guidées
    url: https://www.chateau-fort-sedan.fr/visite/
  - title: Château fort de Sedan - Informations pratiques, tarifs et accessibilité
    url: https://www.chateau-fort-sedan.fr/informations-pratiques/
  - title: Château fort de Sedan - Escape game Dans l'ombre de la conspiration
    url: https://www.chateau-fort-sedan.fr/escape-game/
affiliate:
  enabled: true
  type: travel
  destination: Sedan
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(10)/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/index.md
  targetSha: 843932fa02f2eb41f0d0fda383c359ce3f13def2
  targetUrl: /articles/sorties/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/
  decision: "Choisir en connaissance de cause une visite du château de Sedan pendant les vacances de Noël 2026-2027: savoir si le jeu est inclus, quel billet réserver selon l'âge des enfants et à quel horaire venir."
  affiliationPotential: Conserver les hébergements familiaux Booking.com déjà proposés pour un séjour à Sedan. Aucune billetterie partenaire vérifiée pour l'animation de Noël; ne pas en inventer.
  gsc:
    retrievedAt: 2026-12-02T06:34:21.007Z
    dataThrough: 2026-11-29
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-07
    peakEnd: 2026-11-13
    recentStart: 2026-11-23
    recentEnd: 2026-11-29
    peakImpressions: 49
    recentImpressions: 10
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - château fort de Sedan en famille
      - visite château fort Sedan
      - parcours immersif Sedan
---

## Mission retenue
Actualiser l'article permanent « Château fort de Sedan en famille » avec un encadré pratique et daté sur « Le Château des Contes : L'Étoile de Noël », parcours d'énigmes intégré à la visite du 19 décembre 2026 au 3 janvier 2027.

## Pourquoi cette mission
L'article sur `master`, actualisé le 7 novembre, évoque les animations de vacances sans expliquer cette édition de Noël, dont les billets sont en vente depuis le 1er décembre. Le snapshot GSC signale 49 impressions puis 10, sans cause établie: l'intérêt du refresh repose sur cette lacune vérifiée, pas sur une prétendue perte de classement.

## Décision du lecteur
Déterminer si la visite immersive de Noël convient à ses enfants, comparer le prix réel des billets par âge, réserver le bon créneau et éviter les jours de fermeture.

## Faits à traiter
- Du 19 décembre 2026 au 3 janvier 2027, fermé les 25 décembre et 1er janvier. Billetterie de 10 h à 17 h, fermeture du site à 18 h; les 24 et 31 décembre, billetterie de 10 h à 14 h 30 et fermeture à 16 h.
- Jeu d'énigmes avec livret sur le parcours; français et néerlandais; plusieurs niveaux. Durée indicative d'environ 1 h 30, plus si l'on souhaite aussi découvrir l'histoire. Prévoir un stylo. Réservation fortement conseillée, créneaux toutes les 30 minutes.
- Tarifs spécifiques annoncés: 14 € à partir de 16 ans, 11 € de 7 à 15 ans, 8 € de 4 à 6 ans, gratuit avant 4 ans. Le billet comprend la visite et l'animation, même si la famille ne résout pas les énigmes: ne pas promettre un tarif ordinaire moins cher pendant l'événement. Préférence de fréquentation indiquée par le château: 10 h à 13 h.
- Bien distinguer ces informations saisonnières de la grille tarifaire et des visites guidées ordinaires déjà expliquées. Privilégier la fiche **dédiée à L'Étoile de Noël** en cas de divergence avec la présentation générique des animations thématiques.
- Préserver la description du parcours permanent, les quelque 300 marches, l'impossibilité d'utiliser une poussette ou un fauteuil dans le circuit, le conseil porte-bébé, les services, l'escape game distinct, les calculs comparatifs de tarifs hors événement, les photos et crédits, les deux hôtels et le lien vers Charleville-Mézières. Éviter les répétitions et dater clairement l'encadré.

## Sources de départ
- Château fort de Sedan, fiche de l'événement: https://www.chateau-fort-sedan.fr/evenements/chateau-des-contes-de-noel/
- Château fort de Sedan, animations thématiques et FAQ (billet combiné, durée, affluence): https://www.chateau-fort-sedan.fr/animations-thematiques/
- Château fort de Sedan, visites ordinaires: https://www.chateau-fort-sedan.fr/visite/
- Château fort de Sedan, tarifs et accessibilité: https://www.chateau-fort-sedan.fr/informations-pratiques/

## Affiliation
Conserver les deux solutions d'hébergement déjà présentes avec leurs liens Booking.com. Aucun partenaire de billetterie confirmé pour l'animation: ne pas remplacer une information pratique par un lien d'achat non vérifié.

## Continuations internes
- Éviter un deuxième article sur le même parcours de Noël: ce renseignement pratique complète ici la visite du château.
- Prévoir de retirer ou d'archiver l'encadré de saison après le 3 janvier 2027 sans appauvrir les conseils permanents.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(10)/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/index.md

---
title: "Château fort de Sedan en famille: parcours, tarifs et conseils de visite"
subtitle: Un château médiéval à explorer dans les Ardennes, avec une visite immersive et des escaliers à anticiper
summary: Que découvrir au château fort de Sedan avec des enfants? Parcours immersif, choix de la visite, accessibilité, prix et conseils pour organiser la sortie.
slug: chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite
status: published
publishedAt: 2026-10-22T07:00:11+02:00
updatedAt: 2026-11-07T15:31:39.836Z
category: sorties
readingTime: 7
location:
  city: Sedan
  department: Ardennes
  region: Grand Est
topic:
  key: sorties|sedan|chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite|2026
  keywords:
    - château fort de Sedan en famille
    - visite château fort Sedan
    - parcours immersif Sedan
image:
  src: /images/articles/2026/10/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite.webp
  alt: Vue du château fort de Sedan et de ses fortifications photographiés en août 2012.
sources:
  - title: Château fort de Sedan - Histoire de la forteresse
    url: https://www.chateau-fort-sedan.fr/histoire/
  - title: Château fort de Sedan - Parcours immersif permanent
    url: https://www.chateau-fort-sedan.fr/parcours-immersif/
  - title: Château fort de Sedan - Visites individuelles et guidées
    url: https://www.chateau-fort-sedan.fr/visite/
  - title: Château fort de Sedan - Informations pratiques, tarifs et accessibilité
    url: https://www.chateau-fort-sedan.fr/informations-pratiques/
  - title: Château fort de Sedan - Escape game Dans l'ombre de la conspiration
    url: https://www.chateau-fort-sedan.fr/escape-game/
affiliate:
  enabled: true
  type: travel
  destination: Sedan
---

Dans les Ardennes, près de la frontière belge, le château fort de Sedan se visite en famille entre tours, salles historiques et scènes immersives. Le circuit raconte l'histoire des princes de Sedan en faisant parcourir un château parmi les plus vastes d'Europe.

Construit à partir de 1424 et agrandi au fil des générations, l'ensemble couvre environ **35 000 m²**. Ses murs épais, ses passages et ses points de vue sur Sedan permettent de comprendre comment les fortifications ont évolué avec les techniques de défense. L'histoire de la forteresse retrace ces transformations.

## Le parcours immersif dans la forteresse

<!-- article-image-body:01 -->

![Vue d'un espace intérieur du château fort de Sedan photographié en janvier 2024.](/images/articles/2026/10/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite-body-01.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Int%C3%A9rieur_Ch%C3%A2teau_Sedan_-_Sedan_(FR08)_-_2024-01-27_-_11.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le parcours permanent « L'Épopée des Princes de Sedan », inauguré en 2024, ajoute trois séquences scénographiées au circuit historique. Il occupe environ 3 000 m² de la forteresse.

Dans **« Le puits des légendes »**, les visiteurs entrent dans un univers inspiré des récits ardennais et suivent Charlotte de La Marck dans une quête autour de l'épée Flamberge. Aux tours jumelles, **« La forteresse assiégée »** utilise sons, décors et dispositifs interactifs pour évoquer la vie des défenseurs d'un château médiéval. Puis **« Le mariage princier »**, dans le logis princier, entraîne le visiteur à la Renaissance, autour de l'union de Charlotte de La Marck et d'Henri de La Tour d'Auvergne.

Ces scènes donnent vie à l'histoire pour les enfants, tandis que salles, remparts et passages permettent de découvrir la forteresse elle-même. 

## Visite libre, guide ou animations: que choisir avec des enfants ?

**La visite libre** est le choix le plus souple. Elle est proposée toute l'année, selon le calendrier d'ouverture, avec des panneaux explicatifs sur le circuit. On peut avancer à son rythme, prendre le temps de regarder l'architecture et s'arrêter plus longtemps dans les séquences qui plaisent aux enfants. Un livret, dont une version enfant en français, ou un audioguide permettent d'aller plus loin, moyennant supplément.

**La visite guidée** conviendra davantage aux familles dont les enfants aiment écouter des récits et poser des questions. L'organisateur annonce notamment des départs à 15h les mercredis et week-ends de mai-juin et septembre-octobre, sous réserve de disponibilité, mais pas durant les petites vacances scolaires. Des créneaux différents sont prévus en été. Vérifiez les formules et dates des visites avant de faire votre choix; il ne faut pas compter sur une visite guidée tous les jours.

**Les spectacles et animations de vacances** forment encore une troisième expérience. Leur programmation et leur tarif varient selon la période. La présence d'un parcours immersif permanent ne signifie donc pas qu'un spectacle de chevalerie est organisé le jour de votre venue.

Avec de jeunes enfants, mieux vaut privilégier la visite libre si vous voulez maîtriser le rythme. Avec des plus grands passionnés d'histoire, la visite guidée peut apporter davantage, à condition qu'ils soient à l'aise avec la durée et la marche.

## Environ 300 marches: ce qu'il faut savoir avant de venir

<!-- article-image-body:02 -->

![Vue sur le château fort de Sedan depuis ses remparts en août 2017, illustrant les niveaux du site.](/images/articles/2026/10/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite-body-02.webp)

*Photo: [Thierry Grenot](https://commons.wikimedia.org/wiki/File:Chateau_fort_de_Sedan_depuis_les_ramparts.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

**Le circuit comporte environ 300 marches** et n'est **pas accessible aux poussettes ni aux fauteuils roulants**. Pour un enfant qui ne marche pas encore, le château recommande un porte-bébé; avec de jeunes marcheurs, mieux vaut anticiper la fatigue et les nombreux escaliers.

La cour, l'accueil, le café, la boutique, les toilettes et la salle audiovisuelle sont accessibles aux personnes à mobilité réduite. En revanche, **seules la billetterie et la salle audiovisuelle sont accessibles dans le cadre de la visite**: ces espaces ne remplacent pas le circuit historique. Le film de présentation dure environ six minutes.

Des chaussures adaptées aux marches et aux sols anciens sont utiles, même pour les plus grands.

## Tarifs: la période change le budget

Le château affiche plusieurs grilles tarifaires. Pour la **visite ordinaire hors vacances scolaires et animations**, comptez **12 € par adulte** et **8,50 € de 7 à 15 ans**. Les 4-6 ans et les moins de 4 ans entrent gratuitement dans cette formule.

Lors des **petites vacances scolaires avec animations**, les tarifs annoncés passent à **14 € par adulte**, **11 € de 7 à 15 ans** et **8 € de 4 à 6 ans**. En **juillet-août**, ils sont respectivement de **16 €**, **12 €** et **10 €**. L'entrée reste gratuite pour les moins de 4 ans quelle que soit la formule.

Cette variation est importante avec un enfant de 4 à 6 ans, dont l'entrée devient payante pendant les animations. Le **forfait « famille nombreuse » pour deux adultes et deux enfants** coûte **39 € hors vacances et animations**, **46 € pendant les petites vacances avec animations** et **52 € en juillet-août**. Le supplément par enfant est respectivement de **2 €, 3 € ou 3 €**.

**Comparez les formules:** hors animations, deux adultes et deux enfants de 7 à 15 ans paient **41 € en billets séparés**, contre **39 € en forfait** sous réserve d'éligibilité. Avec deux enfants de 4 à 6 ans, les billets séparés coûtent seulement **24 €**, leurs entrées étant gratuites: le forfait reviendrait **15 € plus cher**. Le château l'appelle « famille nombreuse » sans détailler les justificatifs requis sur sa grille: confirmez les conditions auprès de la billetterie et vérifiez les tarifs applicables à votre date.

Les suppléments annoncés restent de **3 € pour la visite guidée**, **2 € pour le livret** et **3 € pour l'audioguide**. Le château affiche aussi un **Pass Princier famille à 99 €**, valable un an pour deux parents et deux enfants de 4 à 15 ans, avec **10 € par enfant supplémentaire**: il intéresse surtout les familles qui prévoient plusieurs visites.

Les horaires ne sont pas identiques toute l'année: selon le jour, l'ouverture peut être de 12h à 18h, de 10h à 18h ou de 10h à 19h, avec des jours de fermeture. Le dernier billet est vendu une heure avant la fermeture. Vérifiez donc le jour choisi sur le calendrier du château, plutôt que de vous fier à une amplitude générale.

## L'escape game est une activité séparée

Le château propose aussi **« Dans l'ombre de la conspiration »**, un jeu d'énigmes inspiré de l'histoire de la principauté de Sedan. Il ne fait pas partie automatiquement du billet de visite.

Cet escape game est **interdit aux moins de 10 ans**, les mineurs doivent être accompagnés d'un adulte et la réservation est obligatoire. L'activité est déconseillée aux personnes claustrophobes ou sensibles à la pénombre; elle ne convient pas aux poussettes ni aux personnes à mobilité réduite. C'est une option à envisager séparément avec des préadolescents ou adolescents qui apprécient les énigmes, pas une étape incontournable de la sortie familiale.

## Organiser la sortie à Sedan

Le château se trouve **cour du Château, à Sedan (08200)**. La gare est annoncée à environ **1,9 km**; le réseau de bus TAC dessert Sedan et Charleville-Mézières. En voiture, les accès indiqués passent notamment par l'A34 et l'E44. Pensez à vérifier votre itinéraire avant de partir.

Pour déjeuner ou faire une pause, le **Café La Marck**, dans la cour, propose boissons et restauration. L'organisateur signale aussi des espaces verts autour de la forteresse pour pique-niquer par beau temps. Les toilettes avec table à langer sont accessibles gratuitement dans la cour.

Après la visite, une promenade dans le vieux Sedan, au pied des remparts, permet de prolonger la découverte si les enfants ont encore envie de marcher.

Pour prolonger la sortie en week-end, [l'Hôtel Le Château Fort de Sedan](https://www.booking.com/hotel/fr/hotellerielechateaufort.fr.html) permet de dormir dans la forteresse. Il propose différentes chambres, dont des configurations familiales selon les disponibilités. [Le Saint Michel, au pied du château](https://www.booking.com/hotel/fr/le-saint-michel.fr.html) est une autre option avec chambres familiales et restaurant. Vérifiez le nombre de couchages, les prix et les disponibilités pour vos dates.

Si vous restez une deuxième journée dans les Ardennes, le [parc animalier gratuit de Charleville-Mézières](https://www.fam-space.fr/articles/bons-plans/parc-animalier-de-charleville-mezieres-une-sortie-gratuite-toute-l-annee/) offre une promenade de nature avec plusieurs parcours, en complément de la visite historique.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | Visiter le château de La Rochefoucauld en famille: parcours, tarifs et conseils | activites | La Rochefoucauld-en-Angoumois, Charente, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-vincennes-en-famille-tarifs-parcours-et-conseils-de-visite/ | Château de Vincennes en famille: tarifs, parcours et conseils de visite | sorties | Vincennes, Val-de-Marne, Île-de-France
- /articles/parentalite/visiter-le-chateau-de-versailles-avec-un-bebe-poussette-billets-et-parcours/ | Visiter le château de Versailles avec un bébé: poussette, billets et parcours | parentalite | Versailles, Yvelines, Île-de-France
- /articles/sorties/chateau-de-chambord-en-famille-tarifs-2026-activites-et-conseils-de-visite/ | Château de Chambord en famille: tarifs 2026, activités et conseils de visite | sorties | Chambord, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/chateau-de-biron-avec-des-enfants-tarifs-et-conseils-pour-la-visite/ | Château de Biron avec des enfants: tarifs et conseils pour la visite | activites | Biron, Dordogne, Nouvelle-Aquitaine
- /articles/sorties/chateau-d-if-a-marseille-en-famille-bateau-visite-et-tarifs/ | Château d'If à Marseille en famille: bateau, visite et tarifs | sorties | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/chateau-de-chenonceau-en-famille-billets-duree-et-conseils-avec-des-enfants/ | Château de Chenonceau en famille: billets, durée et conseils avec des enfants | sorties | Chenonceaux, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/chateau-du-haut-koenigsbourg-en-famille-tarifs-2026-et-conseils-de-visite/ | Château du Haut-Koenigsbourg en famille: tarifs 2026 et conseils de visite | sorties | Orschwiller, Bas-Rhin, Grand Est
- /articles/sorties/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/ | Château fort de Sedan en famille: parcours, tarifs et conseils de visite | sorties | Sedan, Ardennes, Grand Est
- /articles/voyages/voie-verte-sud-ardennes-en-famille-quelle-balade-a-velo-choisir/ | Voie verte Sud-Ardennes en famille: quelle balade à vélo choisir ? | voyages | Ardennes, Grand Est
- /articles/bons-plans/parc-animalier-de-charleville-mezieres-une-sortie-gratuite-toute-l-annee/ | Parc animalier de Charleville-Mézières: une sortie gratuite toute l'année | bons-plans | Charleville-Mézières, Ardennes, Grand Est
- /articles/parentalite/futurs-parents-dans-les-ardennes-quelles-demarches-preparer-avec-la-caf/ | Futurs parents dans les Ardennes: quelles démarches préparer avec la Caf? | parentalite | Charleville-Mézières, Ardennes, Grand Est
- /articles/cuisine/week-end-gourmand-a-charleville-mezieres-5-specialites-ardennaises-a-decouvrir-en-famille/ | Week-end gourmand à Charleville-Mézières: 5 spécialités ardennaises à découvrir en famille | cuisine | Charleville-Mézières, Ardennes, Grand Est
- /articles/sorties/romorantin-en-famille-deux-musees-entre-nature-de-sologne-et-voitures-matra/ | Romorantin en famille: deux musées entre nature de Sologne et voitures Matra | sorties | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/sorties/forteresse-royale-de-chinon-en-famille-tours-histoire-et-jeux/ | Forteresse royale de Chinon en famille: tours, histoire et jeux | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/sorties/chateau-fort-de-sedan-en-famille-parcours-tarifs-et-conseils-de-visite/ | 2026-11-07T15:31:39.896Z
- refresh | /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | 2026-11-08T22:29:18.327Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
