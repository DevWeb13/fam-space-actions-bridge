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
title: "Noël à Bayeux 2026 en famille: marché et Galopades"
subtitle: "Courses enfants gratuites, marche familiale et marché du 11 au 23 décembre: horaires, inscriptions et conseils"
summary: "Marché de Noël à Bayeux du 11 au 23 décembre 2026 et Galopades le 18: parcours selon l'année de naissance, tarifs, inscriptions, retrait des dossards et conseils avec des enfants."
category: evenements
location:
  city: Bayeux
  department: Calvados
  region: Normandie
image:
  src: /images/articles/2026/10/noel-a-bayeux-2026-en-famille-marche-ou-galopades.webp
  alt: Arbre de la Liberté sur la place de la Liberté à Bayeux, photographié hors période de Noël
sources:
  - title: Ville de Bayeux - Un Noël à Bayeux 2026
    url: https://www.bayeux.fr/fr/un-noel-bayeux
  - title: Ville de Bayeux - Marché de Noël 2026
    url: https://www.bayeux.fr/fr/marche-de-noel
  - title: Normandie Course à Pied - Les Galopades de Noël 2026
    url: https://www.normandiecourseapied.com/course/les-galopades-de-noel-2026
  - title: Normandie Tourisme - Marché de Noël de Bayeux 2026
    url: https://www.normandie-tourisme.fr/agenda/marche-de-noel-de-bayeux/
  - title: Normandie Tourisme - Arrivée du Père Noël le 11 décembre
    url: https://www.normandie-tourisme.fr/agenda/petits-et-grands-plongez-dans-la-magie-de-noel-et-venez-accueillir-le-pere-noel/
eventEndsAt: 2026-12-23
reviewAt: 2026-12-04
topic:
  key: evenements|bayeux|noel-a-bayeux-2026-en-famille-marche-ou-galopades|2026
  keywords:
    - Noël Bayeux 2026
    - marché de Noël Bayeux 2026
    - Galopades de Noël Bayeux 2026
slug: noel-a-bayeux-2026-en-famille-marche-ou-galopades
status: published
publishedAt: 2026-10-30T15:36:05.268Z
updatedAt: 2026-11-14T12:29:40.391Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Bayeux
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-a-bayeux-2026-en-famille-marche-ou-galopades/index.md
  targetSha: 608c61d2e6bf60ab78b12f5b0a01bd3ec990cf0b
  targetUrl: /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/
  decision: Choisir le jour et le créneau du marché selon les animations adaptées aux enfants, ou combiner le marché et les Galopades du 18 décembre sans manquer les départs.
  affiliationPotential: Conserver l'hébergement Booking.com existant pour un séjour à Bayeux; contrôle direct limité par le CAPTCHA, ne pas annoncer de disponibilité ni de prix.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: uncertain
    basis: "Visibilité récente : 84 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-01
    peakEnd: 2026-11-03
    recentStart: 2026-11-25
    recentEnd: 2026-11-27
    peakImpressions: 84
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - marche de noel bayeux 2026
      - galopades bayeux 2026
---

## Mission retenue
Actualiser Noël à Bayeux 2026, marché et Galopades.

## Pourquoi cette mission
Premier candidat rapidDrop du snapshot. La cause de la baisse reste inconnue, mais la lecture intégrale de master révèle une lacune indépendante: le programme et les horaires du marché y sont encore annoncés comme inconnus alors que la Ville a publié des informations précises.

## Décision du lecteur
Choisir entre ouverture festive le 11, animations du mercredi 16, Galopades le 18 et visite plus simple des chalets, selon l'âge des enfants et les contraintes de déplacement.

## Faits à traiter
- Horaires du marché selon le dossier municipal 2026: 11 et 18 décembre 16h-21h; 12 et 19 14h-21h; 13 et 20 14h-20h; 14 au 17 16h-20h; 21 et 22 14h-20h; 23 14h-21h. Vérifier toute publication plus récente.
- Programme municipal: mini-ferme, chalet du Père Noël et lettres jusqu'au 21; spectacle d'ouverture le 11 à 18h30; ateliers couronne gratuits sur inscription le 16 (duo dès 6 ans, solo dès 10 ans); contes dès 4 ans à 15h et 16h30 au MAHB, gratuits sur inscription au 02 31 92 14 21. Vérifier les créneaux et ne pas promettre de places.
- Ajouter les restrictions municipales 2026 des rues Saint-Malo et Saint-Martin les 12, 13, 19 et 20 décembre, la fermeture de Lambert Leforestier autour des horaires du marché et les parkings gratuits le dimanche; ne pas extrapoler aux Galopades.
- Préserver les cinq épreuves, années de naissance, tarifs, inscriptions, retrait des dossards, accessibilité et conseils bébé déjà utiles. La fiche municipale 2026 sur mairie-bayeux.fr confirme les départs; la fiche bayeux.fr peut encore afficher 2025. Préserver les images et crédits.

## Sources de départ
- https://www.bayeux.fr/fr/marche-de-noel
- https://www.bayeux.fr/sites/default/files/media/dossier_candidature_-_marche_de_noel_bayeux_-_commercants.pdf
- https://www.bayeux.fr/fr/un-noel-bayeux
- https://www.mairie-bayeux.fr/fr/les-galopades-de-noel
- Sources organisateur existantes pour les inscriptions et dossards, à conserver si toujours valides.

## Affiliation
Conserver le lien Booking.com du Novotel Bayeux existant; la page partenaire présente un contrôle anti-robot lors de cette vérification. Pas de nouvelle offre de billetterie non vérifiée.

## Continuations internes
Conserver le renvoi au guide Bayeux en famille pour le séjour et les musées; ne pas redévelopper ce guide. Aucun conflit avec les travaux Publication/Destination décrits.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-a-bayeux-2026-en-famille-marche-ou-galopades/index.md

---
title: "Noël à Bayeux 2026 en famille: marché et Galopades"
subtitle: "Courses enfants gratuites, marche familiale et marché du 11 au 23 décembre: horaires, inscriptions et conseils"
summary: "Marché de Noël à Bayeux du 11 au 23 décembre 2026 et Galopades le 18: parcours selon l'année de naissance, tarifs, inscriptions, retrait des dossards et conseils avec des enfants."
category: evenements
location:
  city: Bayeux
  department: Calvados
  region: Normandie
image:
  src: /images/articles/2026/10/noel-a-bayeux-2026-en-famille-marche-ou-galopades.webp
  alt: Arbre de la Liberté sur la place de la Liberté à Bayeux, photographié hors période de Noël
sources:
  - title: Ville de Bayeux - Un Noël à Bayeux 2026
    url: https://www.bayeux.fr/fr/un-noel-bayeux
  - title: Ville de Bayeux - Marché de Noël 2026
    url: https://www.bayeux.fr/fr/marche-de-noel
  - title: Normandie Course à Pied - Les Galopades de Noël 2026
    url: https://www.normandiecourseapied.com/course/les-galopades-de-noel-2026
  - title: Normandie Tourisme - Marché de Noël de Bayeux 2026
    url: https://www.normandie-tourisme.fr/agenda/marche-de-noel-de-bayeux/
  - title: Normandie Tourisme - Arrivée du Père Noël le 11 décembre
    url: https://www.normandie-tourisme.fr/agenda/petits-et-grands-plongez-dans-la-magie-de-noel-et-venez-accueillir-le-pere-noel/
eventEndsAt: 2026-12-23
reviewAt: 2026-12-04
topic:
  key: evenements|bayeux|noel-a-bayeux-2026-en-famille-marche-ou-galopades|2026
  keywords:
    - Noël Bayeux 2026
    - marché de Noël Bayeux 2026
    - Galopades de Noël Bayeux 2026
slug: noel-a-bayeux-2026-en-famille-marche-ou-galopades
status: published
publishedAt: 2026-10-30T15:36:05.268Z
updatedAt: 2026-11-14T12:29:40.391Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Bayeux
---

<!-- article-image-credit -->
*Photo: [Kev22](https://commons.wikimedia.org/wiki/File:Bayeux_-_Arbre_de_la_libert%C3%A9_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Bayeux, le **marché de Noël se tient du 11 au 23 décembre 2026**, place de la Liberté. Pour associer les chalets à une fête sportive, choisissez le **vendredi 18 décembre**: les Galopades proposent une marche ouverte à tous, trois courses gratuites pour les enfants et un 5 km pour les plus grands. Les départs et les conditions d'inscription sont désormais annoncés.

## Le marché de Noël: chalets et animations

Les chalets s'installent **place de la Liberté, sous l'arbre de la Liberté illuminé**, au cœur de Bayeux. La Ville annonce **plus de 40 exposants**, artisans d'art et producteurs locaux. Le programme complet et les horaires quotidiens du marché restent à confirmer auprès de la Ville de Bayeux: ne prévoyez pas une animation ou un manège à une heure précise sans nouvelle confirmation.

Une animation familiale est toutefois déjà annoncée pour **le vendredi 11 décembre à 18 h 30**: l'arrivée du Père Noël sur la place de la Liberté, avec une déambulation féerique, selon [Normandie Tourisme](https://www.normandie-tourisme.fr/agenda/petits-et-grands-plongez-dans-la-magie-de-noel-et-venez-accueillir-le-pere-noel/).

## Galopades du vendredi 18 décembre: quelle épreuve choisir?

Les Galopades sont une fête familiale **sans classement officiel ni chronométrage**, organisée au départ de la **place de la Mairie**. Les parcours annoncés par l'organisateur pour 2026 sont les suivants:

- **18 h 30, marche de 2,5 km**: ouverte à tous, **5 €**.
- **19 h, Lutins, 800 m**: enfants nés en **2018, 2019 ou 2020**, **gratuit**.
- **19 h 15, Elfes, 1,4 km**: enfants nés en **2016 ou 2017**, **gratuit**.
- **19 h 40, Rennes, 2 km**: enfants nés de **2012 à 2015**, **gratuit**.
- **20 h, Galopades, 5 km**: coureurs nés en **2011 ou avant**, **5 €**.

Pour inscrire un enfant, vérifiez son **année de naissance**, et non simplement son âge le jour de l'événement. Une famille avec deux enfants dans des catégories différentes devra prévoir deux départs distincts. Pour assister à la fête sans courir, rendez-vous dans le secteur du départ; les parcours exacts et les zones réservées aux spectateurs restent à vérifier avant le 18 décembre.

Les épreuves sont annoncées accessibles aux participants en situation de handicap, notamment en fauteuil ou en joëlette. L'organisateur indique reverser **2 € par inscription adulte** au Comité départemental handisport du Calvados.

### Inscription et retrait des dossards

L'inscription est proposée **en ligne jusqu'au 17 décembre 2026 à 23 h 59**, ou **sur place au village départ jusqu'à 30 minutes avant chaque épreuve**, selon la fiche de l'organisateur. Vérifiez les conditions actualisées et inscrivez les enfants à l'avance si possible.

Le retrait des dossards est prévu **mercredi 16 décembre de 14 h à 20 h au stade Henry-Jeanne**, ou le **18 décembre place de la Mairie jusqu'à 30 minutes avant le départ**. Une **pièce d'identité** est demandée et **le retrait par un tiers n'est pas autorisé**. Anticipez donc le temps nécessaire avant la course, particulièrement avec plusieurs enfants.

L'organisateur annonce des toilettes, un vestiaire, des secours, une buvette et de la restauration au village de départ. Pour les inscriptions et les éventuelles modifications de dernière minute, consultez les informations de l'organisateur, référencées dans les sources en bas de page.

## Venir avec un bébé ou une poussette

<!-- article-image-body:01 -->

![Rue Saint-Jean dans le centre historique de Bayeux, photographiée hors période de Noël](/images/articles/2026/10/noel-a-bayeux-2026-en-famille-marche-ou-galopades-body-01.webp)

*Photo: [Zairon](https://commons.wikimedia.org/wiki/File:Bayeux_Rue_Saint-Jean.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les **pavés du centre historique** et la foule peuvent compliquer les déplacements en poussette, particulièrement le soir des Galopades. Un **porte-bébé** peut être plus pratique pour un tout-petit. Prévoyez des vêtements chauds et de quoi attendre entre les départs.

Pour le **repas ou le biberon**, emportez le nécessaire: les informations publiées ne confirment pas la présence d'une **table à langer**, d'un **micro-ondes** ou d'un espace bébé dédié. La restauration annoncée au village départ ne garantit pas ces équipements.

**En voiture le 18 décembre**, vérifiez les restrictions de circulation et de stationnement propres à l'édition 2026. Les fermetures de rues encore visibles sur certaines pages municipales concernent **2025** et ne constituent pas un plan valable pour 2026.

## Prolonger la sortie à Bayeux

<!-- article-image-body:02 -->

![Chevet de la cathédrale Notre-Dame de Bayeux, photographié depuis l'extérieur](/images/articles/2026/10/noel-a-bayeux-2026-en-famille-marche-ou-galopades-body-02.webp)

*Photo: [James Woolley](https://commons.wikimedia.org/wiki/File:Bayeux_Cathedral.jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Pour rester une nuit et découvrir Bayeux le lendemain, le [Novotel Bayeux sur Booking.com](https://www.booking.com/hotel/fr/novotel.html) est une possibilité d'hébergement à examiner selon le nombre et l'âge des enfants. Vérifiez les couchages, le prix et les disponibilités à vos dates.

Pour préparer une seconde journée autour de la cathédrale, du centre ancien ou des musées, consultez notre guide [Bayeux en famille: 1 ou 2 jours et quel budget prévoir](https://www.fam-space.fr/articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/voyages/bayeux-en-famille-1-ou-2-jours-et-quel-budget-prevoir/ | Bayeux en famille: 1 ou 2 jours et quel budget prévoir | voyages | Bayeux, Calvados, Normandie
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-cusset-2026-en-famille-quel-jour-choisir/ | Marché de Noël de Cusset 2026 en famille: quel jour choisir? | evenements | Cusset, Allier, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | Noël à Bayeux 2026 en famille: marché et Galopades | evenements | Bayeux, Calvados, Normandie
- /articles/voyages/honfleur-en-famille-hors-saison-que-faire-le-temps-d-un-week-end/ | Honfleur en famille hors saison: que faire le temps d'un week-end ? | voyages | Honfleur, Calvados, Normandie
- /articles/sorties/paleospace-de-villers-sur-mer-en-famille-fossiles-planetarium-et-visites/ | Paléospace de Villers-sur-Mer en famille: fossiles, planétarium et visites | sorties | Villers-sur-Mer, Calvados, Normandie
- /articles/bons-plans/visiter-falaise-en-famille-a-petit-prix-quel-pass-choisir/ | Visiter Falaise en famille à petit prix: quel pass choisir ? | bons-plans | Falaise, Calvados, Normandie
- /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | Ferry Ouistreham-Portsmouth en famille: préparer le départ et la traversée | vie-pratique | Ouistreham, Calvados, Normandie
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/cuisine/ateliers-cuisine-a-caen-avec-des-enfants-quelle-formule-choisir/ | Bien Dans Son Assiette à Caen: quel atelier cuisine choisir avec un enfant ? | cuisine | Caen, Calvados, Normandie
- /articles/maison/decheteries-de-caen-la-mer-qr-code-ou-plaque-obligatoires-depuis-septembre-2026/ | Déchèteries de Caen la mer: QR code ou plaque obligatoires depuis septembre 2026 | maison | Caen, Calvados, Normandie
- /articles/vie-pratique/quel-ticket-twisto-choisir-a-caen-avec-des-enfants/ | Quel ticket Twisto choisir à Caen avec des enfants? | vie-pratique | Caen, Calvados, Normandie
- /articles/activites/festyland-avec-de-jeunes-enfants-quelles-attractions-selon-leur-taille/ | Festyland avec de jeunes enfants: quelles attractions selon leur taille? | activites | Carpiquet, Calvados, Normandie
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est

### Historique Radar lié

- refresh | /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | 2026-11-07T07:35:04.984Z
- refresh | /articles/vie-pratique/ferry-ouistreham-portsmouth-en-famille-preparer-le-depart-et-la-traversee/ | 2026-11-23T04:33:14.996Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-10-30T15:36:05.374Z
- refresh | /articles/evenements/noel-a-bayeux-2026-en-famille-marche-ou-galopades/ | 2026-11-14T12:29:40.480Z
- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
