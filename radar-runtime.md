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
title: "Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès"
subtitle: Place de Jaude du 27 novembre au 27 décembre, jours de fermeture et sorties avec les enfants
summary: Horaires et fermeture du 25 décembre, animations pour enfants, accès en tramway, gratuité et informations utiles pour les bébés au marché de Noël de Clermont-Ferrand 2026.
category: evenements
location:
  city: Clermont-Ferrand
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
image:
  src: /images/articles/2026/10/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces.webp
  alt: Place de Jaude illuminée pour Noël en 2018, vue depuis la grande roue à Clermont-Ferrand
sources:
  - title: Marché de Noël de Clermont-Ferrand - programme et animations 2026
    url: https://www.marche-noel-clermont.com/
  - title: Marché de Noël de Clermont-Ferrand - horaires et fermetures 2026
    url: https://www.marche-noel-clermont.com/les-horaires-douverture-du-marche-de-noel/
  - title: Marché de Noël de Clermont-Ferrand - calendrier des animations 2026
    url: https://www.marche-noel-clermont.com/animations/
  - title: Marché de Noël de Clermont-Ferrand - accès et transports
    url: https://www.marche-noel-clermont.com/comment-venir-au-marche-de-noel-de-clermont-ferrand/
  - title: Marché de Noël de Clermont-Ferrand - FAQ, gratuité et accessibilité
    url: https://www.marche-noel-clermont.com/faq/
eventEndsAt: 2026-12-27
reviewAt: 2026-11-20
topic:
  key: evenements|clermont-ferrand|marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces|2026
  keywords:
    - marché de Noël Clermont-Ferrand 2026
    - marché de Noël place de Jaude horaires
    - Noël Clermont-Ferrand enfants
    - animations marché de Noël Clermont-Ferrand 2026
slug: marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces
status: published
publishedAt: 2026-10-29T11:32:05.183Z
updatedAt: 2026-11-17T16:35:11.189Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Clermont-Ferrand
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/index.md
  targetSha: 3c36bc201e6d9aba528a55f40da0c5cebafffdbd
  targetUrl: /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/
  decision: Savoir s'il vaut encore la peine de venir ce week-end de clôture, samedi 26 ou dimanche 27 décembre, à quelle heure, et quelles animations restent réellement pour les enfants
  affiliationPotential: "Hébergement Booking.com existant à conserver et revérifier: CIT'HÔTEL LE DAV, 10 rue des Minimes, près de la place de Jaude; identité et adresse confirmées par repli web, fiche Booking.com, capacité familiale et lit bébé à reconfirmer avant de garder les affirmations actuelles"
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: search_potential
    basis: Page visible avec 244 impressions, 2 clics et une position moyenne de 8.459 sur sept jours; intention de recherche à examiner.
    peakStart: 2026-12-11
    peakEnd: 2026-12-17
    recentStart: 2026-12-18
    recentEnd: 2026-12-24
    peakImpressions: 97
    recentImpressions: 244
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - marché de Noël Clermont-Ferrand 2026
      - marché de Noël place de Jaude horaires
      - Noël Clermont-Ferrand enfants
      - animations marché de Noël Clermont-Ferrand 2026
---

## Mission retenue
Refresh de l'article du marché de Noël de Clermont-Ferrand 2026, place de Jaude, pour ses deux derniers jours: samedi 26 et dimanche 27 décembre 2026.

## Pourquoi cette mission
Les candidats en chute rapide examinés en premier n'ont pas montré de lacune indépendante vérifiée: accrobranche du Maïdo déjà actualisé le 9 décembre avec tarifs et horaires conformes aux sources, musée du chocolat de Fécamp publié le 7 décembre sans changement officiel, festival de l'illusion de Deauville sans nouveauté sur la date du 28 mars 2027 ni les tarifs, bonus réparation de l'Hérault sans nouveau barème officiel. Le marché de Clermont-Ferrand est en revanche visible en recherche sur les horaires, et son article, actualisé le 17 novembre, met encore en avant l'ouverture du 27 novembre, la fermeture du 25 décembre et une liste d'animations presque toutes passées. Le lecteur qui arrive maintenant a besoin de la réponse inverse: ce qui reste ce week-end, et ce qui n'a plus lieu.

## Décision du lecteur
Choisir entre samedi 26 et dimanche 27 décembre, ou renoncer, en sachant les horaires exacts de chaque jour, la seule animation restante annoncée et l'absence de séance photo avec le Père Noël au calendrier officiel pour ces deux jours.

## Faits à traiter
- Mettre en tête les deux derniers jours, vérifiés le 26 décembre sur le site de l'organisateur: samedi 26 décembre de 10 h 30 à 22 h, dimanche 27 décembre de 10 h 30 à 20 h, place de Jaude, entrée libre.
- Seule animation restante au calendrier officiel: fanfare Ktipietok Orkestar le dimanche 27 décembre de 16 h à 19 h. Le samedi 26, aucune animation datée n'est listée.
- Corriger le passage sur le Père Noël: le calendrier officiel liste des séances photo jusqu'au mercredi 23 décembre de 15 h 30 à 18 h 30, et aucune séance les 26 et 27 décembre. Ne pas promettre de rencontre ce week-end.
- Retirer ou réduire fortement la liste des animations passées (27 novembre au 23 décembre) pour ne pas faire croire qu'elles restent à venir; conserver seulement ce qui aide encore la visite.
- Préserver ce qui reste vrai et utile: tramway A arrêt Jaude, parcs relais Les Pistes et Henri Dunant, parkings Cathédrale, Saint-Pierre et Vercingétorix payants, accessibilité annoncée aux personnes à mobilité réduite avec affluence possible en poussette, goûter sur place, équipements bébé non confirmés donc solution autonome à prévoir, gratuité de l'entrée et des animations annoncées sans étendre cette gratuité à la grande roue, aux achats ni à la restauration.
- Adapter le titre, le sous-titre et le résumé au week-end de clôture sans changer l'URL; ne pas présenter le marché comme encore ouvert après le 27 décembre.

## Sources de départ
- Organisateur, horaires: https://www.marche-noel-clermont.com/les-horaires-douverture-du-marche-de-noel/
- Organisateur, calendrier des animations: https://www.marche-noel-clermont.com/animations/
- Ville de Clermont-Ferrand, marché de Noël: https://clermont-ferrand.fr/agenda/marche-de-noel
- Organisateur, accès et FAQ, déjà en sources de l'article: https://www.marche-noel-clermont.com/comment-venir-au-marche-de-noel-de-clermont-ferrand/ et https://www.marche-noel-clermont.com/faq/

## Affiliation
Conserver l'hébergement existant près de la place de Jaude, le CIT'HÔTEL LE DAV au 10 rue des Minimes, rue piétonne: identité et adresse confirmées par repli web sur le site de l'hôtel et l'annuaire de l'office de tourisme. Revérifier la fiche Booking.com exacte par le repli prévu au runtime, notamment les chambres familiales et le lit bébé annoncé gratuit jusqu'à 2 ans dans l'article actuel, point que les résultats web ne confirment pas tous. Si ce point reste ambigu, garder une formulation conditionnelle invitant à vérifier capacité, couchages, prix et annulation à la réservation, sans supprimer l'hébergement pour un simple refus d'accès direct. Aucun lien de réservation officiel concurrent dans le corps.

## Continuations internes
- Garder le renvoi existant vers le guide Clermont-Ferrand en famille pour prolonger le séjour, et celui vers le puy de Dôme en famille en vérifiant les horaires d'hiver.
- L'Aventure Michelin à Clermont-Ferrand peut servir de repli en intérieur le dimanche, sans la redévelopper ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/index.md

---
title: "Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès"
subtitle: Place de Jaude du 27 novembre au 27 décembre, jours de fermeture et sorties avec les enfants
summary: Horaires et fermeture du 25 décembre, animations pour enfants, accès en tramway, gratuité et informations utiles pour les bébés au marché de Noël de Clermont-Ferrand 2026.
category: evenements
location:
  city: Clermont-Ferrand
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
image:
  src: /images/articles/2026/10/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces.webp
  alt: Place de Jaude illuminée pour Noël en 2018, vue depuis la grande roue à Clermont-Ferrand
sources:
  - title: Marché de Noël de Clermont-Ferrand - programme et animations 2026
    url: https://www.marche-noel-clermont.com/
  - title: Marché de Noël de Clermont-Ferrand - horaires et fermetures 2026
    url: https://www.marche-noel-clermont.com/les-horaires-douverture-du-marche-de-noel/
  - title: Marché de Noël de Clermont-Ferrand - calendrier des animations 2026
    url: https://www.marche-noel-clermont.com/animations/
  - title: Marché de Noël de Clermont-Ferrand - accès et transports
    url: https://www.marche-noel-clermont.com/comment-venir-au-marche-de-noel-de-clermont-ferrand/
  - title: Marché de Noël de Clermont-Ferrand - FAQ, gratuité et accessibilité
    url: https://www.marche-noel-clermont.com/faq/
eventEndsAt: 2026-12-27
reviewAt: 2026-11-20
topic:
  key: evenements|clermont-ferrand|marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces|2026
  keywords:
    - marché de Noël Clermont-Ferrand 2026
    - marché de Noël place de Jaude horaires
    - Noël Clermont-Ferrand enfants
    - animations marché de Noël Clermont-Ferrand 2026
slug: marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces
status: published
publishedAt: 2026-10-29T11:32:05.183Z
updatedAt: 2026-11-17T16:35:11.189Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Clermont-Ferrand
---

<!-- article-image-credit -->
*Photo: [Florian Pépellin](https://commons.wikimedia.org/wiki/File:Place_de_Jaude_de_Clermont-Ferrand_illumin%C3%A9e_vue_de_la_Grande_Roue_(2018)_1.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Le **marché de Noël de Clermont-Ferrand 2026** se tient **place de Jaude du vendredi 27 novembre au dimanche 27 décembre**. L'entrée et les animations annoncées sont gratuites. **Le vendredi 27 novembre, l'ouverture exceptionnelle est fixée de 17 h à 22 h**. Voici les horaires, les rendez-vous familiaux et les accès utiles pour préparer la visite.

## Dates et horaires: quand venir ?

Selon [l'organisateur](https://www.marche-noel-clermont.com/les-horaires-douverture-du-marche-de-noel/), les horaires sont les suivants:

- **Vendredi 27 novembre, ouverture:** 17 h à 22 h.
- **Lundi:** 14 h à 20 h.
- **Mardi, mercredi, jeudi et dimanche:** 10 h 30 à 20 h.
- **Vendredi et samedi:** 10 h 30 à 22 h.
- **Jeudi 24 décembre:** fermeture anticipée à **17 h**.
- **Vendredi 25 décembre:** **fermé toute la journée**.

Avec de jeunes enfants, une visite en journée peut être plus confortable que le soir; la fin d'après-midi permet aussi de voir les lumières. **Une à deux heures** peuvent suffire pour parcourir les chalets et prendre un goûter, hors animation particulière.

## Animations pour enfants annoncées en 2026

<!-- article-image-body:01 -->

![Chalets du marché de Noël de Clermont-Ferrand et cathédrale illuminés en 2018](/images/articles/2026/10/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces-body-01.webp)

*Photo: [Florian Pépellin](https://commons.wikimedia.org/wiki/File:March%C3%A9_de_No%C3%ABl_et_cath%C3%A9drale_de_Clermont-Ferrand_de_nuit_(2018).JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le [calendrier officiel des animations](https://www.marche-noel-clermont.com/animations/) annonce notamment:

- **Vendredi 27 novembre:** parade de Noël (horaire non précisé) et collecte de jouets pour les Restos du Cœur de 17 h à 22 h. La collecte continue **samedi 28** de 10 h 30 à 22 h et **dimanche 29** de 10 h 30 à 20 h.
- **Mercredi 9 décembre:** distribution de papier cadeau avec Scoopy de 14 h à 18 h et jeux géants en bois de 14 h 30 à 17 h 30.
- **Samedi 12 décembre:** distribution de papier cadeau avec Scoopy de 14 h à 18 h.
- **Mercredi 16 décembre:** maquillage pour enfants de 14 h 30 à 17 h 30 et concert de cuivres du Conservatoire Emmanuel Chabrier de 15 h 15 à 15 h 45.
- **Vendredi 18 décembre:** soirée « Mascotte Party » de 18 h 30 à 22 h.
- **Mercredi 23 décembre:** jeux géants en bois de 14 h 30 à 17 h 30.
- **Dimanche 27 décembre:** fanfare Ktipietok Orkestar de 16 h à 19 h.

Autour du sapin et de la grande roue, les chalets proposent artisanat, cadeaux et spécialités gourmandes. **L'accès au marché et la participation aux animations annoncées sont gratuits**, mais les tours de grande roue, les achats et la restauration ne sont pas annoncés gratuits; leurs tarifs ne sont pas établis par cette programmation.

Le **Père Noël** est évoqué sur le site, mais les horaires détaillés de rencontre proviennent d'une page ancienne. Ne les considérez pas comme confirmés pour 2026; si la rencontre motive la sortie, consultez le programme actualisé peu avant votre visite.

## Accès, poussette et stationnement place de Jaude

<!-- article-image-body:02 -->

![Rame de tramway sur la place de Jaude à Clermont-Ferrand en 2007](/images/articles/2026/10/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces-body-02.webp)

*Photo: [Fabien1309](https://commons.wikimedia.org/wiki/File:Clermont-tram-place-de-jaude.jpg) - [CC BY-SA 2.0 fr](https://creativecommons.org/licenses/by-sa/2.0/fr/deed.en/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le plus direct en transports est le **tramway A, arrêt Jaude**. En voiture, l'organisateur mentionne les parcs relais **Les Pistes** et **Henri Dunant**, puis le tramway, ainsi que les parkings centraux **Cathédrale, Saint-Pierre et Vercingétorix**. Le stationnement automobile est payant. Pour les correspondances et perturbations, consultez [T2C](https://www.t2c.fr/).

Le marché est annoncé **accessible aux personnes à mobilité réduite**. Avec une poussette, la circulation entre les chalets peut néanmoins être moins confortable en période d'affluence.

## Goûter et besoins des bébés

Les stands proposent des plats salés, dont des spécialités auvergnates, ainsi que crêpes, gaufres et autres gourmandises.

**Toilettes, table à langer, micro-ondes, chauffe-biberon et espace bébé:** leur disponibilité précise pour 2026 n'est pas confirmée. Prévoyez le nécessaire de change et une solution autonome pour le repas ou le biberon. Un porte-bébé peut compléter la poussette en cas d'affluence. La visite étant en extérieur, prévoyez des vêtements chauds et de quoi vous protéger de la pluie.

## Passer une nuit à Clermont-Ferrand

Pour prolonger la visite, le [CIT'HÔTEL LE DAV sur Booking.com](https://www.booking.com/hotel/fr/dav-39-jaude.html), au **10 rue des Minimes**, est situé à environ **120 mètres de la place de Jaude**. Il propose des chambres familiales; les **lits bébé sont gratuits sur demande jusqu'à 2 ans**, selon le type de chambre et la disponibilité. Vérifiez la capacité et les couchages en indiquant l'âge de chaque enfant, ainsi que le tarif et les conditions d'annulation pour vos dates. L'hôtel se trouve dans une **rue piétonne inaccessible directement en voiture**.

Pour organiser un séjour plus long, consultez [Clermont-Ferrand en famille](/destinations/auvergne-rhone-alpes/puy-de-dome/clermont-ferrand/). Une deuxième journée peut aussi être consacrée au [puy de Dôme en famille: train ou randonnée ?](/articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/), en vérifiant les horaires d'hiver et les conditions météorologiques.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Reims 2026 en famille: horaires, grande roue et animations | evenements | Reims, Marne, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026 en famille: horaires, animations et accès | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/location-de-voiture-a-clermont-ferrand-avec-des-enfants-quoi-verifier-avant-de-reserver/ | Location de voiture à Clermont-Ferrand avec des enfants: quoi vérifier avant de réserver | vie-pratique | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/radon-a-clermont-ferrand-comment-reduire-l-exposition-dans-son-logement/ | Radon à Clermont-Ferrand: comment réduire l'exposition dans son logement | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-puy-de-dome-le-conseil-gratuit-a-appeler-avant-de-signer-un-devis/ | Rénover sa maison dans le Puy-de-Dôme: le conseil gratuit à appeler avant de signer un devis | maison | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/super-besse-en-famille-premiers-skis-et-activites-sans-ski-en-hiver-2026-2027/ | Super-Besse en famille: premiers skis et activités sans ski en hiver 2026-2027 | voyages | Besse-et-Saint-Anastaise, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/ | Puy de Dôme en famille: train, randonnée ou les deux? | sorties | Orcines, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/mont-dore-en-famille-telepherique-funiculaire-et-bons-billets-en-2026/ | Mont-Dore en famille cet hiver: téléphérique du Sancy ouvert, funiculaire fermé | bons-plans | Mont-Dore, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-fourme-d-ambert-visite-libre-ou-guidee-avec-des-enfants/ | Maison de la Fourme d'Ambert: visite libre ou guidée avec des enfants? | cuisine | Ambert, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-12-24T08:23:34.448Z
- refresh | /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | 2026-12-21T23:23:31.359Z
- refresh | /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | 2026-12-19T14:27:42.399Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z
- refresh | /articles/evenements/marche-de-noel-de-reims-2026-en-famille-horaires-animations-et-acces/ | 2026-12-01T21:35:21.104Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
