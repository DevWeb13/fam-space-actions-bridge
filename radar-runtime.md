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
title: "Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille?"
subtitle: "Carte Pass Pass, transport scolaire, réservation et vélo: les démarches à connaître selon le trajet."
summary: Dans le bassin minier du Pas-de-Calais, les bus Tadao sont gratuits. Voici comment profiter aussi du TER, des transports scolaires et des services sur réservation.
slug: bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille
status: published
publishedAt: 2026-11-29T23:05:18+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Pas-de-Calais
  region: Hauts-de-France
topic:
  key: vie-pratique|pas-de-calais|bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille|2026
  keywords:
    - Tadao gratuit 2026
    - bus gratuits Lens Béthune
    - TER gratuit Tadao Pass Pass
    - transport scolaire Pas-de-Calais
image:
  src: /images/articles/2026/11/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille.webp
  alt: Un bus de la ligne B3 du réseau Tadao à Lens
sources:
  - title: Tadao - Le réseau
    url: https://www.tadao.fr/fr/vax-Le-reseau.html
  - title: Tadao - Foire aux questions sur la gratuité
    url: https://www.tadao.fr/fr/v8z-Foire-aux-questions---Gratuite.html
  - title: Artois Mobilités - Le transport scolaire
    url: https://www.artois-mobilites.fr/inscription-transports-scolaires/
  - title: Tadao - Demande d'accès gratuit et illimité aux TER
    url: https://www.tadao.fr/fr/JY5-demande-acces-TER.html
  - title: Tadao - Foire aux questions TER
    url: https://www.tadao.fr/fr/rr5-Foire-aux-questions---TER.html
  - title: SNCF TER Hauts-de-France - Voyager aux tarifs Tadao
    url: https://www.ter.sncf.com/hauts-de-france/tarifs-cartes/autres-tarifs-ter/tarifs-transports-en-commun/voyager-en-ter-aux-tarifs-tadao
  - title: Tadao - Louez votre Biclo
    url: https://www.tadao.fr/fr/Qy3-louez-votre-biclo.html
  - title: Tadao - Votre Biclo à l'abri
    url: https://www.tadao.fr/fr/Vyp-votre-biclo-a-l-abri.html
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/index.md
  targetSha: 920c7ecdf27c2ed6e2d105114f6830bed572c0d2
  targetUrl: /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/
  decision: Savoir si chaque membre de la famille peut prendre le bus ou le TER gratuitement en 2027, renouveler à temps l'accès TER 2026 et disposer du titre Pass Pass 2027 effectivement chargé avant de voyager.
  affiliationPotential: "Aucune affiliation naturelle : les bus et l'accès TER sont gratuits sous les conditions officielles du réseau ; les services Biclo locaux sont distincts et ne justifient pas de partenaire artificiel."
  gsc:
    retrievedAt: 2026-12-16T06:33:48.216Z
    dataThrough: 2026-12-14
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-01
    peakEnd: 2026-12-07
    recentStart: 2026-12-08
    recentEnd: 2026-12-14
    peakImpressions: 451
    recentImpressions: 360
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Tadao gratuit 2026
      - bus gratuits Lens Béthune
      - TER gratuit Tadao Pass Pass
      - transport scolaire Pas-de-Calais
---

## Mission retenue

Actualiser le guide sur la gratuité Tadao à Lens, Béthune et dans le bassin minier, particulièrement le renouvellement des droits TER pour 2027. Il s'agit d'une démarche locale de transport quotidien, pas d'une offre touristique.

## Pourquoi cette mission

Le snapshot GSC signale une baisse d'impressions (451 à 360 sur deux fenêtres de sept jours), sans diagnostic par requêtes établissant une perte de classement. La raison indépendante du refresh est vérifiée : publié le 29 novembre 2026, l'article indique encore que les modalités 2027 sont inconnues. Or Tadao accepte les demandes **depuis le 30 novembre 2026** et impose une **nouvelle demande**, y compris aux détenteurs du titre 2026. Sans cette mise à jour, les familles risquent de voyager sans titre TER valable dès janvier. Les deux articles en `rapidDrop` du snapshot ont déjà été actualisés le 16 décembre et leurs faibles volumes ne justifient pas un doublon.

## Décision du lecteur

Permettre à un parent de distinguer immédiatement le bus gratuit pour tous du TER réservé aux habitants du territoire, puis de déposer ou renouveler la demande de chaque voyageur, charger le titre adéquat et valider à chaque trajet, sans risque de confusion entre 2026 et 2027.

## Faits à traiter

- **2026 / 2027 :** le titre TER 2026 expire le 31 décembre 2026. Nouvelle demande obligatoire pour 2027, ouverte depuis le 30 novembre 2026. Le nouveau droit est valable du 1er janvier au 31 décembre 2027 ; un simple titre 2026 présent sur la carte ne suffit pas.
- **Parcours concret :** portail officiel dédié 2027 ; justificatif d'identité recto verso (livret de famille possible pour un enfant sans carte d'identité), photo conforme, justificatif de domicile de moins de trois mois et attestation d'hébergement + justificatif de l'hébergeant pour un enfant. Après validation du dossier par e-mail, carte neuve envoyée si nécessaire ; avec carte existante, chargement via application Pass Pass Mobilités sur téléphone NFC ou en Maison des Mobilités avec l'e-mail d'acceptation ; délai annoncé de trois mois pour activation. Ne pas reprendre mécaniquement l'ancienne instruction de chargement dans un bus ou à un distributeur pour 2027.
- **Avant chaque TER :** disposer réellement du nouveau titre chargé ; sinon acheter un billet SNCF valide. Valider sur le quai avant chaque montée, correspondances comprises. Résidence dans l'une des 150 communes, trajets limités aux 31 gares, pas de TGV ni de combinaison du droit gratuit avec un billet pour la portion extérieure.
- **À préserver :** bus gratuits pour tous sans titre ni validation, inscription RPI dans le scolaire, délais de réservation Duo/Allobus/Chronopro/Proxibus, conditions de location Biclo et d'accès aux abris, informations sur le territoire et lien vers la destination Pas-de-Calais. Ne modifier `updatedAt` que pour la mise à jour substantielle.

## Sources de départ

- Tadao, nouvelle demande et modalités de chargement : https://www.tadao.fr/fr/JY5-demande-acces-TER.html
- Tadao, FAQ TER 2027 (ouverture du 30 novembre, enfants, validité, validation) : https://www.tadao.fr/fr/rr5-Foire-aux-questions---TER.html
- Portail officiel de demande TER 2027 : https://demande-titre-ter.tadao.fr/2027
- Tadao, distinction bus / TER gratuits : https://www.tadao.fr/fr/0Rm-TADAO-GRATUIT.html
- Artois Mobilités, inscription transports scolaires : https://www.artois-mobilites.fr/inscription-transports-scolaires/

## Affiliation

Pas de lien commercial à ajouter pour un titre de transport public gratuit. Conserver les liens directs vers les démarches officielles : ils sont nécessaires pour agir et ne concurrencent aucun partenaire pertinent. Pas d'hébergement à greffer à une démarche de transport quotidien.

## Continuations internes

- Éviter de recopier la liste des 150 communes et 31 gares : renvoyer à la FAQ officielle pour la liste actualisée.
- Conserver les précisions scolaires et Biclo déjà utiles sans en faire l'angle principal.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/index.md

---
title: "Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille?"
subtitle: "Carte Pass Pass, transport scolaire, réservation et vélo: les démarches à connaître selon le trajet."
summary: Dans le bassin minier du Pas-de-Calais, les bus Tadao sont gratuits. Voici comment profiter aussi du TER, des transports scolaires et des services sur réservation.
slug: bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille
status: published
publishedAt: 2026-11-29T23:05:18+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Pas-de-Calais
  region: Hauts-de-France
topic:
  key: vie-pratique|pas-de-calais|bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille|2026
  keywords:
    - Tadao gratuit 2026
    - bus gratuits Lens Béthune
    - TER gratuit Tadao Pass Pass
    - transport scolaire Pas-de-Calais
image:
  src: "/images/articles/2026/11/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille.webp"
  alt: "Un bus de la ligne B3 du réseau Tadao à Lens"
sources:
  - title: Tadao - Le réseau
    url: https://www.tadao.fr/fr/vax-Le-reseau.html
  - title: Tadao - Foire aux questions sur la gratuité
    url: https://www.tadao.fr/fr/v8z-Foire-aux-questions---Gratuite.html
  - title: Artois Mobilités - Le transport scolaire
    url: https://www.artois-mobilites.fr/inscription-transports-scolaires/
  - title: Tadao - Demande d'accès gratuit et illimité aux TER
    url: https://www.tadao.fr/fr/JY5-demande-acces-TER.html
  - title: Tadao - Foire aux questions TER
    url: https://www.tadao.fr/fr/rr5-Foire-aux-questions---TER.html
  - title: SNCF TER Hauts-de-France - Voyager aux tarifs Tadao
    url: https://www.ter.sncf.com/hauts-de-france/tarifs-cartes/autres-tarifs-ter/tarifs-transports-en-commun/voyager-en-ter-aux-tarifs-tadao
  - title: Tadao - Louez votre Biclo
    url: https://www.tadao.fr/fr/Qy3-louez-votre-biclo.html
  - title: Tadao - Votre Biclo à l'abri
    url: https://www.tadao.fr/fr/Vyp-votre-biclo-a-l-abri.html
---

Aller à l'école, au travail ou à une activité sans prendre la voiture est devenu moins coûteux autour de Lens et de Béthune. Depuis le 1er janvier 2026, les bus du réseau Tadao sont gratuits dans **150 communes du bassin minier du Pas-de-Calais**, notamment dans les secteurs de Lens-Liévin, Hénin-Carvin et Béthune-Bruay. Le [périmètre du réseau](https://www.tadao.fr/fr/vax-Le-reseau.html) ne couvre toutefois pas tout le département.

Pour une famille, la distinction essentielle est simple: **le bus se prend librement, tandis que le TER gratuit exige une démarche préalable**. D'autres services permettent de rejoindre les communes moins bien desservies, à condition d'anticiper.

## En bus, aucune carte à présenter

Parents, enfants et visiteurs peuvent monter dans les bus Tadao **sans ticket, sans abonnement et sans carte Pass Pass**. Il n'y a pas non plus de validation à effectuer. La gratuité est annoncée comme permanente par Tadao. Les services à la demande restent soumis à réservation.

Tadao détaille les conditions et les exceptions dans sa [FAQ consacrée à la gratuité](https://www.tadao.fr/fr/v8z-Foire-aux-questions---Gratuite.html).

## Transport scolaire: un cas où l'inscription reste obligatoire

Les lignes et circuits scolaires Tadao sont eux aussi gratuits et accessibles sans titre de transport. **Une exception mérite l'attention des parents**: lorsque l'enfant fréquente un *regroupement pédagogique intercommunal* (RPI), une inscription préalable est nécessaire.

Un RPI regroupe des écoles de plusieurs communes. Si votre enfant emprunte un circuit organisé dans ce cadre, consultez la [procédure d'inscription d'Artois Mobilités](https://www.artois-mobilites.fr/inscription-transports-scolaires/) avant la rentrée, plutôt que de supposer que la suppression des tickets a supprimé toutes les formalités.

## TER gratuit: réservé aux habitants et à 31 gares

<!-- article-image-body:01 -->

![Accès aux quais de la gare de Lens, côté nord](/images/articles/2026/11/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille-body-01.webp)

*Photo: [Sebleouf](https://commons.wikimedia.org/wiki/File:Gare_de_Lens_-_Acc%C3%A8s_quai_c%C3%B4t%C3%A9_nord_(sept_2022).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le train peut compléter le bus pour traverser le territoire, mais **la gratuité du TER n'est pas automatique**. Pour 2026, elle concerne les habitants des 150 communes Tadao qui disposent d'un **abonnement annuel gratuit chargé sur une carte Pass Pass**, utilisable entre les 31 gares éligibles.

La demande se fait sur le [portail TER de Tadao](https://www.tadao.fr/fr/JY5-demande-acces-TER.html). Il faut notamment une pièce d'identité, une photo et un justificatif de domicile de moins de trois mois. Pour un enfant, prévoyez également une attestation sur l'honneur et le justificatif de domicile de la personne qui l'héberge. Pour un enfant sans carte d'identité, le livret de famille peut servir de justificatif d'identité, selon les modalités indiquées par Tadao.

Après acceptation, le titre est chargé sur la carte Pass Pass existante ou une nouvelle carte est envoyée au domicile. **Si vous possédez déjà la carte**, vous devez activer le titre dans un bus Tadao ou sur un distributeur de titres dans les trois mois suivant son chargement. Ensuite, il faut **valider la carte sur les quais SNCF avant chaque montée dans un TER, correspondances comprises**, et pouvoir présenter une pièce d'identité lors d'un contrôle. Les étapes sont précisées dans la [FAQ TER de Tadao](https://www.tadao.fr/fr/rr5-Foire-aux-questions---TER.html).

Attention au périmètre: Arras, Lille, Douai ou La Bassée ne font pas partie des destinations couvertes par ce titre gratuit. Pour un voyage au-delà des 31 gares, il faut acheter **un billet valable pour l'intégralité du trajet**; il n'est pas possible de simplement combiner le droit Tadao gratuit avec un billet pour la portion extérieure. Les TGV sont exclus. Tant que le titre gratuit n'est pas effectivement disponible sur votre carte, prévoyez un billet TER valide, comme le rappelle [SNCF TER Hauts-de-France](https://www.ter.sncf.com/hauts-de-france/tarifs-cartes/autres-tarifs-ter/tarifs-transports-en-commun/voyager-en-ter-aux-tarifs-tadao).

**Point de vigilance pour 2027:** le titre actuellement décrit par les opérateurs est valable jusqu'au **31 décembre 2026**. Au 29 novembre 2026, les pages consultées ne précisent pas les modalités de renouvellement pour 2027: vérifiez-les directement auprès de Tadao pour tout trajet à partir du 1er janvier 2027.

## Pour les communes moins desservies, réserver son trajet

Certains déplacements ne se font pas avec une ligne de bus à horaires réguliers. Les **lignes Duo, Allobus et Chronopro** sont gratuites mais demandent une réservation **au moins deux heures à l'avance**, notamment sur le site Tadao ou l'application My Mobi. Le service **Proxibus** répond à des conditions d'éligibilité liées à la carte mobilité inclusion avec mention invalidité; la réservation s'effectue entre un mois et un jour avant le trajet.

Ces solutions peuvent être utiles pour rejoindre un rendez-vous depuis une commune rurale ou faire la correspondance avec une ligne principale. Les modalités sont réunies dans la [FAQ Tadao](https://www.tadao.fr/fr/v8z-Foire-aux-questions---Gratuite.html). Vérifiez toujours les possibilités de réservation et le trajet retour avant de vous organiser avec des enfants.

## À vélo: Biclo est payant, les abris sont gratuits

La gratuité des transports ne comprend **pas la location de vélos Biclo**. Tadao propose des locations de **1, 6 ou 9 mois**, avec des tarifs affichés à partir de **15 € pour un vélo classique, 40 € pour un électrique et 70 € pour un cargo** sur un mois. Un vélo enfant est annoncé dès 5 € par mois. La location est réservée aux habitants du territoire, avec un responsable légal pour les mineurs. Attention: le renouvellement des cargos est limité à six mois, contre douze mois pour les autres modèles. Le détail des modèles, justificatifs et conditions figure sur la [page de location Biclo](https://www.tadao.fr/fr/Qy3-louez-votre-biclo.html).

En revanche, les [abris vélos sécurisés Tadao](https://www.tadao.fr/fr/Vyp-votre-biclo-a-l-abri.html) sont gratuits et accessibles 24 h/24, y compris pour un vélo personnel. Ils nécessitent **une carte Pass Pass et une inscription gratuite au pass abri vélo**. C'est une option à examiner pour rejoindre une gare ou un arrêt structurant à vélo, puis poursuivre en transport collectif.

Pour vos prochaines sorties, retrouvez également les [idées de sorties en famille dans le Pas-de-Calais](https://www.fam-space.fr/destinations/hauts-de-france/pas-de-calais/). Vérifiez la desserte Tadao de chaque destination avant de partir.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/cantine-au-college-dans-le-pas-de-calais-les-tarifs-2026-et-les-reductions-pour-les-boursiers/ | Cantine au collège dans le Pas-de-Calais: les tarifs 2026 et les réductions pour les boursiers | vie-pratique | Hénin-Beaumont, Pas-de-Calais, Hauts-de-France
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/maison/lens-lievin-jusqu-a-240-pour-recuperer-l-eau-de-pluie/ | Lens-Liévin: jusqu'à 240 € pour récupérer l'eau de pluie | maison | Lens, Pas-de-Calais, Hauts-de-France
- /articles/sorties/cite-nature-a-arras-en-famille-quelles-expositions-choisir-cet-automne/ | Cité Nature à Arras en famille: quelles expositions choisir cet automne? | sorties | Arras, Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/bus-et-tram-a-besancon-en-famille-tarifs-et-gratuites-ginko-en-2026/ | Bus et tram à Besançon en famille: tarifs et gratuités Ginko en 2026 | vie-pratique | Besançon, Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/ratte-du-touquet-eau-vapeur-ou-four-quelle-cuisson-choisir/ | Ratte du Touquet: eau, vapeur ou four, quelle cuisson choisir? | cuisine | Le Touquet-Paris-Plage, Pas-de-Calais, Hauts-de-France
- /articles/sorties/dragon-de-calais-en-famille-embarquer-ou-l-observer-depuis-la-plage/ | Dragon de Calais en famille: embarquer ou l’observer depuis la plage | sorties | Calais, Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/chateauroux-sans-voiture-avec-des-enfants-bus-gratuits-et-transports-scolaires/ | Châteauroux sans voiture avec des enfants: bus gratuits et transports scolaires | vie-pratique | Châteauroux, Indre, Centre-Val de Loire
- /articles/vie-pratique/bus-et-ter-gratuits-a-lens-et-bethune-comment-utiliser-tadao-en-famille/ | Bus et TER gratuits à Lens et Béthune: comment utiliser Tadao en famille? | vie-pratique | Pas-de-Calais, Hauts-de-France
- /articles/activites/musee-de-la-ceramique-de-desvres-en-famille-visite-ateliers-et-tarifs/ | Musée de la Céramique de Desvres en famille: visite, ateliers et tarifs | activites | Desvres, Pas-de-Calais, Hauts-de-France
- /articles/evenements/cerfs-volants-de-berck-2027-organiser-sa-visite-en-famille/ | Cerfs-volants de Berck 2027: organiser sa visite en famille | evenements | Berck-sur-Mer, Pas-de-Calais, Hauts-de-France
- /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | Ville de Noël d’Arras 2026 en famille: horaires, attractions et budget | evenements | Arras, Pas-de-Calais, Hauts-de-France
- /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | Festival de la Sainte-Barbe 2026 à Lens-Liévin: programme en famille du 4 au 6 décembre | evenements | Lens, Pas-de-Calais, Hauts-de-France
- /articles/evenements/nausicaa-a-la-toussaint-2026-ateliers-en-journee-ou-nocturne-d-halloween/ | Toussaint 2026 à Nausicaá: ateliers en journée et nocturne d’Halloween | evenements | Boulogne-sur-Mer, Pas-de-Calais, Hauts-de-France
- /articles/voyages/maison-du-marais-pres-de-saint-omer-bateau-et-expositions-en-famille/ | Maison du Marais près de Saint-Omer: bateau et expositions en famille | voyages | Saint-Martin-lez-Tatinghem, Pas-de-Calais, Hauts-de-France
- /articles/evenements/halloween-2026-a-la-tour-de-l-horloge-de-guines-musee-hante-contes-et-nocturne/ | Halloween 2026 à la Tour de l'Horloge de Guînes: visites, contes et nocturne | evenements | Guînes, Pas-de-Calais, Hauts-de-France
- /articles/sorties/toussaint-2026-au-louvre-lens-quelle-activite-choisir-selon-l-age/ | Toussaint 2026 au Louvre-Lens: quelle activité choisir selon l'âge? | sorties | Lens, Pas-de-Calais, Hauts-de-France
- /articles/sorties/parc-bagatelle-en-famille-quelles-attractions-selon-la-taille-des-enfants/ | Parc Bagatelle en famille: quelles attractions selon la taille des enfants? | sorties | Merlimont, Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes

### Historique Radar lié

- opportunity | /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | 2026-10-27T04:28:31.006Z
- refresh | /articles/evenements/festival-de-la-sainte-barbe-2026-a-lens-lievin-quelle-soiree-choisir-avec-les-enfants/ | 2026-11-16T19:27:53.506Z
- opportunity | /articles/evenements/halloween-2026-a-la-tour-de-l-horloge-de-guines-musee-hante-contes-et-nocturne/ | 2026-10-12T10:40:26.563Z
- opportunity | /articles/evenements/nausicaa-a-la-toussaint-2026-ateliers-en-journee-ou-nocturne-d-halloween/ | 2026-10-18T08:44:05.495Z
- opportunity | /articles/sorties/toussaint-2026-au-louvre-lens-quelle-activite-choisir-selon-l-age/ | 2026-10-07T19:13:00.627Z
- opportunity | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-10-29T20:30:33.011Z
- refresh | /articles/evenements/ville-de-noel-d-arras-2026-en-famille-grande-roue-patinoire-et-horaires/ | 2026-11-23T13:28:43.287Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
