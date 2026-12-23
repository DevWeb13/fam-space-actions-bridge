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

- **Hébergement:** `booking.com`, `expedia.fr`, `agoda.com`; secours: `hotels.com`, `trip.com`.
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
title: "Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial"
subtitle: Des temps d'échange autour de l'éducation, des émotions et de la communication avec les enfants.
summary: À Mulhouse, la Maison pour les parents propose des ateliers de soutien à la parentalité. Découvrez les thèmes abordés et les contacts pour participer.
slug: maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial
status: published
publishedAt: 2026-12-01T03:06:21+01:00
updatedAt: null
category: parentalite
readingTime: 2
location:
  city: Mulhouse
  department: Haut-Rhin
  region: Grand Est
topic:
  key: parentalite|mulhouse|maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial|2026
  keywords:
    - Maison pour les parents Mulhouse
    - soutien parentalité Mulhouse
    - ateliers parents Haut-Rhin
image:
  src: /images/articles/2026/12/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial.webp
  alt: Vue du centre de Mulhouse depuis le Rebberg, avec le temple Saint-Étienne et la tour de l’Europe
sources:
  - title: "Ville de Mulhouse: convention entre le CCAS et la CAF"
    url: https://www.mulhouse.fr/actes-administratifs/deliberation-2026-16/
  - title: "Réseau parents 68: atelier sur les émotions"
    url: https://reseauparents68.fr/evenement/mercredis-nature-en-famille-2/
  - title: "Réseau parents 68: atelier sur la charge mentale"
    url: https://reseauparents68.fr/evenement/ateliers-parents-accompagner-mon-enfant-au-quotidien-2/
  - title: "Ville de Mulhouse: contacts du CCAS"
    url: https://www.mulhouse.fr/sante-solidarite-egalite/ccas/
  - title: "Mulhouse Alsace Agglomération: accueils enfants-parents"
    url: https://www.m2a.fr/enfance-jeunesse/petite-enfance/accueils-enfants-parents/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/index.md
  targetSha: 6619c24301371dea0435bf958a93feb88886ddb9
  targetUrl: /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/
  decision: Savoir quand et comment se présenter à la Maison pour les parents de Mulhouse, avec ou sans rendez-vous, et qui peut y être accueilli
  affiliationPotential: "Aucune affiliation naturelle: service public de soutien à la parentalité, sans déplacement ni réservation commerciale"
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 11 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-15
    peakEnd: 2026-12-17
    recentStart: 2026-12-19
    recentEnd: 2026-12-21
    peakImpressions: 32
    recentImpressions: 11
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.2
    focusQueries:
      - maison pour les parents mulhouse
      - maison des parents mulhouse
      - maison de la parentalité
      - oui les deux svp
      - расскажи про первый вариант
---

## Mission retenue
Refresh de l'article sur la Maison pour les parents à Mulhouse. L'article actuel, publié le 1er décembre 2026, ne présente que deux ateliers des 4 et 5 décembre, déjà passés, et invite le lecteur à se renseigner lui-même sur les horaires d'accueil, les rendez-vous individuels et l'accès depuis une commune voisine. Il précise même que seule la gratuité des deux ateliers cités est confirmée.

## Pourquoi cette mission
Candidat rapidDrop du snapshot du 23 décembre 2026, signal uncertain: 32 impressions du 15 au 17 décembre, puis 11 du 19 au 21 décembre, requêtes « maison pour les parents mulhouse » et « maison des parents mulhouse ». La chute seule ne justifie rien, mais la lacune est indépendante et vérifiée: Mulhouse Alsace Agglomération a publié le 10 décembre 2026, après l'article, les informations pratiques qui manquent. Les articles rapidDrop examinés avant celui-ci n'offraient pas d'amélioration aussi nette: Moriani est récent et déjà complet sur tailles, tarifs et horaires d'hiver, Moissac repose sur des requêtes génériques et une saison de Chasselas passée, les LAEP d'Eure-et-Loir donnent déjà adresses et créneaux vérifiés le 5 décembre.

## Décision du lecteur
Le parent doit pouvoir décider s'il se présente sans rendez-vous le lundi, s'il prend rendez-vous un autre jour, s'il peut venir avec son enfant ou entre adultes, et s'il est concerné alors qu'il habite une autre commune de l'agglomération.

## Faits à traiter
À ajouter depuis la source officielle m2A du 10 décembre 2026: accueil gratuit du lundi au vendredi, ouvert aux parents d'enfants de 0 à 25 ans et aux futurs parents du territoire de m2A; permanences sans rendez-vous le lundi de 10 h à 12 h et de 13 h 30 à 16 h 30; accueil sur rendez-vous du mardi au vendredi de 9 h à 12 h et de 13 h à 17 h; adresse 20 avenue Kennedy, 68100 Mulhouse; contact 03 69 77 66 26 et chloe.forthoffer@mulhouse-alsace.fr; possibilité de venir avec son enfant, seul ou entre adultes; ateliers gratuits aux thèmes variés, programmation évolutive, sans inventer de dates de janvier non publiées. Retirer ou reléguer en exemples passés les ateliers des 4 et 5 décembre. Préserver la distinction utile avec les accueils enfants-parents de l'agglomération et le renvoi au guide LAEP. Ne pas affirmer d'horaires de vacances de fin d'année non publiés: inviter à confirmer avant de se déplacer pendant cette période.

## Sources de départ
- Mulhouse Alsace Agglomération, m2A le mag, 10 décembre 2026: https://mag.mulhouse-alsace.fr/la-maison-pour-les-parents-un-lieu-daccueil-bienveillant-pour-les-familles-de-lagglomeration/
- Sources déjà citées dans l'article: délibération de la Ville de Mulhouse du 13 octobre 2026, Réseau parents 68, CCAS de Mulhouse.

## Affiliation
Aucune affiliation naturelle. Ne pas ajouter d'hébergement ni d'offre commerciale à un service public de parentalité.

## Continuations internes
Conserver le relais vers le guide général des lieux d'accueil enfants-parents pour les parents de tout-petits cherchant un lieu de jeu, sans redévelopper ce sujet ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/index.md

---
title: "Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial"
subtitle: Des temps d'échange autour de l'éducation, des émotions et de la communication avec les enfants.
summary: À Mulhouse, la Maison pour les parents propose des ateliers de soutien à la parentalité. Découvrez les thèmes abordés et les contacts pour participer.
slug: maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial
status: published
publishedAt: 2026-12-01T03:06:21+01:00
updatedAt: null
category: parentalite
readingTime: 2
location:
  city: Mulhouse
  department: Haut-Rhin
  region: Grand Est
topic:
  key: parentalite|mulhouse|maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial|2026
  keywords:
    - Maison pour les parents Mulhouse
    - soutien parentalité Mulhouse
    - ateliers parents Haut-Rhin
image:
  src: "/images/articles/2026/12/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial.webp"
  alt: "Vue du centre de Mulhouse depuis le Rebberg, avec le temple Saint-Étienne et la tour de l’Europe"
sources:
  - title: "Ville de Mulhouse: convention entre le CCAS et la CAF"
    url: https://www.mulhouse.fr/actes-administratifs/deliberation-2026-16/
  - title: "Réseau parents 68: atelier sur les émotions"
    url: https://reseauparents68.fr/evenement/mercredis-nature-en-famille-2/
  - title: "Réseau parents 68: atelier sur la charge mentale"
    url: https://reseauparents68.fr/evenement/ateliers-parents-accompagner-mon-enfant-au-quotidien-2/
  - title: "Ville de Mulhouse: contacts du CCAS"
    url: https://www.mulhouse.fr/sante-solidarite-egalite/ccas/
  - title: "Mulhouse Alsace Agglomération: accueils enfants-parents"
    url: https://www.m2a.fr/enfance-jeunesse/petite-enfance/accueils-enfants-parents/
---

Comment réagir quand les disputes se multiplient à la maison? Comment poser des limites sans passer la soirée à négocier? À Mulhouse, dans le Haut-Rhin, la Maison pour les parents propose notamment des rencontres collectives pour réfléchir à ces questions éducatives avec d'autres adultes. La Ville a publié le 13 octobre 2026 une [délibération relative au partenariat entre le CCAS et la CAF du Haut-Rhin](https://www.mulhouse.fr/actes-administratifs/deliberation-2026-16/) concernant cette structure.

## Des ateliers qui partent du quotidien des parents

Les rencontres abordent aussi bien la relation avec l'enfant que les difficultés rencontrées par les adultes eux-mêmes. Il ne s'agit pas de cours scolaires pour les enfants, mais de groupes d'échange destinés aux parents.

Deux ateliers annoncés pour décembre 2026 illustrent les thèmes abordés:

- Le [4 décembre, de 14 h à 16 h](https://reseauparents68.fr/evenement/mercredis-nature-en-famille-2/), une rencontre consacrée aux émotions des adultes et à l'accompagnement de celles des enfants, notamment lorsqu'ils ont des besoins spécifiques.
- Le [5 décembre, de 9 h 30 à 11 h 30](https://reseauparents68.fr/evenement/ateliers-parents-accompagner-mon-enfant-au-quotidien-2/), un atelier autour de la pression du quotidien, des règles de vie et du dialogue familial.

Ces exemples donnent une idée des sujets traités. Les annonces visent les parents de jeunes enfants et d'adolescents. Elles sont gratuites, mais nécessitent une inscription préalable. Pour les dates suivantes, demandez le programme actualisé à l'équipe.

## Comment contacter la Maison pour les parents?

Les ateliers annoncés se déroulent au 20, avenue du Président Kennedy, à Mulhouse. Le contact d'inscription publié par le Réseau parents 68 est chloe.forthoffer@mulhouse-alsace.fr.

Pour connaître les autres formes d'accompagnement proposées, vous pouvez également joindre le service Famille, Prévention et Parentalité du [CCAS de Mulhouse](https://www.mulhouse.fr/sante-solidarite-egalite/ccas/) au 03 89 32 68 37.

Avant de vous déplacer en dehors d'un atelier, renseignez-vous auprès du service sur les horaires d'accueil, les possibilités de rendez-vous individuel et les conditions d'accès si vous habitez une commune voisine. Seule la gratuité des deux ateliers cités est confirmée ici.

## Quel accompagnement choisir selon votre situation?

Si vous cherchez avant tout un endroit où rencontrer d'autres familles avec votre tout-petit, les [accueils enfants-parents de Mulhouse Alsace Agglomération](https://www.m2a.fr/enfance-jeunesse/petite-enfance/accueils-enfants-parents/) proposent des moments de jeu et de rencontre en présence de professionnels de la petite enfance. Leur fonctionnement diffère des groupes consacrés aux questions éducatives des adultes. Notre [guide des lieux d'accueil enfants-parents](https://www.fam-space.fr/articles/parentalite/laep-enfants-parents-gratuit-sans-inscription/) explique comment se déroule une première visite.

Si vous recherchez plutôt un accompagnement individuel, le service parentalité du CCAS peut être votre premier interlocuteur pour identifier une structure adaptée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/ | Mulhouse: trois musées gratuits pour une journée culturelle avec des enfants | bons-plans | Mulhouse, Haut-Rhin, Grand Est
- /articles/parentalite/l-ilot-des-familles-a-tarbes-quels-ateliers-pour-les-parents-d-enfants-de-0-a-6-ans/ | L'îlot des Familles à Tarbes: quels ateliers pour les parents d'enfants de 0 à 6 ans? | parentalite | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/voyages/mulhouse-sans-voiture-avec-des-enfants-comment-organiser-2-jours/ | Mulhouse sans voiture avec des enfants: comment organiser 2 jours | voyages | Mulhouse, Haut-Rhin, Grand Est
- /articles/sorties/cite-du-train-a-mulhouse-en-famille-que-voir-selon-l-age/ | Cité du Train à Mulhouse en famille: que voir selon l’âge ? | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles | parentalite | Les Pennes-Mirabeau, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | Marché de Noël de Mulhouse 2026 en famille: horaires, étoffe et animations | evenements | Mulhouse, Haut-Rhin, Grand Est
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/cuisine/atelier-chocolat-a-colmar-avec-des-enfants-fabriquer-sa-tablette-chez-choco-story/ | Atelier chocolat à Colmar avec des enfants: fabriquer sa tablette chez Choco-Story | cuisine | Colmar, Haut-Rhin, Grand Est
- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/activites/musee-unterlinden-en-famille-partir-a-la-rencontre-des-monstres-a-colmar/ | Musée Unterlinden en famille: partir à la rencontre des monstres à Colmar | activites | Colmar, Haut-Rhin, Grand Est
- /articles/maison/humidite-et-moisissures-en-hiver-dans-le-haut-rhin-que-faire-et-qui-contacter/ | Humidité et moisissures en hiver dans le Haut-Rhin: que faire et qui contacter ? | maison | Haut-Rhin, Grand Est
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/festival-du-livre-de-colmar-2026-en-famille-dates-ateliers-et-acces/ | Festival du Livre de Colmar 2026 en famille: dates, horaires et animations jeunesse | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | Colmar avec des enfants quand il pleut: quel musée choisir ? | vie-pratique | Colmar, Haut-Rhin, Grand Est
- /articles/activites/noel-2026-a-l-ecomusee-d-alsace-en-famille-quand-venir-et-que-prevoir/ | Noël 2026 à l'Écomusée d'Alsace en famille: quand venir et que prévoir? | activites | Ungersheim, Haut-Rhin, Grand Est
- /articles/evenements/repto-terra-expo-a-colmar-faut-il-y-aller-avec-des-enfants/ | Repto Terra Expo à Colmar: faut-il y aller avec des enfants? | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/sorties/parc-du-petit-prince-faut-il-prevoir-une-journee-entiere-avec-de-jeunes-enfants/ | Parc du Petit Prince: faut-il prévoir une journée entière avec de jeunes enfants? | sorties | Ungersheim, Haut-Rhin, Grand Est
- /articles/voyages/marches-de-noel-de-colmar-avec-des-enfants-en-2026-1-ou-2-jours-et-ou-dormir/ | Marchés de Noël de Colmar avec des enfants en 2026: 1 ou 2 jours et où dormir | voyages | Colmar, Haut-Rhin, Grand Est
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | 2026-10-23T12:33:36.649Z
- refresh | /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | 2026-11-10T12:29:29.138Z
- opportunity | /articles/evenements/festival-du-livre-de-colmar-2026-en-famille-dates-ateliers-et-acces/ | 2026-10-20T08:52:25.825Z
- refresh | /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | 2026-11-09T20:29:50.656Z
- refresh | /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | 2026-12-02T16:30:08.622Z
- opportunity | /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | 2026-10-19T09:37:22.517Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
