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

## Candidat validé de la phase précédente

---
title: "Festival du court métrage de Clermont-Ferrand 2027 en famille: quelle séance choisir selon l'âge de l'enfant?"
subtitle: Séances Famille gratuites et programmes Kids par âge, du 29 janvier au 6 février 2027
summary: La 49e édition du Festival international du court métrage se tient à Clermont-Ferrand du 29 janvier au 6 février 2027. Voici comment choisir entre la séance Famille gratuite et les programmes Kids classés par âge, et réserver à temps.
category: evenements
location:
  city: Clermont-Ferrand
  department: Puy-de-Dôme
  region: Auvergne-Rhône-Alpes
keywords:
  - festival court métrage Clermont-Ferrand 2027 famille
  - séance Famille gratuite Clermont-Ferrand
  - programmes Kids court métrage enfants
sources:
  - title: Festival international du court métrage de Clermont-Ferrand, billetterie officielle Le Court 2027
    url: https://www.lecourt-clermont.org/outils/billetterie/
    accessedAt: 2026-12-29
  - title: Festival international du court métrage de Clermont-Ferrand, programmation jeunes publics officielle
    url: https://www.lecourt-clermont.org/scolaires/programmation-jeunes-publics/
    accessedAt: 2026-12-29
  - title: Festival international du court métrage de Clermont-Ferrand, page presse officielle Le Court 2027
    url: https://www.lecourt-clermont.org/en/pros/press/
    accessedAt: 2026-12-29
  - title: Festival international du court métrage de Clermont-Ferrand, Les Petits Ateliers et Mille formes
    url: https://www.lecourt-clermont.org/scolaires/petits-ateliers/
    accessedAt: 2026-12-29
radar:
  schemaVersion: 1
  phase: 2
  mode: opportunity
  slug: festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelle-seance-choisir-selon-l-age-de-l-enfant
  decision: Choisir la séance adaptée à l'âge de son enfant, entre la séance Famille gratuite sur réservation et les programmes Kids payants classés par âge, puis réserver avant que les créneaux du week-end ne se remplissent
  affiliationPotential: Aucune offre partenaire pour les billets du festival, vendus par sa billetterie propre; hébergement à Clermont-Ferrand via Booking.com ou Expedia (expedia.fr) à vérifier en phase ultérieure seulement s'il sert les familles venues pour un week-end de festival
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: seasonal_opportunity
    basis: Opportunité saisonnière vérifiée via « Festival international du court métrage de Clermont-Ferrand, page presse officielle Le Court 2027 »; aucune page forte GSC n'est requise.
eventEndsAt: 2027-02-06
---

La 49e édition du Festival international du court métrage de Clermont-Ferrand se tient du vendredi 29 janvier au samedi 6 février 2027. L'organisateur, l'association Sauve qui peut le court métrage, le présente comme le premier événement mondial dédié au court métrage. Pour les familles, le choix se fait entre deux formules: une séance Famille gratuite sur réservation, et six programmes Kids classés par âge, à 4,50 euros la place. La billetterie est déjà ouverte, et les créneaux du week-end sont ceux qui partent le plus vite.

## La séance Famille: gratuite, mais avec un billet à part

La séance Famille s'adresse aux enfants dès 4 ans. Elle est gratuite pour les adultes comme pour les enfants, à condition de réserver un billet spécifique pour chacun. Un billet ordinaire ou un carnet ne donne pas accès à cette séance.

Le même programme est projeté quatre fois, en salle Jean-Cocteau, à la Maison de la culture:

- mercredi 27 janvier à 14 h 30, séance réservée en priorité aux centres de loisirs, donc avant même l'ouverture du festival;
- dimanche 31 janvier à 14 h;
- mercredi 3 février à 14 h;
- samedi 6 février à 14 h, le dernier jour du festival.

Comme le programme ne change pas d'une séance à l'autre, choisissez le créneau selon votre emploi du temps, pas selon les films. Pour une première expérience de cinéma avec un enfant de 4 ou 5 ans, prévoyez quand même une séance complète de courts métrages d'animation: si votre enfant tient difficilement plus d'une demi-heure assis, le programme Kids 3+ ou 5+, plus court, sera plus adapté.

## Les programmes Kids: un âge, une durée

Chaque programme Kids correspond à une tranche d'âge, avec une durée annoncée par le festival:

- **Kids 3+**, dès 3 ans: programme de 45 minutes;
- **Kids 5+**, dès 5 ans: programme de 45 minutes;
- **Kids 7+**, dès 7 ans: programme de 60 minutes;
- **Kids 9+**, dès 9 ans: programme de 60 minutes;
- **Kids 11+**, dès 11 ans: programme de 90 minutes;
- **Kids 13+**, dès 13 ans: programme de 90 minutes, en séances publiques uniquement.

La règle simple: partez de l'âge de l'enfant le plus jeune de la fratrie. Un enfant de 4 ans relève de Kids 3+, pas de Kids 5+, même s'il est habitué aux écrans. Et pour les enfants qui ne lisent pas encore, vérifiez la fiche du programme avant de réserver: le festival accueille des films venus du monde entier, et une séance qui repose sur des dialogues ou des sous-titres peut perdre les plus petits. Les programmes des plus jeunes sont les plus sûrs sur ce point.

Chaque enfant doit avoir son billet, quel que soit son âge. Il n'y a pas de réservation de siège: premier arrivé, premier servi. Arrivez donc en avance, surtout le week-end.

## Les tarifs à connaître

Le festival applique un tarif unique, sans tarif réduit:

- 4,50 euros la séance, pour les programmes Kids comme pour les autres séances ordinaires;
- carnet de 10 billets à 35 euros et carnet de 20 billets à 60 euros, nouveautés 2027. Les billets sont non nominatifs et peuvent être partagés dans la famille, et les carnets donnent le droit de voter pour les prix du public des compétitions;
- séance d'ouverture le vendredi 29 janvier à 20 h ou 22 h 30, salle Cocteau: 4,50 euros, sur réservation, avec un billet spécifique;
- soirée de clôture le samedi 6 février: 10 euros, sur réservation, avec un billet spécifique.

Le point à retenir: ni le billet ordinaire ni les carnets ne couvrent l'ouverture, la clôture et la séance Famille. Chacune de ces trois séances exige son propre billet.

## Et les moins de 3 ans?

Aucun programme Kids ne commence avant 3 ans. Pour les tout-petits, le festival propose les Petits Ateliers à Mille formes, le centre d'initiation à l'art pour les 0-6 ans, au 23 rue Fontgiève. Pendant le festival, l'espace est en accès libre et continu pour les familles, de 9 h 30 à 12 h 30 et de 13 h 30 à 18 h, sauf les lundi 1er et mardi 2 février, réservés aux scolaires. C'est une bonne solution pendant qu'un parent accompagne un aîné en séance.

## Venir et compléter la journée

Les séances Famille ont lieu à la Maison de la culture, desservie par l'arrêt Maison de la Culture de la ligne A du tramway. Les programmes Kids tournent dans plusieurs salles du centre, vérifiez donc la salle indiquée sur votre billet avant de partir.

Si vous restez la journée ou le week-end à Clermont-Ferrand, [L'Aventure Michelin en famille](/articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/) complète bien une séance du matin ou de l'après-midi. Par temps dégagé, [le Puy de Dôme en famille, en train ou en randonnée](/articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/), fait une belle seconde sortie. Les familles qui viennent de plus loin et transforment le festival en week-end auront intérêt à réserver leur nuit à Clermont-Ferrand tôt: la ville se remplit pendant les neuf jours du festival, et les hébergements proches de la Maison de la culture sont les premiers pris. Comparez les offres à vos dates avant de réserver.

## Le choix en résumé

- Enfant de 3 ou 4 ans et budget zéro: séance Famille gratuite, sur réservation, dès 4 ans; à 3 ans, direction Kids 3+.
- Enfant de 3 à 6 ans qui débute: Kids 3+ ou Kids 5+, 45 minutes, 4,50 euros.
- Enfant de 7 à 10 ans: Kids 7+ ou Kids 9+, une heure.
- Préadolescent et adolescent: Kids 11+ ou Kids 13+, une heure et demie.

Dans tous les cas, réservez sur la [billetterie officielle du festival](https://www.lecourt-clermont.org/outils/billetterie/) dès que votre créneau est choisi: la séance Famille est gratuite mais limitée aux places disponibles, et elle ne s'obtient ni avec un billet ordinaire ni avec un carnet.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/l-aventure-michelin-en-famille-a-clermont-ferrand/ | L’Aventure Michelin en famille à Clermont-Ferrand | activites | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/parentalite/creche-a-clermont-ferrand-quand-deposer-la-pre-inscription-et-comment-la-faire/ | Crèche à Clermont-Ferrand: quand déposer la pré-inscription et comment la faire | parentalite | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/encombrants-a-clermont-ferrand-collecte-a-domicile-ou-dechetterie/ | Encombrants à Clermont-Ferrand: collecte à domicile ou déchetterie? | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/maison/radon-a-clermont-ferrand-comment-reduire-l-exposition-dans-son-logement/ | Radon à Clermont-Ferrand: comment réduire l'exposition dans son logement | maison | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/location-de-voiture-a-clermont-ferrand-avec-des-enfants-quoi-verifier-avant-de-reserver/ | Location de voiture à Clermont-Ferrand avec des enfants: quoi vérifier avant de réserver | vie-pratique | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | Marché de Noël de Clermont-Ferrand 2026: derniers jours les 26 et 27 décembre en famille | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/ | Ateliers parfum à Grasse en famille: lesquels choisir selon l'âge ? | activites | Grasse, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/renover-sa-maison-dans-le-puy-de-dome-le-conseil-gratuit-a-appeler-avant-de-signer-un-devis/ | Rénover sa maison dans le Puy-de-Dôme: le conseil gratuit à appeler avant de signer un devis | maison | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | Parc animalier d'Auvergne en famille: billets, animaux et conseils de visite | activites | Ardes, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/super-besse-en-famille-premiers-skis-et-activites-sans-ski-en-hiver-2026-2027/ | Super-Besse en famille: premiers skis et activités sans ski en hiver 2026-2027 | voyages | Besse-et-Saint-Anastaise, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/sorties/puy-de-dome-en-famille-train-randonnee-ou-les-deux/ | Puy de Dôme en famille: train, randonnée ou les deux? | sorties | Orcines, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/mont-dore-en-famille-telepherique-funiculaire-et-bons-billets-en-2026/ | Mont-Dore en famille cet hiver: téléphérique du Sancy ouvert, funiculaire fermé | bons-plans | Mont-Dore, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/cuisine/maison-de-la-fourme-d-ambert-visite-libre-ou-guidee-avec-des-enfants/ | Maison de la Fourme d'Ambert: visite libre ou guidée avec des enfants? | cuisine | Ambert, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-a-la-toussaint-2026-1-ou-2-jours-billets-et-ou-dormir/ | Vulcania à la Toussaint 2026: 1 ou 2 jours, billets et où dormir | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/vulcania-en-famille-en-2026-un-ou-deux-jours-ou-dormir-et-quel-budget-prevoir/ | Vulcania en famille: 1 ou 2 jours, tarifs et hébergements 2027 | voyages | Saint-Ours-les-Roches, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/evenements/experimenta-2027-a-grenoble-en-famille-des-expositions-gratuites-a-la-bastille-et-au-museum/ | EXPERIMENTA 2027 à Grenoble en famille: des expositions gratuites à la Bastille et au Muséum | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/dinos-alive-a-portet-sur-garonne-en-famille-dinosaures-grandeur-nature-et-billets/ | Dinos Alive à Portet-sur-Garonne en famille: dinosaures grandeur nature et billets | evenements | Portet-sur-Garonne, Haute-Garonne, Occitanie
- /articles/evenements/bapteme-de-parapente-a-saint-leu-en-famille-age-formules-et-atterrissage-sur-la-plage/ | Baptême de parapente à Saint-Leu en famille: âge, formules et atterrissage sur la plage | evenements | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/la-familia-dans-le-loir-et-cher-quels-spectacles-voir-en-famille-de-fevrier-a-mai-2027/ | La Familia dans le Loir-et-Cher: quels spectacles voir en famille de février à mai 2027 ? | evenements | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-12-26T11:22:32.899Z
- refresh | /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | 2026-12-21T23:23:31.359Z
- refresh | /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | 2026-12-19T14:27:42.399Z
- refresh | /articles/activites/parc-animalier-d-auvergne-en-famille-billets-animaux-et-conseils-de-visite/ | 2026-12-09T14:27:04.596Z
- refresh | /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/ | 2026-12-03T17:30:25.656Z
- refresh | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-11-17T16:35:11.281Z
- opportunity | /articles/evenements/marche-de-noel-de-clermont-ferrand-2026-en-famille-horaires-animations-et-acces/ | 2026-10-29T11:32:05.289Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
