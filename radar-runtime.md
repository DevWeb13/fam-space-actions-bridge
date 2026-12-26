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
title: "Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances"
subtitle: Accès nord ou sud, bus Kicéo, poussette, dépose-minute et solutions pour les bagages.
summary: À la gare de Vannes, le nouveau pôle multimodal facilite les correspondances. Voici comment rejoindre le centre, voyager avec des enfants et gérer les bagages.
slug: gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances
status: published
publishedAt: 2026-11-30T11:01:44+01:00
updatedAt: null
category: vie-pratique
readingTime: 6
location:
  city: Vannes
  department: Morbihan
  region: Bretagne
topic:
  key: vie-pratique|vannes|gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances|2026
  keywords:
    - gare de Vannes centre-ville
    - gare de Vannes bus Kicéo
    - pôle multimodal Vannes
    - consigne bagages Vannes
image:
  src: /images/articles/2026/11/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances.webp
  alt: Façade du bâtiment voyageurs de la gare de Vannes, côté ville, photographiée en 2009
sources:
  - title: "Golfe du Morbihan - Vannes agglomération: pôle multimodal de la gare"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/projets/le-pole-dechanges-multimodal-de-la-gare-vannes-pem/
  - title: "SNCF TER Bretagne: gare de Vannes, accès, horaires et services"
    url: https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606
  - title: "Kicéo: lignes urbaines et horaires 2026-2027"
    url: https://www.kiceo.fr/lignes-urbaines
  - title: "Kicéo: titres occasionnels"
    url: https://www.kiceo.fr/les-titres-occasionnels/
  - title: "Kicéo: tarifs et gratuité pour les moins de quatre ans"
    url: https://support.kiceo.fr/hc/fr/articles/14323840640284-Quels-sont-les-titres-de-transport-Kic%C3%A9o
  - title: "Kicéo: Matinéo"
    url: https://www.kiceo.fr/matineo/
  - title: "Kicéo: Terminéo"
    url: https://www.kiceo.fr/termineo/
  - title: "Kicéo: Créacéo"
    url: https://www.kiceo.fr/creaceo/
  - title: "Kicéo: Mobicéo"
    url: https://www.kiceo.fr/mobiceo/
  - title: "Kicéo: contact et réservation"
    url: https://www.kiceo.fr/contactez-nous/
  - title: "Golfe du Morbihan - Vannes agglomération: consignes à vélos"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/deplacements/velo/consignes-velos/
affiliate:
  enabled: true
  type: travel
  destination: Vannes
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/index.md
  targetSha: 2df115f003f8a102de5aedec351c1181e0a40866
  targetUrl: /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/
  decision: Savoir, selon le jour et l'heure d'arrivée à la gare de Vannes, si le bâtiment voyageurs et le guichet sont ouverts, et comment rejoindre ensuite le centre ou son hébergement avec des enfants et des bagages
  affiliationPotential: Conserver la consigne à bagages Radical Storage au centre-ville et l'hébergement Booking.com déjà présents, en revérifiant la fiche de l'hôtel (capacité familiale, accès) sans affirmer prix ni disponibilités
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 10 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-02
    peakEnd: 2026-12-04
    recentStart: 2026-12-22
    recentEnd: 2026-12-24
    peakImpressions: 32
    recentImpressions: 10
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.111
    focusQueries:
      - gare vannes
      - avenue favrel et lincy vannes
      - gare de vannes
      - gare sncf sud vannes
      - horaires ouverture guichet gare de vannes
---

## Mission retenue
Refresh de l'article sur la gare de Vannes en famille : sorties nord et sud du pôle multimodal, bus Kicéo vers le centre, dépose-minute, services Matinéo, Terminéo, Créacéo et Mobicéo, consigne à bagages et nuit sur place.

## Pourquoi cette mission
L'article est en baisse rapide d'impressions, cause non établie, et l'une des requêtes qui le font apparaître demande les horaires d'ouverture du guichet de la gare de Vannes. Or l'article dit seulement que « les horaires des guichets sont distincts », sans les donner, et il ne donne pas non plus les heures de fermeture du bâtiment voyageurs. C'est une lacune précise, utile dès la préparation du voyage, et les horaires officiels sont publiés par la SNCF. Les autres candidats en baisse rapide examinés ce passage (accrobranche du Maïdo déjà rafraîchi le 9 décembre, LAEP du Loir-et-Cher et de l'Yonne à jour, musée du chocolat de Fécamp, festival de l'illusion de Deauville sans durée ni âge confirmés par l'organisateur, fête de la truffe de Sarlat dont le programme détaillé 2027 n'est toujours pas publié) n'offraient pas d'amélioration aussi nette et vérifiable.

## Décision du lecteur
Le lecteur doit pouvoir décider, pour son jour et son heure d'arrivée ou de départ, s'il pourra entrer dans le bâtiment voyageurs, passer au guichet ou s'il devra se contenter des distributeurs, puis choisir sa sortie nord ou sud et son moyen de rejoindre le centre ou son hébergement avec enfants et bagages.

## Faits à traiter
- Ajouter les horaires du guichet relevés le 26 décembre 2026 sur la fiche officielle SNCF TER Bretagne de la gare de Vannes : lundi au samedi de 9 h 30 à 12 h 45 puis de 14 h à 17 h 45 ; dimanches et fêtes de 13 h 15 à 19 h 15. Les revérifier en phase 2 avant publication.
- Ajouter les heures de fermeture du bâtiment voyageurs, absentes de l'article, relevées sur la même fiche : lundi au jeudi de 5 h 30 à 22 h 40, vendredi de 5 h 30 à 1 h 40, samedi de 5 h 30 à 21 h 40, dimanches et fêtes de 8 h 15 à 22 h 40. En tirer la conséquence pratique : un train très tôt le dimanche ou une arrivée tardive le samedi ne donnent pas accès au bâtiment ni au guichet aux mêmes heures qu'en semaine.
- Corriger la coquille « deux desservent les quais,. » dans la partie sur la passerelle.
- Préserver tout le reste, qui reste vrai et utile : sorties nord et sud, passerelle et ascenseurs, lignes Kicéo et tarifs (1,50 €, 2 € auprès du conducteur, pass journée 4,20 €, gratuité des moins de 4 ans accompagnés, revérifiés ce passage sur le centre d'aide Kicéo), dépose-minute nord et sud, parkings P1, P2 et Bilaire, Matinéo, Terminéo, Créacéo, Mobicéo, consigne à vélos distincte de la consigne à valises, et les liens internes existants.

## Sources de départ
- SNCF TER Bretagne, fiche officielle de la gare de Vannes (adresse avenue Favrel et Lincy, horaires de la gare et du guichet, services, lignes Kicéo et BreizhGo) : https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606
- Kicéo, centre d'aide officiel, titres et tarifs : https://support.kiceo.fr/hc/fr/articles/14323840640284-Quels-sont-les-titres-de-transport-Kic%C3%A9o
- Golfe du Morbihan Vannes Agglomération, pôle d'échanges multimodal de la gare de Vannes : https://www.golfedumorbihan-vannesagglomeration.bzh/projets/le-pole-dechanges-multimodal-de-la-gare-vannes-pem/

## Affiliation
Conserver les deux offres déjà présentes et pertinentes : la consigne à bagages Radical Storage au centre-ville (à partir de 3,90 € par bagage et par jour, prix et horaires de dépôt et de retrait à vérifier à la réservation) et l'Hôtel & Spa Le Maury sur Booking.com entre la gare et le centre historique. Revérifier la fiche de l'hôtel (identité, capacité familiale et couchages, accès) par la recherche web si l'accès direct est bloqué, sans affirmer prix, disponibilités ni conditions d'annulation, et sans ajouter de lien de réservation officiel concurrent dans le corps.

## Continuations internes
- Le goûter breton aux Halles des Lices à Vannes, pour une première pause en centre-ville après l'arrivée.
- Le mode de garde à Vannes et le Relais Petite Enfance, pour les familles qui s'installent, sans redévelopper ce sujet ici.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/index.md

---
title: "Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances"
subtitle: Accès nord ou sud, bus Kicéo, poussette, dépose-minute et solutions pour les bagages.
summary: À la gare de Vannes, le nouveau pôle multimodal facilite les correspondances. Voici comment rejoindre le centre, voyager avec des enfants et gérer les bagages.
slug: gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances
status: published
publishedAt: 2026-11-30T11:01:44+01:00
updatedAt: null
category: vie-pratique
readingTime: 6
location:
  city: Vannes
  department: Morbihan
  region: Bretagne
topic:
  key: vie-pratique|vannes|gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances|2026
  keywords:
    - gare de Vannes centre-ville
    - gare de Vannes bus Kicéo
    - pôle multimodal Vannes
    - consigne bagages Vannes
image:
  src: "/images/articles/2026/11/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances.webp"
  alt: "Façade du bâtiment voyageurs de la gare de Vannes, côté ville, photographiée en 2009"
sources:
  - title: "Golfe du Morbihan - Vannes agglomération: pôle multimodal de la gare"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/projets/le-pole-dechanges-multimodal-de-la-gare-vannes-pem/
  - title: "SNCF TER Bretagne: gare de Vannes, accès, horaires et services"
    url: https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606
  - title: "Kicéo: lignes urbaines et horaires 2026-2027"
    url: https://www.kiceo.fr/lignes-urbaines
  - title: "Kicéo: titres occasionnels"
    url: https://www.kiceo.fr/les-titres-occasionnels/
  - title: "Kicéo: tarifs et gratuité pour les moins de quatre ans"
    url: https://support.kiceo.fr/hc/fr/articles/14323840640284-Quels-sont-les-titres-de-transport-Kic%C3%A9o
  - title: "Kicéo: Matinéo"
    url: https://www.kiceo.fr/matineo/
  - title: "Kicéo: Terminéo"
    url: https://www.kiceo.fr/termineo/
  - title: "Kicéo: Créacéo"
    url: https://www.kiceo.fr/creaceo/
  - title: "Kicéo: Mobicéo"
    url: https://www.kiceo.fr/mobiceo/
  - title: "Kicéo: contact et réservation"
    url: https://www.kiceo.fr/contactez-nous/
  - title: "Golfe du Morbihan - Vannes agglomération: consignes à vélos"
    url: https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/deplacements/velo/consignes-velos/
affiliate:
  enabled: true
  type: travel
  destination: Vannes
---
<!-- article-image-credit -->
*Photo: [Quoique](https://commons.wikimedia.org/wiki/File:Vannes-Gare-Voyageurs-2009.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Vannes, dans le Morbihan, la gare ferroviaire dispose désormais de deux accès pour rejoindre le centre historique ou poursuivre son voyage avec enfants et bagages.

Le nouveau [pôle d'échanges multimodal de Vannes](https://www.golfedumorbihan-vannesagglomeration.bzh/projets/le-pole-dechanges-multimodal-de-la-gare-vannes-pem/) est désormais en service. Il relie les quartiers situés de part et d'autre des voies et rassemble les correspondances avec les bus, les cars, les vélos et les taxis.

## Sortie nord ou sud: laquelle choisir?

Le **bâtiment voyageurs historique** donne côté sud, avenue Favrel et Lincy. C'est l'adresse indiquée par [SNCF TER Bretagne](https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606). Le secteur nord est également accessible depuis la nouvelle passerelle, notamment du côté de la rue de Strasbourg.

Cette passerelle piétonne et cyclable relie les deux côtés de la gare et donne accès aux quais. Elle possède **quatre ascenseurs, dont deux desservent les quais**,. C'est un changement utile lorsqu'on voyage avec une poussette ou des bagages: il n'est plus nécessaire de revenir systématiquement au bâtiment sud pour traverser le faisceau ferroviaire.

Avec une poussette lourde ou une personne à mobilité réduite, vérifiez l'état des ascenseurs et les possibilités d'assistance sur la [fiche SNCF de la gare](https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606) avant le départ: la présence d'équipements n'assure pas leur disponibilité à tout moment.

## Pour rejoindre le centre-ville: à pied ou avec Kicéo

<!-- article-image-body:01 -->

![Bus Irisbus Citelis du réseau Kicéo devant la gare SNCF de Vannes en 2015](/images/articles/2026/11/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances-body-01.webp)

*Photo: [Florian Fèvre](https://commons.wikimedia.org/wiki/File:Irisbus_Citelis_12_n%C2%B0176_KICEO_Gare_SNCF.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Avec peu de bagages et des enfants qui marchent facilement, le centre-ville se rejoint à pied depuis la sortie sud. Ce choix évite une correspondance supplémentaire, mais peut être moins confortable avec plusieurs valises, une poussette et un enfant fatigué.

Les **bus urbains Kicéo** desservent la gare, avec des arrêts devant le bâtiment voyageurs côté sud et au pied de la rotonde nord. Plusieurs lignes passent par **République**, un point de correspondance pratique pour le centre: par exemple les lignes 4, 6a, 6b et 7. La ligne 9 dessert notamment l'Hôtel de Ville. Les trajets peuvent différer selon le sens, le jour et la période: consultez la [liste actualisée des lignes Kicéo](https://www.kiceo.fr/lignes-urbaines) avant de choisir votre arrêt. Les cars régionaux BreizhGo utilisent, quant à eux, la gare routière réaménagée.

Pour un voyage ponctuel sur Kicéo, le **ticket unitaire coûte 1,50 €** avec une carte KorriGo, un titre QR code ou une carte bancaire sans contact. L'achat auprès du conducteur coûte **2 €**; le **pass journée est à 4,20 €**. Avec le paiement sans contact, Kicéo applique le tarif journée dès le troisième voyage, selon ses [tarifs occasionnels](https://www.kiceo.fr/les-titres-occasionnels/). Les **enfants de moins de 4 ans accompagnés voyagent gratuitement**, selon la [FAQ tarifaire de Kicéo](https://support.kiceo.fr/hc/fr/articles/14323840640284-Quels-sont-les-titres-de-transport-Kic%C3%A9o).

## Se faire récupérer en voiture sans tourner autour de la gare

Le pôle possède **deux dépose-minute gratuits mais limités dans le temps**:

- **Au sud**, accès par l'avenue Favrel et Lincy, près du bâtiment voyageurs et des taxis.
- **Au nord**, accès par la rue de Strasbourg, en face de la passerelle.

Si la personne qui vient vous chercher doit attendre plus longtemps, le **parking P1**, près du bâtiment voyageurs côté sud, offre les **15 premières minutes gratuites**, puis devient payant. Au nord, le parking P2 est payant; le parking Bilaire, plus éloigné, est annoncé gratuit. Les emplacements et accès sont détaillés sur la [page de l'agglomération consacrée au pôle multimodal](https://www.golfedumorbihan-vannesagglomeration.bzh/projets/le-pole-dechanges-multimodal-de-la-gare-vannes-pem/).

Pour éviter une traversée inutile avec les enfants, indiquez au conducteur de la voiture le côté de sortie choisi plutôt que la seule adresse « gare de Vannes ».

## Un train très tôt ou une arrivée le soir?

La SNCF annonce une ouverture du bâtiment voyageurs à 5 h 30 du lundi au samedi, mais à 8 h 15 le dimanche et les jours fériés. Les horaires des guichets sont distincts. La [fiche SNCF de Vannes](https://www.ter.sncf.com/bretagne/se-deplacer/gares/OCE87476606) permet aussi de vérifier les services annoncés sur place, notamment les **toilettes**, les distributeurs et l'assistance. Vérifiez séparément le train, l'ouverture de la gare et votre moyen de transport à l'arrivée.

Deux services Kicéo méritent d'être distingués:

**Matinéo sert à rejoindre la gare**, et non à en repartir. Du lundi au vendredi hors jours fériés, il permet d'arriver à la gare entre **6 h 15 et 7 h** depuis certains arrêts de Vannes et de sept communes voisines. Il faut [réserver Matinéo](https://www.kiceo.fr/matineo/) **avant 17 h la veille**, au **02 97 01 22 88**. Les arrêts situés à moins de 1 000 mètres de la gare sont exclus du service ordinaire.

**Terminéo est une solution de soirée au départ de la gare sud** les **jeudis, vendredis et samedis**, y compris les jours fériés sauf le 1er mai. Les départs annoncés depuis la gare vont de **20 h 40 à 23 h 20**. Aucune réservation n'est requise: le service passe par République, où le conducteur organise la desserte des arrêts demandés à Vannes. Vérifiez les [horaires de Terminéo](https://www.kiceo.fr/termineo/) pour le soir précis de votre voyage; ce n'est pas un bus de nuit quotidien.

## Et si l'on séjourne hors des lignes régulières?

Pour les secteurs peu denses, **Créacéo** relie certains arrêts à une correspondance du réseau régulier, en l'absence de bus dans l'heure. Ce n'est pas une navette libre au départ de n'importe quelle adresse: il faut [réserver Créacéo](https://www.kiceo.fr/creaceo/), au plus tard **la veille avant 17 h pour le lendemain matin** ou **avant 11 h pour l'après-midi**, au **02 97 01 22 88**. Le service utilise les titres Kicéo ordinaires. Il fonctionne de 9 h à 16 h les lundi, mardi, jeudi et vendredi, et jusqu'à 18 h 30 le mercredi, le samedi et pendant les vacances scolaires.

Le service **Mobicéo** est distinct: il concerne les personnes à mobilité réduite titulaires de la carte Mobilité Inclusion avec mention Invalidité, selon ses conditions d'accès. Il nécessite un dossier et une réservation. Les modalités sont données par [Kicéo sur sa page Mobicéo](https://www.kiceo.fr/mobiceo/), au **02 97 01 22 66**.

Pour confirmer une desserte ou poser une question d'accessibilité, la [centrale de mobilité Kicéo](https://www.kiceo.fr/contactez-nous/) répond au **02 97 01 22 10**.

## Attendre son logement: où laisser les bagages?

Une **consigne à vélos n'est pas une consigne à valises**. La gare et ses abords disposent de nombreux stationnements vélo, dont un abri collectif sécurisé de **48 places réservé aux abonnés TER + vélo, sur inscription**. Les [consignes et abris vélo de l'agglomération](https://www.golfedumorbihan-vannesagglomeration.bzh/mon-quotidien/deplacements/velo/consignes-velos/) répondent aux besoins des cyclistes, pas à ceux d'une famille qui cherche à déposer ses sacs en attendant de récupérer sa chambre.

Pour visiter Vannes avant l'heure d'arrivée au logement, une possibilité distincte existe **dans le centre-ville**: [Radical Storage y référence des points de dépôt](https://tp.media/r?campaign_id=209&marker=728434&p=5867&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fradicalstorage.com%2Ffr%2Fconsigne-a-bagages%2Fvannes%2Fcentre-ville), affichés à partir de **3,90 € par bagage et par jour**. Il faut réserver et choisir un commerce dont les horaires couvrent aussi la récupération. Les points proposés se trouvent en ville, et non dans le bâtiment voyageurs. Vérifiez l'adresse, le prix final et les heures de dépôt/retrait pour la date voulue avant de quitter la gare.

Si votre hébergement peut garder les bagages avant l'enregistrement, demandez-le directement: cela peut éviter de payer une consigne et de faire un détour avec les enfants.

## Une nuit à Vannes pour prolonger le séjour?

Pour un week-end sans voiture, un hébergement entre la gare et le centre historique limite les déplacements avec les valises. Consultez notamment [l'Hôtel & Spa Le Maury sur Booking.com](https://www.booking.com/hotel/fr/mancheoceanvannes.fr.html) pour vérifier les chambres disponibles pour votre famille, leur prix et leur accessibilité.

Pour choisir une autre sortie pendant votre séjour, retrouvez les idées recensées sur [Fam Space dans le Morbihan](https://www.fam-space.fr/destinations/bretagne/morbihan/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/mode-de-garde-a-vannes-quand-contacter-le-relais-petite-enfance/ | Mode de garde à Vannes: quand contacter le Relais Petite Enfance ? | parentalite | Vannes, Morbihan, Bretagne
- /articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/ | Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir? | cuisine | Vannes, Morbihan, Bretagne
- /articles/vie-pratique/consigne-a-bagages-a-paris-en-famille-gare-ou-depot-en-ville/ | Consigne à bagages à Paris en famille: gare ou dépôt en ville? | vie-pratique | Paris, Paris, Île-de-France
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/vie-pratique/gare-de-perpignan-en-famille-correspondances-bagages-et-trajets-tardifs/ | Gare de Perpignan en famille: correspondances, bagages et trajets tardifs | vie-pratique | Perpignan, Pyrénées-Orientales, Occitanie
- /articles/maison/compostage-dans-le-morbihan-composteur-gratuit-aide-ou-collecte-selon-votre-logement/ | Compostage dans le Morbihan: composteur gratuit, aide ou collecte selon votre logement | maison | Morbihan, Bretagne
- /articles/vie-pratique/gare-de-toulon-avec-des-enfants-bagages-parking-et-correspondances/ | Gare de Toulon avec des enfants: bagages, parking et correspondances | vie-pratique | Toulon, Var, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/bus-ou-voiture-a-la-reunion-organiser-ses-deplacements-en-famille/ | Bus ou voiture à La Réunion: organiser ses déplacements en famille | vie-pratique | La Réunion
- /articles/vie-pratique/gare-de-vannes-en-famille-rejoindre-le-centre-et-organiser-ses-correspondances/ | Gare de Vannes en famille: rejoindre le centre et organiser ses correspondances | vie-pratique | Vannes, Morbihan, Bretagne
- /articles/maison/fsl-dans-le-morbihan-jusqu-a-1-200-pour-entrer-dans-un-logement/ | FSL dans le Morbihan: jusqu'à 1 200 € pour entrer dans un logement | maison | Vannes, Morbihan, Bretagne
- /articles/voyages/ile-de-groix-en-famille-depuis-lorient-traversee-velo-et-plages-sans-se-presser/ | Île de Groix en famille depuis Lorient: traversée, vélo et plages sans se presser | voyages | Groix, Morbihan, Bretagne
- /articles/activites/les-alignements-de-carnac-en-famille-comprendre-les-menhirs-et-choisir-sa-visite/ | Les alignements de Carnac en famille: comprendre les menhirs et choisir sa visite | activites | Carnac, Morbihan, Bretagne
- /articles/activites/nuits-de-branfere-2026-preparer-une-sortie-en-famille-dans-le-morbihan/ | Nuits de Branféré 2026: préparer une sortie en famille dans le Morbihan | activites | Le Guerno, Morbihan, Bretagne
- /articles/evenements/semaine-du-golfe-2027-en-famille-ou-voir-les-bateaux/ | Semaine du Golfe 2027 en famille: où voir les bateaux ? | evenements | Morbihan, Bretagne
- /articles/voyages/belle-ile-en-mer-en-famille-sans-voiture-ferry-et-deplacements/ | Belle-Île-en-Mer en famille sans voiture: ferry et déplacements | voyages | Le Palais, Morbihan, Bretagne
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/sorties/cite-de-la-voile-eric-tabarly-en-famille-quel-parcours-selon-l-age/ | Cité de la Voile Éric Tabarly en famille: quel parcours selon l'âge? | sorties | Lorient, Morbihan, Bretagne
- /articles/bons-plans/les-terres-de-natae-les-reductions-famille-a-connaitre-avant-de-reserver/ | Les Terres de Nataé: les réductions famille à connaître avant de réserver | bons-plans | Pont-Scorff, Morbihan, Bretagne
- /articles/vie-pratique/carte-avantages-jeunes-a-dijon-10-pour-des-reductions-culture-sport-et-vie-pratique-jusqu-en-aout-2027/ | Carte Avantages Jeunes à Dijon: 10 € pour des réductions culture, sport et vie pratique jusqu'en août 2027 | vie-pratique | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/vie-pratique/navigo-2027-en-seine-et-marne-ticket-liberte-ou-forfait-que-choisir-en-famille/ | Navigo 2027 en Seine-et-Marne: ticket, Liberté+ ou forfait, que choisir en famille ? | vie-pratique | Seine-et-Marne, Île-de-France
- /articles/vie-pratique/velo-cargo-ou-longtail-a-nantes-en-famille-louer-avec-naolib-avant-d-acheter/ | Vélo cargo ou longtail à Nantes en famille: louer avec Naolib avant d'acheter | vie-pratique | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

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
