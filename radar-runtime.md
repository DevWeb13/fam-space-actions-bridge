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
title: "Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ?"
subtitle: Des adresses dans le département et les règles à connaître avant de se déplacer
summary: De La Bazoge à La Ferté-Bernard, découvrez des ludothèques sarthoises, leurs possibilités de jeu sur place et les conditions de prêt pour les familles.
slug: ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants
status: published
publishedAt: 2026-11-24T02:02:48+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Sarthe
  region: Pays de la Loire
topic:
  key: vie-pratique|sarthe|ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants|2026
  keywords:
    - ludothèques Sarthe
    - emprunter jeux enfants Sarthe
    - ludothèque La Bazoge
    - ludothèque La Ferté-Bernard
image:
  src: /images/articles/2026/11/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants.webp
  alt: La voie verte du Saosnois à Mamers, dans la Sarthe
sources:
  - title: CAF de la Sarthe - Les ludothèques
    url: https://www.caf.fr/allocataires/caf-de-la-sarthe/offre-de-service/vie-personnelle/les-ludotheques
  - title: Ludibulle - La Bazoge, informations pratiques
    url: https://www.intramuros.org/fiche/acteur/35728
  - title: Ville de La Ferté-Bernard - Médiathèque-Ludothèque Jean d'Ormesson
    url: https://www.la-ferte-bernard.fr/culture-animations/mediatheque-jean-dormesson/
  - title: Sarthe Tourisme - Médiathèque intercommunale de Mamers
    url: https://www.sarthetourisme.com/loisirs/mediatheque-intercommunale/
  - title: Médiathèque Le Lien - Mamers
    url: https://mediatheque-lelien.mainesaosnois.fr/la-mediatheque/nos-sites/mamers
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/index.md
  targetSha: 5ef0f3d4763b8ca3ace62738a24abc940c49b4a4
  targetUrl: /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/
  decision: Choisir entre jouer gratuitement sur place et emprunter des jeux à La Bazoge, La Ferté-Bernard ou Mamers, avec la bonne adresse et les horaires actuels.
  affiliationPotential: "Aucune affiliation naturelle pour ces services publics et associatifs de proximité : ne pas ajouter d'offre commerciale."
  gsc:
    retrievedAt: 2026-12-11T06:45:42.150Z
    dataThrough: 2026-12-08
    signal: needs_query_check
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-01
    peakEnd: 2026-12-03
    recentStart: 2026-12-06
    recentEnd: 2026-12-08
    peakImpressions: 22
    recentImpressions: 7
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - ludothèques Sarthe
      - emprunter jeux enfants Sarthe
      - ludothèque La Bazoge
      - ludothèque La Ferté-Bernard
---

## Mission retenue
Fiabiliser le guide « Ludothèques en Sarthe » sans en changer le sujet ni le transformer en inventaire exhaustif. Priorité aux conditions qui déterminent réellement le déplacement en famille.

## Pourquoi cette mission
Les articles prioritaires du Val-de-Marne, de Strasbourg et sur la chaleur ont déjà fait l'objet de passages Radar. Celui-ci présente une lacune indépendante : il laisse planer un doute sur l'adresse de Mamers alors que le déménagement a été documenté officiellement en 2022. Le signal GSC (22 puis 7 impressions sur trois jours) reste non diagnostiqué : aucune causalité SEO à avancer.

## Décision du lecteur
Identifier un lieu ouvert, vérifier où se présenter pour jouer, connaître les conditions de prêt et éviter un déplacement vers une ancienne adresse.

## Faits à traiter
- Mamers : la médiathèque du réseau Le Lien se trouve au **24 rue Ledru Rollin**. Une délibération communautaire de novembre 2022 confirme le transfert depuis le boulevard Victor-Hugo, effectif depuis le 20 juillet 2022. Les fiches CAF/tourisme mentionnant le boulevard Victor-Hugo sont anciennes : supprimer l'ambiguïté d'adresse plutôt que laisser penser à deux lieux actuels. Horaires courants du portail Le Lien : mardi 15 h 30-18 h ; mercredi 10 h-12 h 30 et 14 h-18 h 30 ; jeudi 15 h 30-18 h ; vendredi 13 h 30-18 h ; samedi 14 h-16 h. Inscription au réseau gratuite et unique. L'existence de jeux à l'échelle du réseau est documentée, mais vérifier spécifiquement disponibilité et prêt des jeux sur le site de Mamers avant de les présenter comme garantis ; ne pas recycler les anciens tarifs touristiques.
- La Bazoge (Ludibulle) : jeu sur place et adhésion gratuits ; prêt individuel de **6 documents et 2 jeux pour un mois**, avec pièce d'identité et justificatif de domicile ; salle 0-6 ans et accessibilité PMR. Ajouter les créneaux précis utiles (lundi 9 h 30-12 h ; mardi 16 h-18 h, 14 h pendant les vacances ; mercredi 9 h 30-12 h et 14 h-18 h ; vendredi 9 h 30-12 h et 14 h-18 h ; samedi 10 h-12 h 30 ; jeudi fermé). Si la location de jeux XXL est mentionnée, préciser **10 € par jeu et 150 € de caution par jeu** pour les particuliers et associations ordinaires ; ne pas confondre avec l'emprunt gratuit.
- La Ferté-Bernard : conserver la gratuité du jeu sur place et de l'abonnement annuel pour les Fertois de moins de 18 ans, les 5 jeux par mois, l'adresse, les horaires et les conditions documentées par la ville. Pour les autres profils, ne pas inventer de prix.
- Conserver les autres adresses et liens utiles, avec une réserve explicite sur la fraîcheur de l'annuaire CAF. La fiche du tourisme décrivant encore Mamers boulevard Victor-Hugo ne doit plus servir de source de coordonnées actuelles.

## Sources de départ
- Médiathèque Le Lien, site de Mamers : https://mediatheque-lelien.mainesaosnois.fr/la-mediatheque/nos-sites/mamers
- Conseil communautaire Maine Saosnois, procès-verbal du 17 novembre 2022 (déplacement de Mamers, page 4) : https://www.mainesaosnois.fr/wp-content/uploads/2023/03/MaineSaosnois_PV-Conseil-17-11-2022.pdf
- Commune de La Bazoge, Ludibulle : https://www.intramuros.org/la-bazoge/etablissements_culturels/35728
- Ville de La Ferté-Bernard, médiathèque-ludothèque : https://www.la-ferte-bernard.fr/culture-animations/mediatheque-jean-dormesson/
- CAF Sarthe, annuaire à traiter comme piste à vérifier : https://www.caf.fr/allocataires/caf-de-la-sarthe/offre-de-service/vie-personnelle/les-ludotheques

## Affiliation
Aucune offre partenaire pertinente pour ces services gratuits de proximité.

## Continuations internes
- Préserver les liens et recommandations utiles de l'article actuel sans ajouter une comparaison commerciale de jeux.
- Le guide Jeux & Cadeaux déjà lié couvre les produits à choisir : ne pas le recopier.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/index.md

---
title: "Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ?"
subtitle: Des adresses dans le département et les règles à connaître avant de se déplacer
summary: De La Bazoge à La Ferté-Bernard, découvrez des ludothèques sarthoises, leurs possibilités de jeu sur place et les conditions de prêt pour les familles.
slug: ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants
status: published
publishedAt: 2026-11-24T02:02:48+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Sarthe
  region: Pays de la Loire
topic:
  key: vie-pratique|sarthe|ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants|2026
  keywords:
    - ludothèques Sarthe
    - emprunter jeux enfants Sarthe
    - ludothèque La Bazoge
    - ludothèque La Ferté-Bernard
image:
  src: "/images/articles/2026/11/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants.webp"
  alt: "La voie verte du Saosnois à Mamers, dans la Sarthe"
sources:
  - title: CAF de la Sarthe - Les ludothèques
    url: https://www.caf.fr/allocataires/caf-de-la-sarthe/offre-de-service/vie-personnelle/les-ludotheques
  - title: Ludibulle - La Bazoge, informations pratiques
    url: https://www.intramuros.org/fiche/acteur/35728
  - title: Ville de La Ferté-Bernard - Médiathèque-Ludothèque Jean d'Ormesson
    url: https://www.la-ferte-bernard.fr/culture-animations/mediatheque-jean-dormesson/
  - title: Sarthe Tourisme - Médiathèque intercommunale de Mamers
    url: https://www.sarthetourisme.com/loisirs/mediatheque-intercommunale/
  - title: Médiathèque Le Lien - Mamers
    url: https://mediatheque-lelien.mainesaosnois.fr/la-mediatheque/nos-sites/mamers
---

Envie de découvrir un jeu de société avant de l'acheter, de varier les activités avec un tout-petit ou simplement de passer un moment à jouer en famille ? En Sarthe, plusieurs ludothèques accueillent les enfants et leurs proches. Certaines prêtent aussi des jeux à emporter chez soi, un moyen de renouveler les découvertes sans remplir les placards.

Comme dans une bibliothèque, on peut y découvrir une collection et demander conseil à l'équipe. Le jeu sur place est parfois gratuit, même lorsqu'une inscription est nécessaire pour emprunter.

## Trois adresses pour découvrir les ludothèques

### À La Bazoge, Ludibulle: jouer et emprunter gratuitement

Au nord du Mans, Ludibulle réunit médiathèque et espaces de jeux au **1, rue des Hortensias**. On peut y jouer gratuitement, notamment avec des jeux de construction, de société et d'imitation. Une salle est réservée aux enfants de 0 à 6 ans.

Pour emprunter, une adhésion individuelle gratuite est nécessaire. Munissez-vous d'une pièce d'identité et d'un justificatif de domicile. La carte, à renouveler chaque année, permet de prendre **deux jeux pour un mois maximum**, en plus des documents de la médiathèque.

L'établissement propose aussi une location payante de jeux géants pour les fêtes et anniversaires. En période scolaire, il accueille notamment le public le mercredi toute la journée avec une pause à midi, et le samedi matin. La [fiche pratique de Ludibulle](https://www.intramuros.org/fiche/acteur/35728) indique également un accès pour les personnes à mobilité réduite.

### À La Ferté-Bernard, un abonnement gratuit pour les jeunes habitants

La médiathèque-ludothèque Jean d'Ormesson, au **5, rue Alfred Marchand**, accueille gratuitement les visiteurs qui souhaitent lire ou jouer sur place.

En novembre 2026, la [municipalité](https://www.la-ferte-bernard.fr/culture-animations/mediatheque-jean-dormesson/) indique que les habitants de moins de 18 ans bénéficient d'un abonnement annuel gratuit, avec la possibilité d'emprunter jusqu'à **cinq jeux par mois**, en plus des livres et autres documents. Un justificatif d'âge et de domicile est demandé.

Pour les autres publics, renseignez-vous sur les tarifs et les quotas de prêt applicables auprès de l'établissement au 02 43 93 24 44. La médiathèque ouvre notamment le mercredi de 10 h à 18 h et le samedi de 10 h à 13 h puis de 14 h à 17 h, selon les horaires municipaux.

### À Mamers, des jeux à découvrir à la médiathèque

La [fiche de Sarthe Tourisme](https://www.sarthetourisme.com/loisirs/mediatheque-intercommunale/) signale un espace gratuit proposant des jeux de société et des jeux pour les petits.

Le [portail du réseau Médiathèque Le Lien](https://mediatheque-lelien.mainesaosnois.fr/la-mediatheque/nos-sites/mamers) indique désormais une adresse au **24, rue Ledru Rollin**, ainsi qu'une inscription gratuite commune à l'ensemble du réseau. Il annonce une ouverture le mercredi matin et après-midi et le samedi de 14 h à 16 h.

Les informations touristiques donnent une autre adresse et des horaires différents. Avant de partir, appelez le 02 43 97 91 29 pour confirmer l'accès à l'espace jeux, son emplacement et les possibilités de prêt à domicile.

## D'autres ludothèques à repérer dans le département

La [CAF de la Sarthe tient un annuaire départemental](https://www.caf.fr/allocataires/caf-de-la-sarthe/offre-de-service/vie-personnelle/les-ludotheques). Parmi les coordonnées répertoriées:

- **Allonnes**, rue Françoise-Dolto: 02 43 80 56 86.
- **La Flèche**, Terre de jeux, 27 rue Grollier: 02 43 94 08 99.
- **Le Mans**, Planet jeux, 10 rue de Funay: 02 43 23 94 81.
- **Montval-sur-Loir**, ludothèque municipale, 2 place Clemenceau: 02 43 38 03 35.
- **La Suze-sur-Sarthe**, Récréajeux, rue Maurice-Lautreil: 02 43 88 71 93.
- **Connerré**, ludothèque municipale, 2 rue Faidherbe: 02 43 89 46 90.

L'annuaire mentionne aussi des structures au Lude, à Marigné-Laillé, à Mézières-sous-Lavardin et à Auvers-le-Hamon. Ces coordonnées constituent des pistes: contactez les établissements pour confirmer leur activité actuelle, leurs horaires et leurs modalités d'accueil.

## Comment préparer sa première visite ?

Commencez par une séance de jeu sur place pour découvrir les collections et demander conseil à l'équipe. Avec un tout-petit, renseignez-vous sur les espaces d'éveil et les règles d'accompagnement. Pour les enfants plus grands, notre [comparatif de quatre jeux de cartes en famille](https://www.fam-space.fr/cadeaux/guides/jeux-de-cartes-en-famille-pearls-tucano-coloretto-ou-onix/) donne des idées adaptées à différents âges et nombres de joueurs, sans garantir leur présence en ludothèque.

Si vous souhaitez emprunter, vérifiez le prix de l'inscription, le nombre de jeux autorisés, la durée du prêt et les règles en cas de pièce manquante. Pensez aussi aux justificatifs nécessaires pour obtenir une carte dès la première visite.

Pendant les vacances scolaires, consultez les horaires et le programme des animations: certains établissements modifient leurs jours d'ouverture ou proposent des ateliers sur inscription.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/ludotheques-dans-le-gers-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques dans le Gers: où jouer et emprunter des jeux en famille | vie-pratique | Auch, Gers, Occitanie
- /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Grand Nancy: où jouer en famille et emprunter des jeux | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ? | vie-pratique | Val-de-Marne, Île-de-France
- /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | Ludothèque du Choletais: jouer sur place et emprunter en famille | parentalite | Cholet, Maine-et-Loire, Pays de la Loire
- /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | Ludothèques autour de Dinan: emprunter des jeux pour la maison | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/emprunter-des-jeux-a-tours-mirabeau-ou-la-maison-des-jeux/ | Emprunter des jeux à Tours: Mirabeau ou la Maison des Jeux? | vie-pratique | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/vie-pratique/ludotheque-ricochet-a-sainte-sigolene-jouer-et-emprunter-en-famille/ | Ludothèque Ricochet à Sainte-Sigolène: jouer et emprunter en famille | vie-pratique | Sainte-Sigolène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/activites/visiter-le-nouveau-musee-m24-au-mans-en-famille-billets-parcours-et-circuit/ | Visiter le nouveau musée M24 au Mans en famille: billets, parcours et circuit | activites | Le Mans, Sarthe, Pays de la Loire
- /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | Halloween 2026 au Zoo de La Flèche: tarifs, jeux et entrée offerte aux enfants déguisés | evenements | La Flèche, Sarthe, Pays de la Loire
- /articles/evenements/cirque-de-noel-2026-au-mans-horaires-tarifs-et-seance-a-choisir-avec-des-enfants/ | Cirque de Noël 2026 au Mans: horaires, tarifs et séance à choisir avec des enfants | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/voyages/le-mans-sans-voiture-avec-des-enfants-ou-dormir-et-comment-organiser-un-week-end/ | Le Mans sans voiture avec des enfants: où dormir et comment organiser un week-end | voyages | Le Mans, Sarthe, Pays de la Loire
- /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | Zoo de La Flèche en famille: tarifs 2026, durée et conseils de visite | sorties | La Flèche, Sarthe, Pays de la Loire
- /articles/evenements/le-mans-ete-bord-huisne-2026-famille/ | Le Mans l’été au bord de l’Huisne 2026: une sortie gratuite en famille | evenements | Le Mans, Sarthe, Pays de la Loire
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/arriver-a-ajaccio-en-famille-sans-voiture-navette-taxi-et-bagages/ | Arriver à Ajaccio en famille sans voiture: navette, taxi et bagages | vie-pratique | Ajaccio, Corse-du-Sud, Corse
- /articles/vie-pratique/montlucon-sans-voiture-bus-maelis-et-transport-a-la-demande-en-famille/ | Montluçon sans voiture: bus Maelis et transport à la demande en famille | vie-pratique | Montluçon, Allier, Auvergne-Rhône-Alpes
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne

### Historique Radar lié

- opportunity | /articles/evenements/halloween-2026-au-zoo-de-la-fleche-entree-offerte-aux-enfants-deguises/ | 2026-10-25T20:27:07.814Z
- refresh | /articles/parentalite/ludotheque-du-choletais-jouer-sur-place-et-emprunter-en-famille/ | 2026-11-10T03:33:47.847Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-11T22:30:20.462Z
- refresh | /articles/vie-pratique/ludotheques-autour-de-dinan-emprunter-des-jeux-pour-la-maison/ | 2026-11-26T09:34:30.693Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-09T12:50:22.314Z
- refresh | /articles/parentalite/ludotheques-du-grand-nancy-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-11-24T19:32:32.814Z
- refresh | /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | 2026-12-11T09:27:28.259Z
- refresh | /articles/activites/visiter-le-nouveau-musee-m24-au-mans-en-famille-billets-parcours-et-circuit/ | 2026-11-12T15:31:32.777Z
- refresh | /articles/sorties/zoo-de-la-fleche-en-famille-tarifs-2026-duree-et-conseils-de-visite/ | 2026-12-02T20:37:30.816Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
