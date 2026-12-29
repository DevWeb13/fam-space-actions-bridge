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
title: "Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement"
subtitle: Les solutions proposées autour de Vannes, Locminé et Lorient, avec ou sans jardin
summary: "Composteur gratuit, aide de 20 €, compostage partagé ou collecte des déchets alimentaires: découvrez les dispositifs de trois collectivités du Morbihan."
slug: compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement
status: published
publishedAt: 2026-12-13T19:59:57+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Morbihan
  region: Bretagne
topic:
  key: maison|morbihan|compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement|2026
  keywords:
    - composteur gratuit Morbihan
    - compostage Vannes
    - aide composteur Lorient
    - biodéchets Centre Morbihan
image:
  src: /images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement.webp
  alt: Composteur en bois ouvert contenant des matières organiques et des outils de brassage, image d’illustration
sources:
  - title: "Golfe du Morbihan Vannes Agglomération: compostage"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/
  - title: "Centre Morbihan Communauté: trier mes déchets alimentaires"
    url: https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/
  - title: "Lorient Agglomération: aide à l'achat d'un composteur"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=923
  - title: "Lorient Agglomération: FAQ déchets"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=622
  - title: "Service Public: ordures ménagères"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F16217
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(12)/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/index.md
  targetSha: 4c913f46cfbd2f8ce132cccf579ca472fb8bb17b
  targetUrl: /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/
  decision: Selon sa commune et son logement, savoir où obtenir un composteur gratuit ou aidé dans le Morbihan, et quelle solution utiliser sans jardin, sans être renvoyé vers sa mairie pour les territoires déjà couverts par un dispositif public.
  affiliationPotential: "Absence d'affiliation naturelle: service public local, aucun hébergement ni billet à réserver."
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: uncertain
    basis: "Visibilité récente : 25 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-17
    peakEnd: 2026-12-19
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 25
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 2
    focusQueries:
      - don de compost
      - compost gratuit autour de moi
      - composteur gratuit mairie
---

## Mission retenue
Refresh de l'article compostage dans le Morbihan: l'étendre aux territoires qu'il cite en conclusion sans leur donner de réponse, Auray Quiberon Terre Atlantique, Pontivy Communauté et, si le dispositif particuliers actuel est confirmé, Ploërmel Communauté.

## Pourquoi cette mission
Chute rapide d'impressions (25 puis 4) au signal incertain: la cause n'est pas établie, mais la lacune est indépendante et vérifiée. L'article départemental ne couvre que Vannes, Locminé et Lorient, puis renvoie les lecteurs de Pontivy, Auray et Ploërmel vers leur mairie alors que ces collectivités proposent déjà un composteur gratuit. Les requêtes vues cherchent justement un composteur gratuit près de chez soi. Le Jardin botanique de Guyane, premier en chute rapide, a été écarté: article mis à jour le 27 décembre, horaires et tarifs inchangés sur le site officiel, aucune amélioration réelle à apporter.

## Décision du lecteur
Selon sa commune et son logement, savoir où obtenir un composteur gratuit ou aidé dans le Morbihan, et quelle solution utiliser sans jardin, sans être renvoyé vers sa mairie pour les territoires déjà couverts par un dispositif public.

## Faits à traiter
- Ajouter Auray Quiberon Terre Atlantique: composteur individuel gratuit avec bioseau et aérateur, formation de 45 minutes obligatoire avant remise, justificatif de domicile ou pass déchèterie, inscriptions ouvertes 3 mois avant chaque distribution, dates mensuelles en 2027 à partir du 20 janvier selon la page officielle Je vis ici. Préciser le lieu de chaque session seulement s'il est confirmé pour la date citée, sinon renvoyer à la page d'inscription.
- Ajouter Pontivy Communauté: un composteur gratuit par foyer, distribution collective mensuelle au Centre Technique Intercommunal avec sensibilisation, inscription préalable; vérifier le canal d'inscription actuel et le contact avant de les écrire, le règlement de collecte mentionne une inscription par téléphone sans numéro dans l'extrait consulté.
- Ploërmel Communauté: ne l'ajouter que si la page particuliers actuelle confirme la mise à disposition gratuite du kit et son périmètre exact (les communes du nord relèvent d'une autre collectivité, le SMICTOM Centre-Ouest 35, selon le guide redevance); sinon garder un renvoi ciblé avec le contact déchets 02 97 73 20 96. Ne pas confondre avec la vente de composteurs aux professionnels.
- Préserver intégralement les trois dispositifs existants vérifiés: permanence du jeudi à Theix-Noyalo et compostage partagé autour de Vannes, formation et bioseau à Centre Morbihan Communauté, aide de 20 € et bac vert à Lorient, ainsi que les conseils de démarrage.
- Retirer la mention du 24 décembre 2026, déjà passée; conserver l'horaire réduit du jeudi 31 décembre 2026 tant qu'il n'est pas passé au moment de la rédaction, puis le retirer s'il est échu.
- Mettre à jour le sous-titre et le résumé s'ils ne mentionnent que trois collectivités, sans promettre une couverture exhaustive du département: les autres intercommunalités restent à vérifier auprès du service déchets local.

## Sources de départ
- Auray Quiberon Terre Atlantique, page Je vis ici: https://www.je-vis-ici.fr/agenda/formation-compostage-et-distribution-composteur-11/
- Pontivy Communauté, règlement de collecte: https://www.pontivy-communaute.bzh/medias/2024/01/Reglement-de-collecte.pdf
- Ploërmel Communauté, guide redevance déchets particuliers: https://www.ploermelcommunaute.bzh/wp-content/uploads/2025/03/Guide-Redevance-Dechets-V2-Mars-2025-1.pdf
- Sources déjà dans l'article pour Vannes, Centre Morbihan Communauté, Lorient, Service Public et ADEME: les revérifier avant de les conserver.

## Affiliation
Absence d'affiliation naturelle: service public local, aucun hébergement ni billet à réserver. Ne pas ajouter de lien partenaire.

## Continuations internes
Aucune piste interne utile repérée dans le catalogue fourni; ne pas forcer de maillage.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(12)/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/index.md

---
title: "Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement"
subtitle: Les solutions proposées autour de Vannes, Locminé et Lorient, avec ou sans jardin
summary: "Composteur gratuit, aide de 20 €, compostage partagé ou collecte des déchets alimentaires: découvrez les dispositifs de trois collectivités du Morbihan."
slug: compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement
status: published
publishedAt: 2026-12-13T19:59:57+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Morbihan
  region: Bretagne
topic:
  key: maison|morbihan|compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement|2026
  keywords:
    - composteur gratuit Morbihan
    - compostage Vannes
    - aide composteur Lorient
    - biodéchets Centre Morbihan
image:
  src: "/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement.webp"
  alt: "Composteur en bois ouvert contenant des matières organiques et des outils de brassage, image d’illustration"
sources:
  - title: "Golfe du Morbihan Vannes Agglomération: compostage"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/
  - title: "Centre Morbihan Communauté: trier mes déchets alimentaires"
    url: https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/
  - title: "Lorient Agglomération: aide à l'achat d'un composteur"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=923
  - title: "Lorient Agglomération: FAQ déchets"
    url: https://www.lorient-agglo.bzh/index.php?L=2&id=622
  - title: "Service Public: ordures ménagères"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F16217
  - title: "ADEME: cinq règles pour réussir son compost"
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
---

Avant d'acheter un composteur dans le Morbihan, renseignez-vous auprès de votre intercommunalité. Certaines en fournissent gratuitement, d'autres participent au prix d'achat. Et si vous vivez en appartement, il existe des solutions qui ne nécessitent ni jardin ni balcon.

Depuis le 1er janvier 2024, les ménages doivent séparer leurs biodéchets des ordures résiduelles. Comme le précise [Service Public](https://www.service-public.gouv.fr/particuliers/vosdroits/F16217), les collectivités organisent les dispositifs permettant ce tri. Il ne s'agit donc pas d'une obligation générale d'installer un composteur chez soi.

## Autour de Vannes: un composteur gratuit sans rendez-vous

<!-- article-image-body:01 -->

![Exemple de site de compostage partagé de la résidence Symphonie du Sicoval, hors Morbihan](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-01.webp)

*Photo: [Jérémy Gourdin](https://commons.wikimedia.org/wiki/File:Site_de_compostage_partag%C3%A9.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les habitants de Golfe du Morbihan Vannes Agglomération qui disposent d'un jardin peuvent obtenir gratuitement un composteur individuel.

La [page compostage de l'agglomération](https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/dechets/compostage/) propose deux modalités de retrait: une permanence sans inscription ou une distribution organisée sur réservation, notamment à l'occasion d'ateliers de jardinage.

La permanence se tient le jeudi de **15 h 30 à 18 h 30**, au centre d'exploitation des déchets, rue Jean Guyomarc'h, zone d'activités Saint-Léonard à Theix-Noyalo. Les 24 et 31 décembre 2026, la permanence se termine exceptionnellement à 16 h 30. Consultez la page avant de partir.

Si vous habitez en immeuble, l'agglomération peut accompagner l'installation d'un composteur partagé lorsque les espaces verts et l'organisation de la résidence le permettent. Le projet nécessite notamment l'accord des responsables de l'immeuble et la participation de résidents volontaires.

Pour les logements sans jardin, plus de 150 points de dépôt des déchets alimentaires sont annoncés dans plusieurs communes, dont Vannes, Saint-Avé, Séné et Sarzeau. Une carte sur la page de l'agglomération permet de repérer les équipements. Pour un projet de compostage partagé, contactez le **02 97 68 33 81**.

## Autour de Locminé: un composteur et un bioseau après une formation

<!-- article-image-body:02 -->

![Pichet réutilisé pour transporter les déchets alimentaires vers un composteur, exemple de récipient domestique](/images/articles/2026/12/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement-body-02.webp)

*Photo: [cogdogblog](https://commons.wikimedia.org/wiki/File:Compost_Transport_Receptacle_(4556918630).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

[Centre Morbihan Communauté](https://www.centremorbihancommunaute.bzh/vivre/dechets/trier-mes-dechets-alimentaires/) propose aux habitants de maisons avec jardin un composteur et un bioseau gratuits. Le bioseau est le petit récipient qui permet de transporter les déchets de la cuisine jusqu'au composteur.

Pour bénéficier du dispositif:

- Inscrivez-vous depuis la page de la collectivité.
- Munissez-vous d'un justificatif de domicile.
- Participez à une initiation d'environ 30 minutes avant de récupérer le matériel.

Un seul composteur est attribué par foyer. Si vous compostez déjà, vous pouvez demander uniquement un bioseau.

Sans jardin, la collectivité propose des sites de compostage partagé ou des conteneurs dédiés aux déchets alimentaires dans certaines zones d'habitat dense. La collectivité fournit également un bioseau aux habitants qui utilisent ces conteneurs. Les cartes et les consignes sont accessibles sur son site. Le service prévention des déchets peut vous orienter au **02 97 60 43 42** ou à **rienajeter@cmc.bzh**.

## Autour de Lorient: une aide de 20 € si vous achetez un composteur

Lorient Agglomération fonctionne différemment. Son [formulaire d'aide à l'achat](https://www.lorient-agglo.bzh/index.php?L=2&id=923) prévoit une participation de **20 €**, dans la limite de 80 % de financement public.

Vous choisissez le volume et le matériau du composteur. Les accessoires, le montage et la livraison restent à votre charge. L'aide est limitée à un versement par foyer, avec un délai de dix ans avant une nouvelle demande. Consultez les conditions du formulaire avant l'achat.

Vous pouvez également utiliser le bac à couvercle vert pour les déchets alimentaires. Il reste utile même si vous compostez chez vous, notamment pour certains restes difficiles à traiter dans un composteur domestique, comme les os ou les coquillages.

Attention: les tontes et autres déchets du jardin ne doivent pas être déposés dans ce bac. La [FAQ déchets de Lorient Agglomération](https://www.lorient-agglo.bzh/index.php?L=2&id=622) détaille les consignes de tri et les démarches relatives aux équipements de collecte.

## Bien démarrer sans odeurs ni matériel superflu

Si vous avez choisi le compostage domestique, gardez une réserve de feuilles mortes ou de petites branches broyées près du composteur. Ces matières sèches complètent les déchets humides de cuisine et favorisent la circulation de l'air.

L'[ADEME recommande](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost) de mélanger les apports, de brasser régulièrement et de surveiller l'humidité. Si le compost est détrempé, ajoutez des matières sèches; s'il est trop sec, humidifiez-le légèrement.

Les enfants peuvent participer en déposant les épluchures avec un adulte ou en ajoutant des feuilles sèches. Pour un composteur collectif ou un bac de collecte, suivez plutôt les consignes affichées sur place: tous les dispositifs n'acceptent pas les mêmes déchets.

Vous habitez ailleurs dans le Morbihan, par exemple autour de Pontivy, d'Auray ou de Ploërmel? Ces trois dispositifs ne s'appliquent pas automatiquement à votre commune. Contactez votre mairie ou le service déchets de votre intercommunalité pour connaître les équipements disponibles à votre adresse avant d'engager une dépense.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/maison/composteur-gratuit-a-laval-agglomeration-quelle-solution-pour-votre-logement/ | Composteur gratuit à Laval Agglomération: quelle solution pour votre logement ? | maison | Laval, Mayenne, Pays de la Loire
- /articles/maison/fsl-dans-le-morbihan-jusqu-a-1-200-pour-entrer-dans-un-logement/ | FSL dans le Morbihan: jusqu'à 1 200 € pour entrer dans un logement | maison | Vannes, Morbihan, Bretagne
- /articles/maison/composteur-gratuit-a-orleans-metropole-comment-en-profiter-en-2026/ | Composteur gratuit à Orléans Métropole: comment en profiter en 2026 | maison | Orléans, Loiret, Centre-Val de Loire
- /articles/maison/composter-dans-les-pyrenees-orientales-quelles-solutions-pour-votre-logement/ | Composter dans les Pyrénées-Orientales: quelles solutions pour votre logement ? | maison | Pyrénées-Orientales, Occitanie
- /articles/maison/composter-en-famille-au-pays-basque-quelle-solution-choisir-selon-son-logement/ | Composter en famille au Pays Basque: quelle solution choisir selon son logement ? | maison | Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/maison/composteur-gratuit-a-bordeaux-metropole-que-choisir-selon-son-logement/ | Composteur gratuit à Bordeaux Métropole: que choisir selon son logement? | maison | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/cuisine/huitres-du-morbihan-en-famille-ostreapolis-degustation-et-version-gratinee/ | Huîtres du Morbihan en famille: Ostréapolis, dégustation et version gratinée | cuisine | Le Tour-du-Parc, Morbihan, Bretagne
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne
- /articles/activites/les-alignements-de-carnac-en-famille-comprendre-les-menhirs-et-choisir-sa-visite/ | Les alignements de Carnac en famille: comprendre les menhirs et choisir sa visite | activites | Carnac, Morbihan, Bretagne
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/activites/nuits-de-branfere-2026-preparer-une-sortie-en-famille-dans-le-morbihan/ | Nuits de Branféré 2026: préparer une sortie en famille dans le Morbihan | activites | Le Guerno, Morbihan, Bretagne
- /articles/evenements/semaine-du-golfe-2027-en-famille-ou-voir-les-bateaux/ | Semaine du Golfe 2027 en famille: où voir les bateaux ? | evenements | Morbihan, Bretagne
- /articles/voyages/belle-ile-en-mer-en-famille-sans-voiture-ferry-et-deplacements/ | Belle-Île-en-Mer en famille sans voiture: ferry et déplacements | voyages | Le Palais, Morbihan, Bretagne
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/sorties/cite-de-la-voile-eric-tabarly-en-famille-quel-parcours-selon-l-age/ | Cité de la Voile Éric Tabarly en famille: quel parcours selon l'âge? | sorties | Lorient, Morbihan, Bretagne
- /articles/maison/demenager-a-dijon-en-famille-camion-ecole-et-prime-caf/ | Déménager à Dijon en famille: camion, école et prime CAF | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/logement-froid-ou-factures-d-energie-trop-lourdes-dans-les-yvelines-qui-appeler-selon-votre-situation/ | Logement froid ou factures d'énergie trop lourdes dans les Yvelines: qui appeler selon votre situation ? | maison | Yvelines, Île-de-France
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/maison/debroussailler-sa-maison-en-corse-du-sud-les-50-metres-le-voisin-et-le-bon-moment/ | Débroussailler sa maison en Corse-du-Sud: les 50 mètres, le voisin et le bon moment | maison | Corse-du-Sud, Corse

### Historique Radar lié

- refresh | /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | 2026-12-26T20:22:19.606Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z
- refresh | /articles/evenements/semaine-du-golfe-2027-en-famille-ou-voir-les-bateaux/ | 2026-11-22T21:32:12.761Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/voyages/belle-ile-en-mer-en-famille-sans-voiture-ferry-et-deplacements/ | 2026-11-11T14:37:08.889Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
