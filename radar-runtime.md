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
title: "Noël à Chambord 2026 avec des enfants: quand venir et que prévoir"
subtitle: Le Noël gourmand de Gargantua se déroule du 28 novembre 2026 au 17 janvier 2027, avec animations familiales surtout en décembre
summary: Noël à Chambord revient du 28 novembre 2026 au 17 janvier 2027. Dates, animations, billets et conseils pour choisir le bon jour avec des enfants.
slug: noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir
status: published
publishedAt: 2026-09-07T09:18:54+02:00
updatedAt: 2026-09-07T16:26:58+02:00
eventEndsAt: 2027-01-17
category: evenements
readingTime: 5
location:
  city: Chambord
  department: Loir-et-Cher
  region: Centre-Val de Loire
topic:
  key: evenements|chambord|noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir|2026
  keywords:
    - Noël à Chambord 2026
    - Chambord Noël enfants
image:
  src: /images/articles/2026/09/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir.webp
  alt: Château de Chambord sous la neige en hiver
affiliate:
  enabled: true
  type: travel
  destination: Chambord
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(09)/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir/index.md
  targetSha: d122aff24a6a466849618c38cdc38bff052f4127
  targetUrl: /articles/evenements/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir/
  decision: Choisir le bon jour entre le 29 décembre 2026 et le 17 janvier 2027 selon ce qui reste réellement au programme, et décider si le billet jumelé avec le spectacle vaut son prix pour la famille
  affiliationPotential: Conserver le lien Klook existant pour l'entrée château et jardins seule, sans le présenter comme un billet spectacle ; revérifier son contenu exact avant rédaction
  gsc:
    retrievedAt: 2026-12-29T01:23:06.673Z
    dataThrough: 2026-12-27
    signal: needs_query_check
    basis: "Visibilité récente : 40 impressions sur trois jours, puis 13 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-18
    peakEnd: 2026-12-20
    recentStart: 2026-12-25
    recentEnd: 2026-12-27
    peakImpressions: 40
    recentImpressions: 13
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël à Chambord 2026
      - Chambord Noël enfants
---

## Mission retenue
Refresh de l'article Noël à Chambord 2026, publié le 7 septembre 2026 et non actualisé depuis, alors que l'événement court jusqu'au 17 janvier 2027. L'article actuel parle surtout des week-ends de décembre, déjà passés, et ignore le spectacle familial des vacances.

## Pourquoi cette mission
Signal Search Console : article en baisse rapide, 40 impressions du 18 au 20 décembre puis 13 du 25 au 27 décembre, cause non établie. La justification n'est pas la baisse seule : le programme officiel a été précisé depuis septembre et plusieurs informations décisives manquent ou sont périmées, avec des échéances proches (animations nature jusqu'au 30 décembre, spectacle et animations Cavalcade jusqu'au 2 janvier). Les autres articles en baisse rapide examinés avant celui-ci sont récents ou déjà actualisés fin décembre, sans lacune comparable.

## Décision du lecteur
Savoir, pour une visite entre le 29 décembre et le 17 janvier, ce que les enfants verront vraiment selon le jour choisi, ce qui a déjà pris fin, et si le billet jumelé château et spectacle est préférable à la seule entrée, compte tenu des gratuités enfants.

## Faits à traiter
- Ajouter le spectacle « Le Réveillon de Gargantua » : du 19 décembre 2026 au 2 janvier 2027, sauf 25 décembre et 1er janvier, séances à 11 h et 15 h (11 h et 14 h les 24 et 31 décembre), durée 1 heure, tout public, accessible aux personnes en situation de handicap, 300 places. Revérifier la grille complète du billet jumelé par âge et par résidence EEE ou hors EEE avant tout prix affirmé : le communiqué officiel annonce 36,50 €, 20 € et 16 € selon l'âge, à confirmer ligne par ligne.
- Distinguer ce qui reste après Noël : animations de la compagnie Cavalcade jusqu'au 2 janvier incluses dans l'entrée, animations nature jusqu'au 30 décembre, carrousel et jeux du XVIe au XVIIIe siècle jusqu'au 17 janvier, espace Autour du Puits de 12 h à 19 h pendant les vacances scolaires. Ne plus présenter comme à venir les lectures de contes (terminées le 20 décembre), la rencontre avec le Père Noël (terminée le 23 décembre) ni les activités Renaissance (terminées le 13 décembre).
- Signaler la fermeture de l'aile royale depuis le 1er décembre 2026 : chambre de François Ier, garde-robe, cabinet de travail et salle du roi fermés, oratoire accessible. Vérifier aussi l'état du Logis des enfants, annoncé fermé jusqu'à nouvel ordre sur le site officiel, avant de renvoyer vers le guide permanent.
- Revérifier les horaires du 29 décembre au 17 janvier sur la page officielle des horaires : l'article annonce 9 h à 18 h jusqu'au 2 janvier puis 9 h à 17 h du 3 au 17 janvier avec fermeture le lundi 11 janvier, mais la page officielle consultée le 29 décembre donne des indications contradictoires pour le 3 janvier et ne liste que les lundis 18 et 25 janvier comme fermés. Trancher avec la source officielle à jour, sans recopier l'ancienne version.
- Préserver ce qui reste vrai et utile : thème Gargantua, exposition « Les Festins de Chambord » au deuxième étage sans supplément au droit d'entrée, gratuités moins de 18 ans et 18-25 ans selon justificatif, parking 8 € et distances P0, P2, P3, conseil d'arrivée le matin. Revérifier tarifs d'entrée EEE et hors EEE avant republication.

## Sources de départ
- Domaine national de Chambord, page Noël : https://www.chambord.org/fr/agenda/noel-au-chateau-chambord/
- Domaine national de Chambord, spectacle Le Réveillon de Gargantua : https://www.chambord.org/programme/spectacle/spectacle-le-reveillon-de-gargantua
- Domaine national de Chambord, communiqué Noël gourmand du 2 novembre 2026 : https://www.chambord.org/assets/n/848efa4a/noel_2026_communique_de_presse.pdf
- Domaine national de Chambord, horaires et lieux : https://www.chambord.org/informations-pratiques/horaires-et-lieux

## Affiliation
Le lien Klook existant couvre l'entrée château et jardins, avec exposition temporaire selon l'article actuel : le conserver pour ce seul usage après revérification de l'offre exacte, et ne jamais le présenter comme donnant accès au spectacle, qui relève du billet jumelé officiel. Aucun nouvel hébergement n'est retenu dans ce brief ; si la phase suivante en ajoute un, il devra être vérifié pour une famille près de Chambord selon les règles partenaires.

## Continuations internes
- Le guide permanent du château de Chambord en famille prend le relais sur la visite hors Noël, les poussettes et l'accessibilité : ne pas le redévelopper ici, mais corriger le renvoi si le Logis des enfants reste fermé.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(09)/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir/index.md

---
title: "Noël à Chambord 2026 avec des enfants: quand venir et que prévoir"
subtitle: Le Noël gourmand de Gargantua se déroule du 28 novembre 2026 au 17 janvier 2027, avec animations familiales surtout en décembre
summary: Noël à Chambord revient du 28 novembre 2026 au 17 janvier 2027. Dates, animations, billets et conseils pour choisir le bon jour avec des enfants.
slug: noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir
status: published
publishedAt: 2026-09-07T09:18:54+02:00
updatedAt: 2026-09-07T16:26:58+02:00
eventEndsAt: 2027-01-17
category: evenements
readingTime: 5
location:
  city: Chambord
  department: Loir-et-Cher
  region: Centre-Val de Loire
topic:
  key: evenements|chambord|noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir|2026
  keywords:
    - Noël à Chambord 2026
    - Chambord Noël enfants
image:
  src: "/images/articles/2026/09/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir.webp"
  alt: "Château de Chambord sous la neige en hiver"
affiliate:
  enabled: true
  type: travel
  destination: Chambord
---
<!-- article-image-credit -->
*Photo: [Arrnicel](https://commons.wikimedia.org/wiki/File:Ch%C3%A2teau_de_Chambord_sous_la_neige_(2).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Noël à Chambord revient du 28 novembre 2026 au 17 janvier 2027 avec une édition intitulée « Le Noël gourmand de Gargantua ». Pour une famille, le choix du jour compte davantage que pour une visite classique: les décors restent visibles pendant toute la période, mais une partie des animations se concentre sur les week-ends de décembre.

Si vous ne connaissez pas encore le domaine, notre guide du [château de Chambord avec des enfants](/articles/sorties/chateau-de-chambord-en-famille-tarifs-2026-activites-et-conseils-de-visite/) détaille la visite permanente, le Logis des enfants, les poussettes et l'accessibilité. Ici, l'objectif est surtout de choisir le bon créneau pour profiter de l'ambiance de Noël sans transformer la journée en course.

## Quel jour choisir pour profiter vraiment de Noël à Chambord?

Le programme officiel 2026 annonce des animations tous les week-ends de décembre: déambulations, jeux anciens, animations Renaissance, peintures sur chocolat et ateliers nature. Si les enfants viennent surtout pour l'ambiance festive et les activités, un samedi ou un dimanche de décembre est donc le choix le plus sûr.

En dehors de ces week-ends, le château reste décoré dans le cadre de l'événement et l'exposition temporaire « Les Festins de Chambord » complète la visite. Elle reconstitue quatre repas emblématiques de l'histoire du château et sert de fil conducteur au thème gourmand de cette édition.

Le programme peut encore préciser les horaires et le détail de certaines animations. Avant de partir, consultez la [page officielle de Noël à Chambord](https://www.chambord.org/fr/agenda/noel-au-chateau-chambord/) plutôt que de vous fier à un ancien programme de Noël.

## Combien coûte l'entrée pour une famille?

En 2026, l'entrée château et jardins coûte 21 € pour un adulte ressortissant ou résident d'un pays de l'Espace économique européen, sur présentation d'un justificatif. Le tarif de référence est de 31 € pour un visiteur individuel qui n'est ni ressortissant ni résident de l'EEE.

Les moins de 18 ans bénéficient de la gratuité en visite individuelle sur présentation d'un justificatif. Les 18-25 ans ressortissants de l'Union européenne, ainsi que les ressortissants ou résidents de l'EEE dans cette tranche d'âge, bénéficient également de la gratuité.

Pour l'adulte qui doit acheter son entrée, le [billet pour le château de Chambord sur Klook](https://tp.media/r?campaign_id=137&marker=728434&p=4110&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.klook.com%2Factivity%2F92988-chateau-de-chambord-ticket%2F) comprend l'accès au château, aux jardins à la française et à l'exposition temporaire. Le billet enfant reste inutile lorsqu'il relève de la gratuité officielle: gardez simplement les justificatifs nécessaires le jour de la visite.

## Faut-il venir dès l'ouverture?

Du 28 novembre au 18 décembre 2026, le château est en horaire de basse saison avec une ouverture de 9h à 17h. Du 19 décembre 2026 au 2 janvier 2027, l'ouverture passe de 9h à 18h. Le 24 et le 31 décembre, la fermeture est avancée à 16h. Le château est fermé le 25 décembre et le 1er janvier.

Du 3 au 17 janvier 2027, le château revient à un horaire de 9h à 17h. Il sera fermé le lundi 11 janvier 2027.

Avec de jeunes enfants, arriver le matin reste le choix le plus confortable. Vous pouvez commencer par les salles du château avant l'affluence, faire une pause au milieu de la journée puis garder les animations de Noël pour l'après-midi si elles sont programmées ce jour-là.

Pour une visite en décembre, évitez d'arriver en fin d'après-midi en pensant ne voir que les animations: certaines activités familiales peuvent avoir leur propre plage horaire et l'accès au château s'arrête avant la fermeture générale.

## Que verront les enfants pendant l'édition 2026?

Le thème 2026 s'inspire de Gargantua, le géant imaginé par François Rabelais. Les décors de Noël reprennent les idées de gourmandise, d'abondance et de fantaisie, en lien avec l'exposition « Les Festins de Chambord » installée au deuxième étage.

Le domaine annonce aussi des visites guidées consacrées aux cuisines historiques, intitulées « Vestiges & secrets de cuisine ». Pour une première sortie avec des enfants, il n'est pas nécessaire de cumuler toutes les propositions: le château, les décors et une ou deux animations suffisent largement à remplir une journée.

Les familles qui connaissent déjà Chambord peuvent au contraire utiliser cette édition comme une visite différente, centrée sur les décors, les animations et l'exposition temporaire plutôt que sur un nouveau parcours complet du monument.

## Parking: prévoir 8 € et quelques minutes de marche

Les parkings de Chambord sont ouverts 24h/24 et ne se réservent pas. Pour une voiture de moins de 2,10 m, les parkings P0, P2 et P3 coûtent 8 € par jour en 2026. Le P0 se situe à environ 600 m du château, le P2 à 750 m et le P3 à 850 m.

Avec une poussette ou de jeunes enfants, le P0 est le plus simple lorsqu'il reste de la place. Le paiement peut se faire par carte aux bornes automatiques. Le domaine conseille de régler le stationnement dès l'arrivée, ce qui évite de devoir y penser au moment du départ.

L'adresse à saisir pour l'itinéraire est [Château de Chambord, 41250 Chambord](https://www.google.com/maps/search/?api=1&query=Chateau+de+Chambord+41250+Chambord).

## Le choix le plus simple avec des enfants

Pour profiter réellement de l'événement, privilégiez un week-end de décembre, arrivez le matin et gardez une partie de l'après-midi pour les animations. Réservez seulement l'entrée adulte nécessaire, prenez les justificatifs de gratuité des enfants et prévoyez 8 € de stationnement si vous venez en voiture.

Si votre priorité est simplement de découvrir le château dans une ambiance décorée, un jour de semaine peut être plus calme. En revanche, si les enfants attendent surtout jeux, ateliers et déambulations, vérifiez le programme du jour avant de partir: c'est ce détail qui fera la différence entre une belle visite de Chambord décoré et une vraie journée de Noël au château.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/noel-2026-a-l-ecomusee-d-alsace-en-famille-quand-venir-et-que-prevoir/ | Noël 2026 à l'Écomusée d'Alsace en famille: quand venir et que prévoir? | activites | Ungersheim, Haut-Rhin, Grand Est
- /articles/sorties/chateau-de-chambord-en-famille-tarifs-2026-activites-et-conseils-de-visite/ | Château de Chambord en famille: tarifs 2026, activités et conseils de visite | sorties | Chambord, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/lumieres-de-noel-a-montbeliard-2026-quel-jour-venir-avec-des-enfants/ | Lumières de Noël à Montbéliard 2026: quel jour venir avec des enfants? | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/ | Pass châteaux du Loir-et-Cher: quelles économies en famille ? | bons-plans | Loir-et-Cher, Centre-Val de Loire
- /articles/activites/musee-soulages-a-rodez-les-activites-famille-a-reserver-pour-l-ete-2026/ | Musée Soulages à Rodez en famille: que faire avec des enfants? | activites | Rodez, Aveyron, Occitanie
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/sorties/zoo-de-labenne-avec-des-enfants-quelle-duree-prevoir-et-quel-billet-choisir/ | Zoo de Labenne avec des enfants: quelle durée prévoir et quel billet choisir ? | sorties | Labenne, Landes, Nouvelle-Aquitaine
- /articles/evenements/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir/ | Noël à Chambord 2026 avec des enfants: quand venir et que prévoir | evenements | Chambord, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/la-familia-dans-le-loir-et-cher-quels-spectacles-voir-en-famille-de-fevrier-a-mai-2027/ | La Familia dans le Loir-et-Cher: quels spectacles voir en famille de février à mai 2027 ? | evenements | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/son-et-lumiere-de-blois-en-famille-a-quel-age-y-aller-et-comment-organiser-la-soiree/ | Son et lumière de Blois en famille: à quel âge y aller et comment organiser la soirée ? | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/vendome-en-famille-chateau-en-ruines-bras-du-loir-et-abbaye-en-une-journee/ | Vendôme en famille: château en ruines, bras du Loir et abbaye en une journée | voyages | Vendôme, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/beauval-en-hiver-en-famille-animaux-serres-et-parcours-adaptes-aux-enfants/ | Beauval en hiver en famille: animaux, serres et parcours adaptés aux enfants | activites | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/romorantin-en-famille-deux-musees-entre-nature-de-sologne-et-voitures-matra/ | Romorantin en famille: deux musées entre nature de Sologne et voitures Matra | sorties | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/cuisine/ateliers-de-cuisine-en-famille-dans-le-loir-et-cher-chocolat-patisserie-ou-legumes/ | Ateliers de cuisine en famille dans le Loir-et-Cher: chocolat, pâtisserie ou légumes ? | cuisine | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | Noël 2026 au château royal de Blois: décors, spectacles et tarifs en famille | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/dinos-alive-a-portet-sur-garonne-en-famille-dinosaures-grandeur-nature-et-billets/ | Dinos Alive à Portet-sur-Garonne en famille: dinosaures grandeur nature et billets | evenements | Portet-sur-Garonne, Haute-Garonne, Occitanie
- /articles/evenements/bapteme-de-parapente-a-saint-leu-en-famille-age-formules-et-atterrissage-sur-la-plage/ | Baptême de parapente à Saint-Leu en famille: âge, formules et atterrissage sur la plage | evenements | Saint-Leu, La Réunion, La Réunion
- /articles/evenements/a-saint-francois-decouvrir-la-pointe-des-chateaux-en-famille-de-la-grande-croix-aux-salines/ | À Saint-François, découvrir la Pointe des Châteaux en famille, de la grande croix aux salines | evenements | Saint-François, Guadeloupe, Guadeloupe
- /articles/evenements/longueur-d-ondes-2027-a-brest-en-famille-atelier-micro-des-5-ans-ecoutes-3-6-ans-et-mineurs-gratuits/ | Longueur d'ondes 2027 à Brest en famille: atelier micro dès 5 ans, écoutes 3-6 ans et mineurs gratuits | evenements | Brest, Finistère, Bretagne

### Historique Radar lié

- refresh | /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/ | 2026-12-13T14:26:39.837Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-11-18T14:33:26.167Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- opportunity | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-10-27T22:28:21.356Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
