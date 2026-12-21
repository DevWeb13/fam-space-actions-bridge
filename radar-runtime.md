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
title: "Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles?"
subtitle: Des espaces de jeu et de rencontre pour les tout-petits accompagnés d'un proche
summary: Découvrez les LAEP en Essonne, les conditions d'accueil, cinq adresses et les horaires pour partager un moment avec votre tout-petit.
slug: lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles
status: published
publishedAt: 2026-12-09T03:00:50+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Essonne
  region: Île-de-France
topic:
  key: parentalite|essonne|lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles|2026
  keywords:
    - LAEP Essonne
    - lieu accueil enfants parents 91
    - sortir avec bébé Essonne
image:
  src: /images/articles/2026/12/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles.webp
  alt: Vue d'une rue à Angerville, commune de l'Essonne citée parmi les lieux d'accueil; photographie de contexte, non du LAEP
sources:
  - title: "CAF: les lieux d'accueil enfants-parents"
    url: https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "Cœur d'Essonne Agglomération: La Ribambelle"
    url: https://www.coeuressonne.fr/vos-services/petite-enfance/lieux-daccueil-enfants-parents-laep/
  - title: "Étampois Sud-Essonne: soutien à la parentalité"
    url: https://www.caese.fr/vos-services/petite-enfance/soutien-a-la-parentalite/
  - title: "Étampois Sud-Essonne: plaquette du Jardin en bullant"
    url: https://www.caese.fr/wp-content/uploads/2025/03/JardinEnBullant.pdf
  - title: "CAF: portail monenfant.fr"
    url: https://www.monenfant.fr/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/index.md
  targetSha: 8c164870e723df7be9fe2c88c6cba655f9cf3a22
  targetUrl: /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/
  decision: Un parent d'un tout-petit en Essonne trouve le LAEP le plus proche de chez lui, y compris à Massy et à Évry-Courcouronnes, avec le jour, l'horaire, l'âge accueilli et la fermeture pendant les vacances scolaires, sans devoir passer par un annuaire externe pour les deux grandes villes du nord et du centre du département.
  affiliationPotential: "Absence d'affiliation naturelle: service public de proximité gratuit, aucun hébergement ni billet à ajouter."
  gsc:
    retrievedAt: 2026-12-21T08:55:29.845Z
    dataThrough: 2026-12-19
    signal: uncertain
    basis: "Visibilité récente : 65 impressions sur trois jours, puis 22 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 1 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-14
    peakEnd: 2026-12-16
    recentStart: 2026-12-17
    recentEnd: 2026-12-19
    peakImpressions: 65
    recentImpressions: 22
    commonQueries: 1
    positionDelta: 0.989
    impressionRatio: 0.708
    focusQueries:
      - laep autour de moi
      - laep essonne
      - laep massy
      - laep evry
      - accueil enfants
---

## Mission retenue
Refresh de l'article LAEP en Essonne, publié le 9 décembre 2026. Il détaille cinq adresses au centre et au sud du département (La Ribambelle, Le Jardin en bullant), mais renvoie à monenfant.fr pour Massy, Palaiseau et Évry-Courcouronnes, alors que les recherches qui mènent à cette page visent notamment « laep massy » et « laep evry ».

## Pourquoi cette mission
Candidat en chute rapide du snapshot du jour, signal incertain: la baisse d'impressions ne prouve pas la cause, mais la lacune est indépendante et datée. La Ville de Massy a annoncé le 14 décembre 2026, après la publication de l'article, l'ouverture d'un LAEP à partir du 4 janvier 2027. L'article ne peut donc pas répondre à l'intention « laep massy ». Le LAEP d'Évry-Courcouronnes existe déjà et n'est pas détaillé non plus.

## Décision du lecteur
Le parent doit repartir en sachant quel accueil viser selon sa commune et son jour disponible, si son enfant a l'âge requis, et si le lieu ouvre pendant les vacances scolaires. À Massy, il doit comprendre que le service démarre le 4 janvier 2027 et ne pas se déplacer avant.

## Faits à traiter
- Ajouter Massy, d'après la page petite enfance de la Ville consultée le 21 décembre 2026: à partir du 4 janvier 2027, enfants de 0 à 4 ans accompagnés d'un parent, grand-parent ou adulte référent, accueil gratuit, sans inscription, anonyme et confidentiel, deux professionnelles présentes. Lundi de 14 h à 16 h au Relais Petite Enfance de Villaine, 22 allée Albert Thomas; mercredi de 9 h 30 à 11 h 30 au Relais Petite Enfance de Massy-Opéra, 5 rue de Montpellier. Les deux lieux sont fermés pendant les vacances scolaires et les jours fériés.
- Ajouter Évry-Courcouronnes, d'après l'annuaire officiel de la Ville mis à jour le 12 février 2026 et confirmé par la délibération municipale du 25 juin 2026: LAEP à la Maison des services publics Gisèle Halimi, 3 rue George Sand, lundi et mercredi de 9 h à 11 h 30, hors vacances scolaires. L'âge maximal n'est pas indiqué sur la page officielle consultée: ne pas l'affirmer sans vérification auprès du règlement ou de la Ville.
- Préserver les sections La Ribambelle et Le Jardin en bullant, y compris la divergence d'âge signalée pour ce dernier et le numéro à appeler. Revérifier l'adresse du mardi à Ollainville: l'article indique 5 rue de la Mairie, le guide petite enfance 2026 de Cœur d'Essonne indique 7 rue de la Mairie; trancher avec la page actuelle de l'agglomération avant de corriger.
- Mettre à jour le résumé et le nombre d'adresses annoncées, qui passerait de cinq à neuf créneaux, et garder le renvoi à monenfant.fr pour les autres communes, Palaiseau comprise.
- Rappeler que ces accueils ferment pendant les vacances scolaires, point utile à l'approche des congés de Noël, sans promettre d'ouverture pendant les fêtes.

## Sources de départ
- Ville de Massy, petite enfance et parentalité, section LAEP: https://www.ville-massy.fr/vivre/grandir/petite-enfance/
- Ville d'Évry-Courcouronnes, annuaire du lieu d'accueil enfants-parents: https://evrycourcouronnes.fr/annuaire/lieu-daccueil-parents-enfants/?taxonomy=directory-thematic&pdf=1
- Sources déjà présentes dans l'article: CAF, Cœur d'Essonne Agglomération, Étampois Sud-Essonne, monenfant.fr.

## Affiliation
Aucune. Service public gratuit et local, sans logique de déplacement ni de réservation.

## Continuations internes
- Garder le lien existant vers les sorties en famille en Essonne.
- Ne pas créer d'article séparé pour Massy ou Évry-Courcouronnes: cette page départementale doit porter les deux réponses.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(12)/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/index.md

---
title: "Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles?"
subtitle: Des espaces de jeu et de rencontre pour les tout-petits accompagnés d'un proche
summary: Découvrez les LAEP en Essonne, les conditions d'accueil, cinq adresses et les horaires pour partager un moment avec votre tout-petit.
slug: lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles
status: published
publishedAt: 2026-12-09T03:00:50+01:00
updatedAt: null
category: parentalite
readingTime: 3
location:
  city: ""
  department: Essonne
  region: Île-de-France
topic:
  key: parentalite|essonne|lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles|2026
  keywords:
    - LAEP Essonne
    - lieu accueil enfants parents 91
    - sortir avec bébé Essonne
image:
  src: "/images/articles/2026/12/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles.webp"
  alt: "Vue d'une rue à Angerville, commune de l'Essonne citée parmi les lieux d'accueil; photographie de contexte, non du LAEP"
sources:
  - title: "CAF: les lieux d'accueil enfants-parents"
    url: https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
  - title: "Cœur d'Essonne Agglomération: La Ribambelle"
    url: https://www.coeuressonne.fr/vos-services/petite-enfance/lieux-daccueil-enfants-parents-laep/
  - title: "Étampois Sud-Essonne: soutien à la parentalité"
    url: https://www.caese.fr/vos-services/petite-enfance/soutien-a-la-parentalite/
  - title: "Étampois Sud-Essonne: plaquette du Jardin en bullant"
    url: https://www.caese.fr/wp-content/uploads/2025/03/JardinEnBullant.pdf
  - title: "CAF: portail monenfant.fr"
    url: https://www.monenfant.fr/
---
<!-- article-image-credit -->
*Photo: [Lionel Allorge](https://commons.wikimedia.org/wiki/File:Angerville_(Essonne)_le_9_avril_2015_-_10.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Quand on passe une grande partie de la journée avec un bébé ou un jeune enfant, les occasions de rencontrer d'autres adultes ne sont pas toujours nombreuses. En Essonne, les **lieux d'accueil enfants-parents (LAEP)** permettent aux petits de jouer avec d'autres enfants et à leurs proches de rencontrer des familles ou d'échanger avec des accueillants.

## Comment se déroule une première visite?

Contrairement à une crèche, un LAEP ne garde pas votre enfant en votre absence. Vous restez avec lui pendant la visite. Il peut explorer les jeux à son rythme, revenir vers vous ou observer les autres enfants avant de participer.

Il n'y a pas de programme imposé ni d'obligation de parler de sa vie personnelle. Les accueillants sont disponibles pour échanger sur les questions du quotidien, comme le sommeil ou l'entrée à l'école, sans remplacer une consultation médicale.

Selon la [CAF](https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep), ces espaces reçoivent sans inscription les enfants de moins de six ans accompagnés d'un adulte familier, notamment un parent ou un grand-parent. Certains établissements accueillent des enfants plus jeunes uniquement. Les LAEP sont gratuits, avec parfois une petite participation demandée localement.

## Au centre de l'Essonne: La Ribambelle

Ce LAEP itinérant de Cœur d'Essonne Agglomération reçoit gratuitement les enfants de moins de quatre ans avec un proche, hors garde professionnelle. Les futurs parents peuvent aussi venir. Deux accueillants assurent les séances dans un cadre confidentiel.

Les créneaux habituels sont de **8h45 à 11h45**:

- Mardi à Ollainville, 5 rue de la Mairie, entrée derrière la Maison pour tous.
- Mercredi à Égly, à la crèche rue Théophile-Le-Tiec, en remplacement provisoire du site d'Arpajon.
- Jeudi à Cheptainville, 3 route de Marolles, au premier étage de la crèche collective.

Au 9 décembre 2026, le transfert du mercredi vers Égly reste annoncé jusqu'à nouvel ordre. Consultez la [page de La Ribambelle](https://www.coeuressonne.fr/vos-services/petite-enfance/lieux-daccueil-enfants-parents-laep/) avant votre visite. Elle précise également les interruptions pendant les vacances scolaires: toute la période de Noël, la deuxième semaine des vacances d'automne, d'hiver et de printemps, ainsi que la fermeture estivale de début juillet à début septembre.

## Dans le sud du département: Le Jardin en bullant

L'agglomération de l'Étampois Sud-Essonne organise deux matinées de jeu libre et de rencontre, de **9h à 11h30**, hors vacances scolaires:

- Lundi à Angerville, espace Simone Veil, 13 avenue du Général Leclerc.
- Vendredi à Étampes, Maison de la petite enfance Serge Levrez, 21 rue Jean-Baptiste Eynard.

La [plaquette du Jardin en bullant](https://www.caese.fr/wp-content/uploads/2025/03/JardinEnBullant.pdf) indique que l'accueil est gratuit, confidentiel et sans inscription. Elle mentionne un accueil jusqu'à six ans, tandis que la [page de l'agglomération](https://www.caese.fr/vos-services/petite-enfance/soutien-a-la-parentalite/) indique moins de quatre ans. Si votre enfant a quatre ou cinq ans, confirmez les conditions au **01 64 59 27 27** avant de vous déplacer.

## Trouver un LAEP près de chez soi

Ces cinq adresses ne constituent pas un annuaire exhaustif. Pour trouver d'autres accueils, notamment autour de Massy, Palaiseau ou Évry-Courcouronnes, utilisez le portail de la CAF [monenfant.fr](https://www.monenfant.fr/). Recherchez les lieux d'accueil enfants-parents à partir de votre commune ou de votre code postal.

Si vous venez avec plusieurs enfants d'âges différents, vérifiez auprès du gestionnaire si les frères et sœurs plus âgés peuvent accompagner le tout-petit. Le service petite enfance de votre mairie peut également vous orienter vers un accueil de proximité.

Pour d'autres activités à partager avec vos enfants, découvrez nos [idées de sorties en famille en Essonne](https://www.fam-space.fr/destinations/ile-de-france/essonne/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | LAEP en Martinique: jouer avec son tout-petit et rencontrer d’autres parents | parentalite | Martinique
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/parentalite/ou-rencontrer-d-autres-parents-avec-un-tout-petit-a-limoges/ | Où rencontrer d’autres parents avec un tout-petit à Limoges ? | parentalite | Limoges, Haute-Vienne, Nouvelle-Aquitaine
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-le-val-d-oise-ou-jouer-avec-son-enfant-et-rencontrer-d-autres-parents-gratuitement/ | LAEP dans le Val-d'Oise: où jouer avec son enfant et rencontrer d'autres parents gratuitement | parentalite | Val-d'Oise, Île-de-France
- /articles/parentalite/laep-a-caen-4-lieux-pour-venir-avec-un-enfant-sans-inscription/ | LAEP à Caen: 4 lieux pour venir avec un enfant sans inscription | parentalite | Caen, Calvados, Normandie
- /articles/parentalite/laep-dans-le-tarn-ou-aller-avec-son-enfant/ | LAEP dans le Tarn: où aller avec son enfant ? | parentalite | Tarn, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-essonne-ou-rencontrer-d-autres-familles/ | Lieux d'accueil enfants-parents en Essonne: où rencontrer d'autres familles? | parentalite | Essonne, Île-de-France
- /articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/ | Ateliers pâtisserie en Essonne: où cuisiner avec ses enfants? | cuisine | Essonne, Île-de-France
- /articles/maison/ressourcerie-de-saclay-meubles-jouets-et-dons-utiles/ | Ressourcerie de Saclay: meubles, jouets et dons utiles | maison | Saclay, Essonne, Île-de-France
- /articles/vie-pratique/cantine-au-college-en-essonne-obtenir-son-tarif-2026-2027-sans-refaire-la-mauvaise-demarche/ | Cantine au collège en Essonne: obtenir son tarif 2026-2027 sans refaire la mauvaise démarche | vie-pratique | Évry-Courcouronnes, Essonne, Île-de-France
- /articles/activites/port-aux-cerises-a-draveil-quelle-activite-choisir-selon-l-age-des-enfants/ | Port aux Cerises à Draveil: quelle activité choisir selon l'âge des enfants? | activites | Draveil, Essonne, Île-de-France
- /articles/evenements/fete-de-la-science-2026-au-c2n-de-palaiseau-une-journee-gratuite-en-famille/ | Fête de la science 2026 au C2N de Palaiseau: une journée gratuite en famille | evenements | Palaiseau, Essonne, Île-de-France
- /articles/parentalite/maison-des-premiers-liens-a-amiens-un-lieu-gratuit-pour-les-futurs-et-jeunes-parents/ | Maison des premiers liens à Amiens: un lieu gratuit pour les futurs et jeunes parents | parentalite | Amiens, Somme, Hauts-de-France
- /articles/parentalite/maison-des-adolescents-en-meurthe-et-moselle-un-lieu-gratuit-ou-parents-et-jeunes-de-11-a-25-ans-peuvent-etre-ecoutes/ | Maison des Adolescents en Meurthe-et-Moselle: un lieu gratuit où parents et jeunes de 11 à 25 ans peuvent être écoutés | parentalite | Meurthe-et-Moselle, Grand Est
- /articles/parentalite/laep-dans-la-drome-ou-aller-avec-son-tout-petit-et-quand/ | LAEP dans la Drôme: où aller avec son tout-petit et quand ? | parentalite | Drôme, Auvergne-Rhône-Alpes
- /articles/parentalite/laep-en-aveyron-ou-aller-avec-son-bebe-ou-son-jeune-enfant/ | LAEP en Aveyron: où aller avec son bébé ou son jeune enfant? | parentalite | Aveyron, Occitanie
- /articles/parentalite/parents-de-tout-petits-dans-les-landes-ou-jouer-et-rencontrer-d-autres-familles/ | Parents de tout-petits dans les Landes: où jouer et rencontrer d'autres familles? | parentalite | Landes, Nouvelle-Aquitaine
- /articles/parentalite/trouver-un-mode-de-garde-dans-le-finistere-les-demarches-et-les-bons-contacts/ | Trouver un mode de garde dans le Finistère: les démarches et les bons contacts | parentalite | Finistère, Bretagne
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire

### Historique Radar lié

- refresh | /articles/cuisine/ateliers-patisserie-en-essonne-ou-cuisiner-avec-ses-enfants/ | 2026-11-26T15:32:43.959Z
- refresh | /articles/parentalite/laep-en-martinique-jouer-avec-son-tout-petit-et-rencontrer-d-autres-parents/ | 2026-12-01T12:33:11.563Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
