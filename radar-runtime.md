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
title: "Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski"
subtitle: Choisir ses forfaits, son logement et ses activités pour profiter du Haut-Giffre
summary: "Préparez vos vacances à Samoëns avec les enfants: forfaits débutants, luge, patinoire, accès aux pistes et conseils pour maîtriser votre budget."
slug: samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski
status: published
publishedAt: 2026-11-26T14:00:03+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Samoëns
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|samoens|samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski|2026
  keywords:
    - Samoëns en famille
    - ski débutant Samoëns
    - vacances neige Haute-Savoie
image:
  src: /images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski.webp
  alt: Pistes enneigées et panorama vers Samoëns depuis les pentes de la Tête des Saix
sources:
  - title: "Grand Massif: calendrier d'ouverture"
    url: https://www.grand-massif.com/ouverture-domaine/
  - title: "Office de tourisme: secteur débutants"
    url: https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/
  - title: "Office de tourisme: forfaits de ski"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/
  - title: "Office de tourisme: patinoire"
    url: https://www.samoens.com/equipement/patinoire-de-samoens/
  - title: "Office de tourisme: pistes de luge"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/
  - title: "Office de tourisme: navettes hivernales"
    url: https://www.samoens.com/commerce-service/arret-de-navette-hivernale-cinema/
  - title: "Office de tourisme: préparer son séjour hivernal"
    url: https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/
affiliate:
  enabled: true
  type: travel
  destination: Samoëns
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/index.md
  targetSha: d25249e92196cc0fd1dfbea4868456c9e18f6ef6
  targetUrl: /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/
  decision: Choisir les dates, les remontées, le forfait et les transports adaptés à un premier séjour familial à Samoëns, notamment pendant la préouverture du 12 au 18 décembre 2026.
  affiliationPotential: Conserver l'hébergement Booking.com déjà cité à Samoëns si son adéquation aux familles est confirmée; aucune billetterie partenaire précise vérifiée pour les remontées, ne pas forcer de lien commercial.
  gsc:
    retrievedAt: 2026-12-12T07:29:17.554Z
    dataThrough: 2026-12-09
    signal: needs_query_check
    basis: "Visibilité récente : 23 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-07
    recentEnd: 2026-12-09
    peakImpressions: 23
    recentImpressions: 4
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Samoëns en famille
      - ski débutant Samoëns
      - vacances neige Haute-Savoie
---

## Mission retenue
Actualiser le guide « Samoëns en famille cet hiver » pour distinguer la préouverture du domaine skiable, les forfaits de début de saison et les navettes disponibles avant le démarrage du secteur débutants en période habituelle.

## Pourquoi cette mission
Le snapshot GSC signale une baisse d'impressions, sans diagnostic par requêtes ni preuve de problème de classement. L'amélioration est indépendante: l'article suggère que les navettes ne sont pas assurées avant le 21 décembre et ne détaille pas les possibilités du 12 au 18 décembre. L'exploitant et l'autorité organisatrice annoncent pourtant l'ouverture de Samoëns dès le 12 décembre et un service anticipé de deux lignes. Ces distinctions changent le choix des dates, des transports et du budget, au début même de la saison.

## Décision du lecteur
Savoir si la famille peut venir entre le 12 et le 18 décembre, quelles remontées fonctionnent et quel titre acheter, ou s'il vaut mieux attendre le 19 décembre pour l'offre complète d'apprentissage; réserver un logement desservi par une navette réellement active.

## Faits à traiter
- Séparer **préouverture Samoëns 12-18 décembre 2026** et **secteur/forfaits débutants réguliers annoncés du 19 décembre 2026 au 11 avril 2027**. Pour le 12-18, le Grand Massif annonce Grand Massif Express, Demoiselles, Pendants, Château et tapis de l'Oratoire notamment, sous réserve d'ouverture réelle des pistes; ne pas promettre l'intégralité du domaine.
- Préciser le tarif « Premières Neiges » du 12 au 18 décembre: journée 58,50 € pour 15-74 ans et 46,80 € pour 8-14 ans (4 h: 52,60 € et 42,10 €), selon le communiqué de l'exploitant. Ne pas confondre ces billets et les tarifs débutants du 19 décembre au 11 avril déjà cités. Vérifier les conditions du forfait des moins de 8 ans et la Skicard avant publication.
- Corriger le passage sur les navettes: préouverture gratuite les **12-18 décembre** sur les lignes **jaune et bleue** seulement, selon la Communauté de communes des Montagnes du Giffre et l'office de tourisme. Pour tout autre itinéraire, vérifier les horaires de la saison et la desserte réelle de l'hébergement. La fiche générique d'arrêt annonçant le 21 décembre ne doit pas annuler cette information datée.
- Préserver les tarifs comparés du 19 décembre au 11 avril après vérification, les idées de luge et patinoire, les coûts distincts (cours, matériel, transport, Skicard), le conseil d'achat du forfait demandé par l'école de ski et le logement déjà cité. Conserver les précautions météo, horaires et sécurité routière.
- Éviter les annonces non pérennes présentées comme des règles annuelles: les horaires et le service de préouverture sont datés de 2026. Vérifier les sources institutionnelles contradictoires et donner priorité au calendrier spécifique de l'exploitant et aux avis de navettes de la collectivité.

## Sources de départ
- Exploitant Grand Massif, calendrier, remontées et tarifs de préouverture 2026-2027: https://www.grand-massif.com/ouverture-domaine/
- Communauté de communes Montagnes du Giffre, navettes du 12 au 18 décembre: https://www.montagnesdugiffre.fr/flash_infos/navettes-du-giffre-hiver-2026-2027/
- Office de tourisme de Samoëns, horaires de bus et navettes: https://www.samoens.com/telechargements/horaires-de-bus-et-navettes/
- Office de tourisme de Samoëns, tarifs ordinaires et forfaits débutants: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/

## Affiliation
Le lien Booking.com vers la résidence Saskya figure déjà dans le guide et correspond à un éventuel séjour. Vérifier ses équipements et sa proximité d'une ligne effective, sans inventer d'offre de forfait partenaire ni ajouter des liens d'hébergement concurrents inutiles.

## Continuations internes
- Laisser le guide Destination Haute-Savoie traiter les autres secteurs du département: garder cet article centré sur les choix pratiques à Samoëns.
- Orienter vers les horaires actualisés des navettes et l'état d'ouverture des remontées plutôt que reproduire un programme horaire susceptible de changer quotidiennement.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/index.md

---
title: "Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski"
subtitle: Choisir ses forfaits, son logement et ses activités pour profiter du Haut-Giffre
summary: "Préparez vos vacances à Samoëns avec les enfants: forfaits débutants, luge, patinoire, accès aux pistes et conseils pour maîtriser votre budget."
slug: samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski
status: published
publishedAt: 2026-11-26T14:00:03+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Samoëns
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|samoens|samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski|2026
  keywords:
    - Samoëns en famille
    - ski débutant Samoëns
    - vacances neige Haute-Savoie
image:
  src: "/images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski.webp"
  alt: "Pistes enneigées et panorama vers Samoëns depuis les pentes de la Tête des Saix"
sources:
  - title: "Grand Massif: calendrier d'ouverture"
    url: https://www.grand-massif.com/ouverture-domaine/
  - title: "Office de tourisme: secteur débutants"
    url: https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/
  - title: "Office de tourisme: forfaits de ski"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/
  - title: "Office de tourisme: patinoire"
    url: https://www.samoens.com/equipement/patinoire-de-samoens/
  - title: "Office de tourisme: pistes de luge"
    url: https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/
  - title: "Office de tourisme: navettes hivernales"
    url: https://www.samoens.com/commerce-service/arret-de-navette-hivernale-cinema/
  - title: "Office de tourisme: préparer son séjour hivernal"
    url: https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/
affiliate:
  enabled: true
  type: travel
  destination: Samoëns
---

Dans la vallée du Haut-Giffre, en Haute-Savoie, Samoëns permet de séjourner dans un village de montagne tout en rejoignant les pistes à 1 600 mètres d'altitude par télécabine. C'est une configuration intéressante lorsqu'un enfant découvre le ski, qu'un parent souhaite explorer le Grand Massif et que le reste de la famille préfère la luge ou les promenades.

## Quand partir pour profiter de la neige ?

Pour l'hiver 2026-2027, le [calendrier de l'exploitant du Grand Massif](https://www.grand-massif.com/ouverture-domaine/) annonce une ouverture de Samoëns du 12 décembre au 11 avril. La fiche du secteur débutants prévoit toutefois un démarrage le 19 décembre. Pour un premier séjour consacré à l'apprentissage, mieux vaut retenir cette seconde date et vérifier les remontées effectivement ouvertes avant de réserver. L'enneigement et la météo peuvent modifier le programme.

## Quel forfait choisir pour les enfants et les parents ?

Le [secteur débutants de Samoëns 1600](https://www.samoens.com/en/domaine/domaine-skiable-debutants-samoens-1600/) se trouve près de l'arrivée du Grand Massif Express. Le tapis de l'Oratoire permet même de s'initier gratuitement au ski, hors transport éventuel jusqu'au secteur.

Voici les tarifs indicatifs du 19 décembre 2026 au 11 avril 2027 pour les adultes et les enfants de 8 à 14 ans:

- Débutants, quatre heures: 29,60 € et 23,70 €.
- Débutants, journée: 32,90 € et 26,30 €.
- Grand Massif, journée: 63 € et 50,40 €, selon la [grille des forfaits](https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/forfaits-de-ski/).

Pour deux adultes et deux enfants de cette tranche d'âge, la journée revient à **118,40 € sur le secteur débutants contre 226,80 € sur le Grand Massif**. L'écart de 108,40 € peut financer une partie des cours ou de la location du matériel.

Une formule intermédiaire, le forfait Vill4ges, est annoncée à 58,50 € par adulte et 46,80 € par enfant pour la journée. Elle exclut Flaine. Elle intéressera davantage les skieurs déjà autonomes que les familles qui restent sur les pistes d'apprentissage.

Le tarif adulte s'applique de 15 à 74 ans. Les moins de 8 ans bénéficient de la gratuité du forfait sur justificatif. Le support rechargeable coûte 2 € lorsqu'il faut en acheter un. Prévoyez séparément les cours, le matériel et l'assurance éventuelle. Demandez à l'école de ski quel forfait est nécessaire avant de l'acheter: tous les élèves n'utilisent pas les mêmes remontées.

## Deux journées sans imposer le ski à toute la famille

<!-- article-image-body:01 -->

![Patinoire de Samoëns photographiée en 2011](/images/articles/2026/11/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski-body-01.webp)

*Photo: [Raph74290](https://commons.wikimedia.org/wiki/File:Samo%C3%ABns_-_Patinoire.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le premier matin, consacrez quelques heures à la découverte des pistes. Un parent qui ne skie pas peut rejoindre le secteur d'altitude avec un titre de transport piéton adapté. Vérifiez son tarif et les horaires de descente auprès de l'exploitant. Il n'est pas nécessaire d'acheter un forfait de ski complet pour accompagner un enfant jusqu'à un rendez-vous accessible aux piétons.

Après le déjeuner, la [piste de luge de Samoëns 1600](https://www.samoens.com/activites-loisirs/ski-activites-sports-dhiver/faire-de-la-luge/) offre une alternative aux pistes de ski lorsqu'elle est ouverte. Le col de Joux Plane possède également un espace dédié, accessible notamment par navette selon les conditions. L'accès à un espace de luge ne signifie pas que le transport en télécabine ou la location du matériel sont gratuits. Utilisez uniquement les espaces autorisés et respectez les consignes locales.

Le lendemain, les skieurs qui souhaitent progresser peuvent reprendre un cours pendant que les autres découvrent les ruelles du vieux bourg. Pour une activité commune l'après-midi, la [patinoire de Samoëns](https://www.samoens.com/equipement/patinoire-de-samoens/) est située derrière la place du Marché. Elle est couverte, mais reste extérieure: prévoyez des vêtements chauds. Une partie de la glace est réservée à l'apprentissage pendant les séances publiques.

L'entrée avec location de patins coûte 9,80 € par adulte et 9 € pour les enfants de 5 à 17 ans, soit 37,60 € pour quatre personnes dans ces catégories. L'entrée seule est gratuite avant 5 ans; renseignez-vous sur le matériel disponible pour les plus petits. Consultez les séances publiques avant de partir, car la dernière admission intervient 45 minutes avant la fermeture.

## Où loger pour éviter les trajets inutiles ?

Le village convient particulièrement aux familles qui alternent ski et autres activités. Un appartement près du centre ou d'un arrêt desservant le Grand Massif Express permet de faire les courses et de rentrer facilement après les activités. À Samoëns 1600, privilégiez plutôt la proximité des pistes si toute la famille souhaite skier quotidiennement. Vérifiez alors les possibilités de restauration et les déplacements en soirée.

Pour quatre personnes, l’[appartement de la résidence Saskya](https://www.booking.com/hotel/fr/residence-saskya.fr.html), route du Grand Massif, dispose de deux chambres, d’une cuisine équipée, d’un parking et d’un local à skis. Vérifiez le tarif, la disponibilité et le montant de la caution à vos dates.

Les [navettes hivernales gratuites](https://www.samoens.com/commerce-service/arret-de-navette-hivernale-cinema/) sont accessibles aux skieurs comme aux piétons. La fiche de l'arrêt du cinéma indique un début de service le 21 décembre, sans calendrier spécifique à la saison 2026-2027. Si vous venez dès l'ouverture des pistes, ne comptez pas sur ce service sans vérifier les dates et les horaires de votre ligne.

Avant de réserver un logement, comparez le coût total avec les frais de ménage, le stationnement et la distance réelle jusqu'aux remontées. Pour les accès routiers, les activités selon la météo et les équipements hivernaux, consultez les [informations pratiques de la station](https://www.samoens.com/pratique/votre-sejour-hiver-en-10-questions/) avant le départ.

Pour prolonger votre séjour dans les environs, retrouvez nos [idées de sorties et de voyages en Haute-Savoie](/destinations/auvergne-rhone-alpes/haute-savoie/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/ferme-du-petit-mont-a-bellevaux-en-famille-quelle-formule-choisir/ | Ferme du Petit Mont à Bellevaux en famille: quelle formule choisir ? | cuisine | Bellevaux, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/evian-les-bains-en-famille-pendant-3-jours-lac-balades-et-activites-faciles/ | Évian-les-Bains en famille pendant 3 jours: lac, balades et activités faciles | voyages | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-au-bonheur-des-momes-2026-en-famille/ | Au Bonheur des Mômes 2026: pass, spectacles et journée au Grand-Bornand | evenements | Le Grand-Bornand, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/ | Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver | voyages | Les Avanchers-Valmorel, Savoie, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/chamonix-en-famille-sans-voiture-train-gratuit-et-bus-a-prix-reduit-avec-la-carte-d-hote/ | Chamonix en famille sans voiture: train gratuit et bus à prix réduit avec la carte d’hôte | bons-plans | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | ALFest 2026 à Annecy en famille: horaires, jeux et braderie | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | Les Petits Asticots 2026: spectacles, âges et réservations en famille | evenements | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/mer-de-glace-avec-des-enfants-faut-il-descendre-jusqu-a-la-grotte/ | Mer de Glace avec des enfants: faut-il descendre jusqu'à la grotte? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/court-circuit-2026-a-annecy-en-famille-spectacles-tarifs-et-conseils/ | Court Circuit 2026 à Annecy en famille: spectacles, tarifs et conseils | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/zoo-d-amneville-en-famille-en-hiver-preparer-sa-visite/ | Zoo d’Amnéville en famille en hiver: préparer sa visite | voyages | Amnéville, Moselle, Grand Est
- /articles/voyages/grotte-chauvet-2-en-famille-preparer-sa-visite-en-ardeche/ | Grotte Chauvet 2 en famille: préparer sa visite en Ardèche | voyages | Vallon-Pont-d’Arc, Ardèche, Auvergne-Rhône-Alpes
- /articles/voyages/musee-de-la-romanite-en-famille-que-decouvrir-avec-les-enfants-a-nimes/ | Musée de la Romanité en famille: que découvrir avec les enfants à Nîmes? | voyages | Nîmes, Gard, Occitanie
- /articles/voyages/cilaos-en-famille-que-voir-en-une-journee-ou-avec-une-nuit-sur-place/ | Cilaos en famille: que voir en une journée ou avec une nuit sur place | voyages | Cilaos, La Réunion, La Réunion
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane

### Historique Radar lié

- opportunity | /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | 2026-10-20T15:29:27.541Z
- opportunity | /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | 2026-10-13T18:36:59.570Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-12T09:30:09.378Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-27T15:29:43.804Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- opportunity | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-10-29T05:28:53.475Z
- refresh | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-12-04T13:35:57.705Z
- refresh | /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/ | 2026-12-07T08:50:50.594Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
