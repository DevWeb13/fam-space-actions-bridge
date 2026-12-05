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
title: "Crozant en famille: un week-end dans la Vallée des Peintres"
subtitle: Une balade entre deux rivières, des ruines médiévales et des paysages qui ont inspiré les artistes
summary: "Dans le nord de la Creuse, découvrez Crozant avec les enfants: sentier des peintres, panoramas, visites saisonnières et idées pour un week-end."
slug: crozant-en-famille-un-week-end-dans-la-vallee-des-peintres
status: published
publishedAt: 2026-11-21T01:57:27+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Crozant
  department: Creuse
  region: Nouvelle-Aquitaine
topic:
  key: voyages|crozant|crozant-en-famille-un-week-end-dans-la-vallee-des-peintres|2026
  keywords:
    - Crozant en famille
    - Vallée des Peintres Creuse
    - sentier des peintres Crozant
image:
  src: /images/articles/2026/11/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres.webp
  alt: Ruines de la forteresse de Crozant sur l'éperon dominant la vallée
sources:
  - title: Tourisme Creuse - Circuit pédestre Le sentier des peintres CZ1
    url: https://www.tourisme-creuse.com/offres/circuit-pedestre-le-sentier-des-peintres-cz1-crozant-fr-4073562/
  - title: Tourisme Creuse - Forteresse médiévale de Crozant
    url: https://www.tourisme-creuse.com/pays-dunois/decouvrir/sites-a-visiter/forteresse-medievale-de-crozant/
  - title: Office de tourisme de la Vallée de la Creuse - Musée Hôtel Lépinat
    url: https://www.destinationvalleedelacreuse.fr/offres/musees-et-centres-dinterpretation/musee-hotel-lepinat/
  - title: Tourisme Creuse - Petit train touristique de la Vallée des Peintres
    url: https://www.tourisme-creuse.com/pays-dunois/decouvrir/petit-train-touristique-de-la-vallee-des-peintres/
affiliate:
  enabled: true
  type: travel
  destination: Crozant
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/index.md
  targetSha: b49c977d65c21ffdd81da2238a9ad411a2a22c3d
  targetUrl: /articles/voyages/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/
  decision: Choisir une balade adaptée aux enfants autour de Crozant malgré la fermeture de la forteresse, en distinguant le sentier des peintres de 4 km du rocher de la Fileuse situé sur un autre itinéraire, puis organiser une journée ou un week-end réaliste.
  affiliationPotential: Conserver les deux hébergements existants, Gîte l'escapade sur Booking.com (trois chambres et lit bébé sur demande) et la petite maison sur Abritel, sous réserve de revérifier leurs équipements et disponibilités aux dates de séjour; aucune billetterie d'activité partenaire vérifiée.
  gsc:
    retrievedAt: 2026-12-05T07:31:59.238Z
    dataThrough: 2026-12-03
    signal: uncertain
    basis: "Visibilité récente : 28 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-22
    peakEnd: 2026-11-24
    recentStart: 2026-12-01
    recentEnd: 2026-12-03
    peakImpressions: 28
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.059
    focusQueries:
      - vallée des peintres
      - crozant la vallée des peintres
      - vallée des peintres crozant
      - la vallée des peintres
      - vallée des peintres creuse
---

## Mission retenue
Amélioration utile du guide existant « Crozant en famille: un week-end dans la Vallée des Peintres ». Clarifier le choix entre sentier facile et panorama escarpé, avec un programme familial réaliste pendant la fermeture de la forteresse.

## Pourquoi cette mission
L'article fait partie des pages « rapidDrop » (28 impressions sur trois jours de pointe contre 8 récemment). Le signal GSC est « uncertain »: la baisse ne prouve pas une perte de classement. Une lacune indépendante a toutefois été vérifiée: le guide ne distingue pas le rocher de la Fileuse, point de vue remarquable situé à Saint-Plantaire dans l'Indre, du sentier des peintres de Crozant. Cette confusion peut conduire à conseiller à une famille une randonnée nettement plus longue et escarpée.

## Décision du lecteur
Savoir quelle promenade est réellement accessible au groupe et quels panoramas admirer en restant hors de l'enceinte fermée, puis choisir un programme de sortie compatible avec l'âge et les capacités des enfants.

## Faits à traiter
- Maintenir clairement la fermeture de la forteresse pour travaux depuis septembre 2026, avec réouverture seulement envisagée au printemps 2027, sans date définitive. Ne pas présenter comme accessibles les jeux ou parcours situés à l'intérieur; le site officiel publie encore leurs descriptions générales.
- Conserver le sentier des peintres CZ1 à Crozant: boucle balisée de 4 km, environ 60 m de dénivelé, 45 minutes annoncées par l'office de tourisme mais davantage à prévoir avec les enfants. Signaler les chemins naturels, les glissades possibles et l'absence de garantie pour les poussettes.
- Expliquer le rocher de la Fileuse comme **option distincte**, côté Saint-Plantaire (Indre), avec falaises abruptes et vue sur la forteresse. L'office de tourisme décrit un itinéraire autour de Fougères de 13,6 km / 3 h 30 et la mairie un parcours Fougères-Crozant de 14 km / 3 h 30: ne jamais assimiler cette marche au petit circuit de 4 km, ni recommander l'accès au bord des rochers avec de jeunes enfants. Éviter de promettre un accès court sans source précise ni conseil de l'office de tourisme.
- Préserver les repères sur le musée Hôtel Lépinat et le petit train, tous deux saisonniers; conserver les panoramas autorisés comme intérêt principal en hiver et les conseils météo et chaussures adaptées.
- Préserver les deux images et crédits, les autres informations exactes et les hébergements de proximité existants.

## Sources de départ
- Tourisme Creuse, sentier des peintres CZ1: https://www.tourisme-creuse.com/offres/circuit-pedestre-le-sentier-des-peintres-cz1-crozant-fr-4073562/
- Tourisme Creuse, forteresse médiévale, fermeture et réouverture: https://www.tourisme-creuse.com/pays-dunois/decouvrir/sites-a-visiter/forteresse-medievale-de-crozant/
- Office de tourisme de la Vallée de la Creuse, rocher de la Fileuse: https://www.destinationvalleedelacreuse.fr/offres/toutes-les-activites/rocher-de-la-fileuse/
- Office de tourisme, randonnée du rocher de la Fileuse: https://www.destinationvalleedelacreuse.fr/offres/balades-randos/le-rocher-de-la-fileuse/
- Mairie de Saint-Plantaire, randonnée Fougères-Crozant: https://saint-plantaire.fr/index.php/accueil-mairie-de-saint-plantaire/8-decouvrir-la-commune/46-randonnee-fougeres-crozant

## Affiliation
Conserver les deux hébergements déjà présentés: Gîte l'escapade sur Booking.com, fiche indiquant trois chambres et lit bébé sur demande (ne pas affirmer la gratuité sans vérification), et petite maison proche de la vallée sur Abritel. Vérifier conditions et capacité à la date retenue; ne pas transformer le guide en catalogue ni inventer d'offre de visite affiliée.

## Continuations internes
- Distinguer les deux circuits sans dupliquer un guide de randonnée complet; orienter vers les fiches officielles pour les tracés.
- Ne pas présenter les descriptions de visites intérieures de la forteresse comme des activités disponibles durant les travaux.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/index.md

---
title: "Crozant en famille: un week-end dans la Vallée des Peintres"
subtitle: Une balade entre deux rivières, des ruines médiévales et des paysages qui ont inspiré les artistes
summary: "Dans le nord de la Creuse, découvrez Crozant avec les enfants: sentier des peintres, panoramas, visites saisonnières et idées pour un week-end."
slug: crozant-en-famille-un-week-end-dans-la-vallee-des-peintres
status: published
publishedAt: 2026-11-21T01:57:27+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Crozant
  department: Creuse
  region: Nouvelle-Aquitaine
topic:
  key: voyages|crozant|crozant-en-famille-un-week-end-dans-la-vallee-des-peintres|2026
  keywords:
    - Crozant en famille
    - Vallée des Peintres Creuse
    - sentier des peintres Crozant
image:
  src: "/images/articles/2026/11/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres.webp"
  alt: "Ruines de la forteresse de Crozant sur l'éperon dominant la vallée"
sources:
  - title: Tourisme Creuse - Circuit pédestre Le sentier des peintres CZ1
    url: https://www.tourisme-creuse.com/offres/circuit-pedestre-le-sentier-des-peintres-cz1-crozant-fr-4073562/
  - title: Tourisme Creuse - Forteresse médiévale de Crozant
    url: https://www.tourisme-creuse.com/pays-dunois/decouvrir/sites-a-visiter/forteresse-medievale-de-crozant/
  - title: Office de tourisme de la Vallée de la Creuse - Musée Hôtel Lépinat
    url: https://www.destinationvalleedelacreuse.fr/offres/musees-et-centres-dinterpretation/musee-hotel-lepinat/
  - title: Tourisme Creuse - Petit train touristique de la Vallée des Peintres
    url: https://www.tourisme-creuse.com/pays-dunois/decouvrir/petit-train-touristique-de-la-vallee-des-peintres/
affiliate:
  enabled: true
  type: travel
  destination: Crozant
---
<!-- article-image-credit -->
*Photo: [Daniel Jolivet](https://commons.wikimedia.org/wiki/File:Crozant_(Creuse)._(17638984171).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Crozant, dans le nord de la Creuse, les ruines d'une forteresse dominent la rencontre de la Creuse et de la Sédelle. Les vallées boisées, les rochers et les reflets de l'eau ont inspiré des peintres comme Claude Monet et Armand Guillaumin. Aujourd'hui, ces paysages se découvrent en famille au fil d'une promenade, avec la possibilité de prolonger la sortie sur deux jours.

**À savoir avant de partir:** la forteresse est fermée pour travaux depuis le 1er septembre 2026. Sa réouverture est envisagée au printemps 2027, sans date confirmée. Les panoramas restent l'intérêt principal d'une visite pendant cette période, sous réserve des accès autorisés.

## Le sentier des peintres: une boucle de 4 km

<!-- article-image-body:01 -->

![La rivière Sédelle bordée de végétation à Crozant dans la Creuse](/images/articles/2026/11/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres-body-01.webp)

*Photo: [Peyot](https://commons.wikimedia.org/wiki/File:La_Sedelle_-_Crozant_(Creuse).JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le [sentier des peintres CZ1](https://www.tourisme-creuse.com/offres/circuit-pedestre-le-sentier-des-peintres-cz1-crozant-fr-4073562/) est une boucle de **4 km**, classée facile par l'office de tourisme, avec environ **60 m de dénivelé positif**. La fiche annonce **45 minutes de marche**; avec des enfants, prévoyez plutôt une heure et demie ou davantage pour profiter des arrêts.

Depuis Crozant, suivez le **balisage jaune marqué d'une palette de peintre**. Des panneaux présentent les artistes venus travailler dans la vallée. Téléchargez la fiche ou la trace du circuit avant de partir pour retrouver facilement l'itinéraire.

La promenade se prête à un petit jeu d'observation: choisir un panorama, comparer les couleurs de l'eau et des arbres, puis imaginer ce que chacun peindrait. Le paysage change avec la lumière, comme dans les tableaux qui ont fait connaître la vallée.

**Avec de jeunes enfants**, vous pouvez préférer un aller-retour plus court depuis le village plutôt que la boucle entière. Les chemins naturels peuvent être humides et glissants. Prévoyez des chaussures adaptées et ne comptez pas sur une poussette pour effectuer le circuit: son accessibilité n'est pas confirmée.

## La forteresse: des ruines à admirer de l'extérieur

Sur un éperon rocheux au-dessus de la confluence, les vestiges médiévaux offrent un décor impressionnant. Leur position permet aussi d'expliquer aux enfants pourquoi les fortifications étaient souvent bâties en hauteur, au-dessus des voies de passage.

La [page de la forteresse](https://www.tourisme-creuse.com/pays-dunois/decouvrir/sites-a-visiter/forteresse-medievale-de-crozant/) confirme la fermeture pour travaux depuis septembre 2026 et une réouverture envisagée au printemps 2027. Respectez les clôtures et les déviations éventuelles: les points de vue extérieurs ne donnent pas accès à l'enceinte. Le site intérieur est par ailleurs signalé comme inaccessible aux poussettes et aux personnes à mobilité réduite.

## Deux découvertes à garder pour la saison touristique

<!-- article-image-body:02 -->

![Tableau de la vallée de la Sédelle à Crozant peint par Armand Guillaumin en 1907](/images/articles/2026/11/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres-body-02.webp)

*Photo: [José Luiz](https://commons.wikimedia.org/wiki/File:%27The_Valley_of_the_Sedelle,_Crozant%27_(1907)_by_Armand_Guillaumin_-_Museo_Soumaya_-_Mexico_2024.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La Vallée des Peintres ne se limite pas aux paysages. À Crozant, le [musée Hôtel Lépinat](https://www.destinationvalleedelacreuse.fr/offres/musees-et-centres-dinterpretation/musee-hotel-lepinat/), au 5 rue Armand Guillaumin, raconte l'histoire des artistes qui ont fréquenté la région. **Sa saison 2026 s'est terminée le 11 novembre**. Consultez les prochaines dates d'ouverture avant de prévoir une visite.

Le [petit train touristique de la Vallée des Peintres](https://www.tourisme-creuse.com/pays-dunois/decouvrir/petit-train-touristique-de-la-vallee-des-peintres/) propose une balade commentée d'environ **une heure** au départ du bourg de Crozant. Sa saison 2026 allait du **1er avril au 2 novembre**. Il ne faut donc pas compter dessus pour une sortie hivernale; les dates de la prochaine saison restent à vérifier.

## Organiser une journée ou un week-end

**En une journée**, commencez par les vues sur la forteresse et le village, puis parcourez le sentier des peintres si les conditions le permettent. Gardez du temps pour les pauses et le déjeuner, sans chercher à multiplier les visites.

**Sur deux jours**, consacrez la première journée à Crozant et à la balade. Le lendemain, explorez les environs à votre rythme ou ajoutez le musée ou le petit train pendant leur période d'ouverture, après vérification des horaires.

En automne et en hiver, les sols peuvent être glissants et les visites intérieures saisonnières ne constituent pas un repli assuré. Vérifiez l'état du parcours et la météo avant de vous déplacer. Pour un enfant en poussette ou une personne ayant des difficultés à marcher, demandez conseil à l'office de tourisme sur les points de vue réellement accessibles.

## Où dormir pour profiter de la vallée ?

Pour passer une nuit à Crozant, le [Gîte l'escapade sur Booking.com](https://www.booking.com/hotel/fr/gite-l-escapade-crozant.fr.html) propose trois chambres, une cuisine et un parking. Pour une famille de quatre personnes, la [petite maison près de la Vallée des Peintres sur Abritel](https://www.abritel.fr/location-vacances/p2401111) est une autre piste, avec deux chambres et une cuisine. Vérifiez les caractéristiques, les tarifs et les disponibilités correspondant à vos dates avant de réserver.

Avant le départ, consultez une dernière fois la [fiche du sentier](https://www.tourisme-creuse.com/offres/circuit-pedestre-le-sentier-des-peintres-cz1-crozant-fr-4073562/) et les [informations sur les travaux de la forteresse](https://www.tourisme-creuse.com/pays-dunois/decouvrir/sites-a-visiter/forteresse-medievale-de-crozant/): les conditions d'accès peuvent évoluer.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/voyages/ou-dormir-a-angouleme-avec-des-enfants-pour-visiter-la-ville-a-pied/ | Où dormir à Angoulême avec des enfants pour visiter la ville à pied | voyages | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/voyages/week-end-au-lac-des-settons-ou-dormir-et-que-faire-avec-des-enfants/ | Week-end au lac des Settons: où dormir et que faire avec des enfants | voyages | Montsauche-les-Settons, Nièvre, Bourgogne-Franche-Comté
- /articles/cuisine/week-end-gourmand-a-felletin-en-famille-marche-specialites-creusoises-et-bonnes-adresses/ | Week-end gourmand à Felletin en famille: marché, spécialités creusoises et bonnes adresses | cuisine | Felletin, Creuse, Nouvelle-Aquitaine
- /articles/voyages/lyons-la-foret-avec-des-enfants-journee-ou-week-end-dans-le-village-et-la-foret/ | Lyons-la-Forêt avec des enfants: journée ou week-end dans le village et la forêt? | voyages | Lyons-la-Forêt, Eure, Normandie
- /articles/voyages/sarlat-sans-voiture-avec-des-enfants-est-ce-realiste-pour-un-week-end/ | Sarlat sans voiture avec des enfants: est-ce réaliste pour un week-end? | voyages | Sarlat-la-Canéda, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/week-end-a-belfort-sans-voiture-avec-des-enfants-ou-dormir-et-comment-s-organiser/ | Week-end à Belfort sans voiture avec des enfants: où dormir et comment s'organiser | voyages | Belfort, Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/voyages/crozant-en-famille-un-week-end-dans-la-vallee-des-peintres/ | Crozant en famille: un week-end dans la Vallée des Peintres | voyages | Crozant, Creuse, Nouvelle-Aquitaine
- /articles/sorties/cite-de-la-tapisserie-a-aubusson-en-famille-miyazaki-oeuvres-et-visite/ | Cité de la tapisserie à Aubusson en famille: Miyazaki, œuvres et visite | sorties | Aubusson, Creuse, Nouvelle-Aquitaine
- /articles/bons-plans/loups-de-chabrieres-en-famille-quel-pass-choisir-en-2026/ | Loups de Chabrières en famille: préparer la visite en 2026 | bons-plans | Sainte-Feyre, Creuse, Nouvelle-Aquitaine
- /articles/parentalite/trouver-un-mode-de-garde-a-gueret-a-quoi-sert-le-relais-petite-enfance/ | Trouver un mode de garde à Guéret: à quoi sert le Relais Petite Enfance? | parentalite | Guéret, Creuse, Nouvelle-Aquitaine
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/le-hameau-duboeuf-en-famille-collections-cinemas-et-spectacle-de-la-gare/ | Le Hameau Dubœuf en famille: collections, cinémas et spectacle de la Gare | voyages | Romanèche-Thorins, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/voyages/chateau-de-montsoreau-en-famille-entre-loire-et-art-contemporain/ | Château de Montsoreau en famille: entre Loire et art contemporain | voyages | Montsoreau, Maine-et-Loire, Pays de la Loire
- /articles/voyages/ilet-chancel-en-famille-kayak-iguanes-et-vestiges/ | Îlet Chancel en famille: kayak, iguanes et vestiges | voyages | Le Robert, Martinique, Martinique
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane
- /articles/voyages/domaine-de-dienne-en-famille-quel-hebergement-insolite-choisir/ | Domaine de Dienné en famille: quel hébergement insolite choisir? | voyages | Dienné, Vienne, Nouvelle-Aquitaine
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/visiter-le-theatre-antique-d-orange-en-famille/ | Visiter le Théâtre antique d’Orange en famille | voyages | Orange, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | Alligator Bay en famille: découvrir les reptiles et préparer sa visite | voyages | Beauvoir, Manche, Normandie
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
