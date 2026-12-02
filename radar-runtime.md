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
title: "Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite"
subtitle: Billets, poussette, pique-nique, parking et hébergements pour préparer une journée ou deux avec des enfants
summary: "Préparez le Zoo de La Flèche en famille: tarifs 2026, durée de visite, poussette, repas, parking et hébergements proches du parc."
slug: zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T08:58:55+02:00
updatedAt: 2026-08-31T15:23:57+02:00
category: sorties
readingTime: 5
location:
  city: La Flèche
  department: Sarthe
  region: Pays de la Loire
topic:
  key: sorties|la-fleche|zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite|2026
  keywords:
    - Zoo de La Flèche famille
    - Zoo de La Flèche tarifs 2026
image:
  src: /images/articles/2026/08/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite.webp
  alt: Une otarie de Californie au Zoo de La Flèche
affiliate:
  enabled: true
  type: travel
  destination: La Flèche
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(08)/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/index.md
  targetSha: 55f60b5db4adb4ca1e5974791f74cd68ee1bc80e
  targetUrl: /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/
  decision: Choisir le billet adapté au budget et à la date de visite, notamment pendant les vacances d'hiver, et organiser une journée sans arriver trop tard.
  affiliationPotential: Conserver les hébergements Booking.com et Abritel existants sous réserve de vérification; aucune offre de billet partenaire confirmée lors de la recherche.
  gsc:
    retrievedAt: 2026-12-02T06:34:21.007Z
    dataThrough: 2026-11-29
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-15
    peakEnd: 2026-11-21
    recentStart: 2026-11-23
    recentEnd: 2026-11-29
    peakImpressions: 226
    recentImpressions: 178
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Zoo de La Flèche famille
      - Zoo de La Flèche tarifs 2026
---

## Mission retenue
Actualiser le guide familial du Zoo de La Flèche.

## Pourquoi cette mission
Le guide contient encore les horaires de fin août et un billet Liberté présenté comme 2026. La billetterie officielle annonce désormais une validité jusqu'au 31 décembre 2027, un jeu de piste et des pass annuels. La règle de dernière admission manque. Ces améliorations sont indépendantes de la baisse GSC dont la cause reste inconnue. Les candidats prioritaires Paris, Metz, Chambéry, Reims et Chartres ont fait l'objet de passages récents; Sarlat ne dispose pas encore d'un programme détaillé confirmé.

## Décision du lecteur
Comparer les formules et préparer une visite hivernale réaliste avec les enfants.

## Faits à traiter
- Billets datés dès 26,50 euros adulte et 19,50 euros enfant 3-11 ans; Liberté 29,50 et 21,50 euros, actuellement valable jusqu'au 31 décembre 2027. Ne pas attribuer rétroactivement cette validité aux anciens billets.
- Jeu de piste 5 euros pour quatre personnes; pass annuel 79 euros adulte et 60,50 euros enfant. Vérifier les conditions et le maintien du billet deux jours avant rédaction.
- Dernière admission deux heures avant fermeture sauf pass annuel. Calendrier décembre variable, généralement 10 h-17 h ou 17 h 30; vérifier chaque date et les exceptions. Fermeture 25 décembre et 1er janvier.
- Distinguer animations pédagogiques hivernales et présentations saisonnières. Conserver les conseils sur durée, poussette, nursery, pique-nique, accessibilité, bracelet de retour, parking, conditions des billets et hébergements; revérifier tarifs de restauration et offres. Préserver images et crédits.

## Sources de départ
- https://www.zoo-la-fleche.com/preparez-votre-visite/billets-et-horaires
- https://www.zoo-la-fleche.com/
- https://www.zoo-la-fleche.com/preparez-votre-visite/questions-frequentes
- https://sarthe-tourisme.iris-collection.fr/loisirs/zoo-de-la-fleche/

## Affiliation
Recherche Tiqets et GetYourGuide sans billet exact confirmé; vérifier aussi Klook et les secours avant rédaction. Conserver les deux offres d'hébergement existantes si toujours pertinentes, sans promettre de disponibilité.

## Continuations internes
Conserver le guide général sur son URL actuelle; ne pas réintroduire l'offre Halloween terminée. Orienter vers le calendrier officiel pour les horaires quotidiens.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(08)/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/index.md

---
title: "Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite"
subtitle: Billets, poussette, pique-nique, parking et hébergements pour préparer une journée ou deux avec des enfants
summary: "Préparez le Zoo de La Flèche en famille: tarifs 2026, durée de visite, poussette, repas, parking et hébergements proches du parc."
slug: zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T08:58:55+02:00
updatedAt: 2026-08-31T15:23:57+02:00
category: sorties
readingTime: 5
location:
  city: La Flèche
  department: Sarthe
  region: Pays de la Loire
topic:
  key: sorties|la-fleche|zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite|2026
  keywords:
    - Zoo de La Flèche famille
    - Zoo de La Flèche tarifs 2026
image:
  src: "/images/articles/2026/08/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite.webp"
  alt: "Une otarie de Californie au Zoo de La Flèche"
affiliate:
  enabled: true
  type: travel
  destination: La Flèche
---
<!-- article-image-credit -->
*Photo: [Georges Seguin ( Okki )](https://commons.wikimedia.org/wiki/File:Zoo_de_La_Fleche_20180601_34.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Le Zoo de La Flèche, en Sarthe, est une sortie qui peut facilement occuper une journée entière en famille. Le parc annonce environ 1 500 animaux et des animations pédagogiques tout au long de l'année. Pour les familles qui veulent prendre leur temps et assister à plusieurs présentations, le zoo conseille même jusqu'à deux jours de visite en haute saison.

## Quel billet choisir en 2026?

Pour une visite à date fixe, les billets datés achetés en ligne sont affichés à partir de 26,50 € pour un adulte de 12 ans et plus et 19,50 € pour un enfant de 3 à 11 ans. Les moins de 3 ans entrent gratuitement.

Si vous ne voulez pas fixer votre date à l'avance, le billet Liberté 2026 est affiché à 29,50 € par adulte et 21,50 € par enfant. Pour deux jours consécutifs, le tarif plein indiqué par le zoo est de 44,50 € par adulte et 32 € par enfant.

Les billets datés suivent une tarification dynamique: leur prix peut varier selon la date de visite, la période de réservation, l'affluence ou les offres en cours. Vérifiez donc le prix final avant de payer sur la [billetterie du Zoo de La Flèche](https://www.zoo-la-fleche.com/preparez-votre-visite/billets-et-horaires).

Autre point à connaître avant l'achat: les billets d'entrée, datés ou non datés, ne sont ni annulables, ni échangeables, ni remboursables, ni prolongeables. Le zoo précise aussi qu'une mauvaise météo, l'annulation d'une animation ou l'impossibilité de voir certains animaux ne donnent pas droit à un remboursement.

Un détail pratique mérite d'être anticipé: le zoo conseille d'imprimer les billets, car la connexion mobile peut être mauvaise à l'entrée et compliquer leur téléchargement sur place.

## Une journée suffit-elle avec des enfants?

<!-- article-image-body:01 -->

![Des éléphants de savane d'Afrique au Zoo de La Flèche](/images/articles/2026/08/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite-body-01.webp)

*Photo: [Georges Seguin ( Okki )](https://commons.wikimedia.org/wiki/File:Zoo_de_La_Fleche_20180601_92.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le zoo indique qu'il faut compter une journée en basse saison et jusqu'à deux jours en haute saison selon votre rythme et le nombre d'animations auxquelles vous souhaitez assister.

Avec de jeunes enfants, une seule journée peut déjà être bien remplie. Le plus simple est de repérer avant l'arrivée deux ou trois animaux ou animations prioritaires et de garder du temps pour les pauses. Le parc est grand et certaines zones demandent de marcher longtemps.

Le Zoo de La Flèche est ouvert toute l'année, sauf le 25 décembre et le 1er janvier. Pour la fin août 2026, le calendrier quotidien affiche une ouverture de 9h30 à 19h jusqu'au 30 août, puis de 9h30 à 18h le 31 août. Les horaires et le programme peuvent évoluer selon l'affluence ou les conditions climatiques, donc consultez le [calendrier et les informations de visite](https://www.zoo-la-fleche.com/preparez-votre-visite) quelques jours avant votre sortie.

## Poussette, bébé et pique-nique: ce qu'il faut savoir

Le parc ne propose pas de location de poussette. Si votre enfant marche encore difficilement sur une longue journée, mieux vaut donc apporter la vôtre.

Une nursery permet de changer les bébés. Au self-restaurant, un micro-ondes est disponible pour réchauffer les biberons et repas, et des chaises hautes sont proposées.

Le pique-nique est autorisé à l'intérieur du parc, avec plusieurs aires dédiées. C'est une solution simple pour maîtriser le budget et manger au rythme des enfants. Si vous préférez acheter le repas sur place, le Safari Camp est ouvert toute l'année. Le zoo affiche un menu adulte à partir de 18,50 € et un menu enfant à 12,40 €. Les kiosques proposent aussi différentes formules à emporter selon la saison et la météo.

En cas de forte affluence, le zoo conseille de déjeuner avant 12h ou après 14h pour limiter l'attente.

## Peut-on sortir du zoo puis revenir?

Oui. Une sortie temporaire est possible dans la journée à condition de passer par l'accueil pour obtenir un bracelet permettant de rentrer à nouveau.

Cette possibilité est pratique avec des enfants si vous avez laissé une partie du matériel dans la voiture ou si vous avez besoin d'une vraie coupure avant de poursuivre la visite.

## Parking et accessibilité

Le parking visiteurs est gratuit mais non surveillé. Des places sont réservées aux personnes à mobilité réduite à l'entrée du parc.

Le zoo indique que l'ensemble du parc est accessible en fauteuil roulant, mais prévient que certaines longues pentes peuvent nécessiter une aide. Les poussettes sont donc utilisables, avec le même point d'attention sur les portions pentues.

Un tarif réduit est actuellement affiché pour les visiteurs en situation de handicap: 24,50 € par adulte, 17 € pour les enfants de 3 à 11 ans et gratuité avant 3 ans.

Les vélos, trottinettes et rollers ne sont pas autorisés dans les allées. Les animaux domestiques ne sont pas admis, à l'exception des chiens guides ou d'assistance.

Pour les accès en voiture ou en transports depuis Le Mans et Angers, la page [venir au Zoo de La Flèche](https://www.zoo-la-fleche.com/preparez-votre-visite/questions-frequentes) regroupe les informations utiles.

## Dormir près du zoo pour visiter sur deux jours

Une nuit à La Flèche devient intéressante si vous voulez suivre davantage d'animations ou éviter une très longue journée avec de jeunes enfants.

Sur Booking.com, l'hébergement [2 chambres, 4 à 6 voyageurs en centre-ville, à 5 minutes du zoo](https://www.booking.com/hotel/fr/2-chambres-4-a-6-voyageurs-en-centre-ville-a-5-mins-du-zoo.fr.html) propose des chambres familiales, un jardin, une terrasse et un petit-déjeuner. Sa capacité convient notamment à une famille qui veut rester proche du parc sans dormir directement dans le zoo.

Pour une maison entière, [Maison zoo sur Abritel](https://www.abritel.fr/location-vacances/p2607162) est annoncée à environ 2 minutes du Zoo de La Flèche. Les enfants y sont autorisés et le logement est présenté comme une maison familiale à la campagne, ce qui peut être plus pratique si vous recherchez davantage d'espace après la visite.

## Les points à vérifier avant de partir

- Billets datés en ligne: à partir de 26,50 € par adulte et 19,50 € par enfant de 3 à 11 ans, avec tarification dynamique.
- Moins de 3 ans: entrée gratuite.
- Billet Liberté 2026: 29,50 € par adulte et 21,50 € par enfant.
- Billets: non annulables, non échangeables et non remboursables après achat.
- Durée: une journée en basse saison, jusqu'à deux jours en haute saison selon votre rythme.
- Poussette: pas de location sur place.
- Bébé: nursery, micro-ondes et chaises hautes disponibles.
- Pique-nique: autorisé dans le parc.
- Parking: gratuit et non surveillé.
- Sortie temporaire: possible avec un bracelet remis à l'accueil.
- Horaires: à vérifier avant la visite, surtout en changement de période.

Pour une première visite avec des enfants, le meilleur compromis est généralement d'arriver tôt, de prévoir une journée complète et de ne chercher à tout voir que si le rythme de la famille le permet. Si les animations et les animaux sont votre priorité, deux jours donnent nettement plus de marge.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite | sorties | La Flèche, Sarthe, Pays de la Loire
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/activites/visiter-le-nouveau-musee-m24-au-mans-en-famille-billets-parcours-et-circuit/ | Visiter le nouveau musée M24 au Mans en famille: billets, parcours et circuit | activites | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/ | Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/le-mans-ete-bord-huisne-2026-famille/ | Le Mans l’été au bord de l’Huisne 2026: une sortie gratuite en famille | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/sorties/romorantin-en-famille-deux-musees-entre-nature-de-sologne-et-voitures-matra/ | Romorantin en famille: deux musées entre nature de Sologne et voitures Matra | sorties | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/hell-bourg-en-famille-decouvrir-les-cases-creoles-avec-un-guide/ | Hell-Bourg en famille: découvrir les cases créoles avec un guide | sorties | Salazie, La Réunion, La Réunion
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/sorties/forteresse-royale-de-chinon-en-famille-tours-histoire-et-jeux/ | Forteresse royale de Chinon en famille: tours, histoire et jeux | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/ | La Cité de la Mer à Cherbourg en famille: préparer sa journée | sorties | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/ | Château de Sully-sur-Loire en famille: visites et activités pour les enfants | sorties | Sully-sur-Loire, Loiret, Centre-Val de Loire
- /articles/sorties/chauvigny-en-famille-cite-medievale-et-deux-chasses-aux-tresors/ | Chauvigny en famille: cité médiévale et deux chasses aux trésors | sorties | Chauvigny, Vienne, Nouvelle-Aquitaine
- /articles/sorties/chateau-de-la-motte-tilly-en-famille-visite-jeu-de-piste-et-parc-gratuit/ | Château de La Motte-Tilly en famille: visite, jeu de piste et parc gratuit | sorties | La Motte-Tilly, Aube, Grand Est
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/ | Mariana en famille: du musée aux vestiges de la cité antique | sorties | Lucciana, Haute-Corse, Corse

### Historique Radar lié

- opportunity | /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | 2026-10-25T20:27:07.814Z
- refresh | /articles/activites/visiter-le-nouveau-musee-m24-au-mans-en-famille-billets-parcours-et-circuit/ | 2026-11-12T15:31:32.777Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
