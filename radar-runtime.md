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
title: À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents
subtitle: "Parcours au sol, filet suspendu ou baudrier: choisir selon la taille et les envies de chacun"
summary: Au Parc Aventure Moriani, jeux au sol et parcours dans les arbres permettent de varier les plaisirs en famille. Tailles minimales, tarifs et ouverture pendant les vacances scolaires.
slug: a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents
status: published
publishedAt: 2026-12-10T11:09:00+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: San-Nicolao
  department: Haute-Corse
  region: Corse
topic:
  key: sorties|san-nicolao|a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents|2026
  keywords:
    - Parc Aventure Moriani
    - accrobranche en famille en Corse
image:
  src: /images/articles/2026/12/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents.webp
  alt: Vue de l'église Saint-Nicolas, de Moriani-Plage et du littoral de San-Nicolao en Corse.
sources:
  - title: Agence du tourisme de la Corse - Parc Aventure Moriani
    url: https://www.visit-corsica.com/fr/Mon-sejour/Activites-Loisirs/Toutes-les-activites/PARC-AVENTURE-MORIANI
  - title: Parc Aventure Moriani - Présentation et tarifs
    url: https://www.parc-aventure-moriani.corsica/
  - title: Parc Aventure Moriani - Activités et tarifs
    url: https://www.parc-aventure-moriani.corsica/activites-tarifs/
  - title: Parc Aventure Moriani - Préparer sa visite
    url: https://www.parc-aventure-moriani.corsica/preparer-visite/
  - title: Parc Aventure Moriani - Conditions générales de vente
    url: https://www.parc-aventure-moriani.corsica/conditions-generales-de-vente/
  - title: Office de tourisme intercommunal de la Costa Verde - Parc Aventure Moriani
    url: https://www.castagniccia-maremonti.com/en/-parc-aventure-moriani-665
affiliate:
  enabled: true
  type: travel
  destination: San-Nicolao
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(12)/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/index.md
  targetSha: 7a4451a789da520f36801ee9aeb3df0a7275beb0
  targetUrl: /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/
  decision: Savoir si le Parc Aventure Moriani est ouvert le jour choisi pendant les vacances scolaires d'hiver, à quelle heure arriver sans perdre une partie de la séance, et quels parcours chaque enfant peut faire selon sa taille.
  affiliationPotential: Conserver l'offre KKday du parc déjà présente. Revérifier l'appartement Booking.com déjà présent (identité, capacité, couchages, cuisine, parking) par la fiche exacte ou la recherche web de repli; s'il reste invérifiable, le remplacer par une autre offre partenaire vérifiable à Moriani, sans le retirer pour le seul motif d'un accès direct bloqué.
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-15
    peakEnd: 2026-12-17
    recentStart: 2026-12-21
    recentEnd: 2026-12-23
    peakImpressions: 32
    recentImpressions: 6
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.154
    focusQueries:
      - accrobranche moriani
      - accrobranche haute-corse
      - parc aventure moriani
      - accrobranche haute corse
      - parcours filets suspendus en corse
---

À Moriani-Plage, sur la commune de San-Nicolao en Haute-Corse, le Parc Aventure Moriani propose une sortie entre cabanes, ateliers suspendus et tyroliennes. Installé en Costa Verde, près de la plage, il permet de découvrir l’accrobranche dès 3 ans, comme le présente l’[Agence du tourisme de la Corse](https://www.visit-corsica.com/fr/Mon-sejour/Activites-Loisirs/Toutes-les-activites/PARC-AVENTURE-MORIANI).

Pour une fratrie, l’intérêt tient à la variété des activités: tous les enfants n’ont pas besoin de rechercher la même hauteur. Le choix dépend toutefois de leur taille, de leurs envies et de l’accompagnement possible par les adultes.

## Au sol, dans un filet ou avec un baudrier

Le parc distingue trois expériences:

- **Le parcours rose, dit Pichoune**, se déroule au sol, entre cabanes et filets, sans baudrier.
- **Le filet suspendu**, accessible dès 3 ans, se pratique sans baudrier à six mètres de hauteur, avec trampoline et descente en toboggan.
- **Les parcours avec baudrier** proposent des ateliers dans les arbres et des tyroliennes, avec des accès différents selon la taille.

Pour un enfant inquiet du vide, le filet suspendu mérite donc autant de réflexion qu’un parcours avec baudrier: l’absence d’équipement ne signifie pas que l’activité reste près du sol.

## Quels parcours selon la taille?

Chaque enfant est mesuré à l’accueil. Selon la fiche des activités publiée par l’exploitant, les seuils sont les suivants:

- **Jaune**: dès 3 ans, avec baudrier.
- **Jaune + et orange**: dès 3 ans et à partir de 1 m.
- **Vert**: à partir de 1,20 m.
- **Bleu et tyrolienne**: à partir de 1,30 m.
- **Rouge**: à partir de 1,40 m.
- **Noir**: à partir de 1,45 m.

La mention «dès 3 ans» ne donne donc pas accès à tous les circuits. Si l’un des enfants mesure moins de 1,30 m, mieux vaut éviter de lui promettre le parcours tyrolienne avec son aîné. Choisissez ensemble parmi les possibilités qui lui sont ouvertes.

## Prévoir l’accompagnement des enfants

Les conditions générales de vente imposent un adulte responsable pour les moins de 14 ans dans les activités collectives. Elles ne détaillent pas, parcours par parcours, les situations où cet adulte doit grimper ou peut accompagner depuis le sol.

**Avant de réserver, communiquez les âges, les tailles et le nombre d’adultes présents.** Faites préciser l’accompagnement attendu en hauteur et l’éventuel tarif d’un adulte qui reste au sol.

Cette vérification compte particulièrement si vous venez seul avec plusieurs enfants souhaitant pratiquer dans des espaces différents. Les châteaux gonflables, destinés aux 3-8 ans, restent sous la responsabilité des parents.

## Quel budget prévoir?

Les tarifs affichés par le parc lors de notre vérification sont de:

- **15 €** pour les activités sans baudrier: parcours rose, espace filet et gonflables;
- **18 €** pour les 3-5 ans avec baudrier;
- **20 €** pour les 6-17 ans;
- **25 €** pour les adultes pratiquants.

Les formules avec baudrier comprennent les parcours accessibles selon la taille et les espaces sans baudrier, dans les limites d’âge propres à chaque activité.

Pour réserver l’accrobranche, vous pouvez consulter l’[offre du Parc Aventure Moriani sur KKday](https://tp.media/r?campaign_id=633&marker=728434&p=9074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.kkday.com%2Ffr%2Fproduct%2F838975). Vérifiez la formule proposée, les espaces inclus, le prix pour chaque participant et les conditions d’annulation à votre date.

## En hiver, confirmer le créneau avant de partir

Pendant les vacances scolaires, le parc annonce une ouverture **7 jours sur 7, toutes zones**, sur sa page pratique; l’[office de tourisme intercommunal de la Costa Verde](https://www.castagniccia-maremonti.com/en/-parc-aventure-moriani-665) confirme cette ouverture 7 jours sur 7 pendant les vacances scolaires. En revanche, l’heure d’ouverture d’hiver n’est pas la même selon la source: l’office de tourisme affiche 10 h à 17 h en hiver, tandis que le parc annonce 11 h à 17 h le week-end d’octobre à mars. Ne partez donc pas sur une heure supposée, surtout un jour férié: confirmez l’heure du jour par téléphone avant de vous déplacer.

Hors vacances scolaires, la grille de l’exploitant annonce une ouverture **le week-end de 11 h à 17 h d’octobre à mars**, et le mercredi uniquement sur réservation.

La durée disponible reste à clarifier: la page pratique affiche aussi des créneaux génériques incompatibles avec ces horaires hivernaux, tandis que les conditions générales de vente évoquent deux heures d’activité.

**Appelez le 06 25 62 81 00** pour confirmer votre date, la durée incluse, l’heure d’arrivée recommandée et la fermeture des parcours. Une arrivée en fin de journée ne garantit pas une séance complète.

En cas de météo incertaine, demandez également quels espaces seront ouverts. Les gonflables peuvent fermer selon les conditions météorologiques. Les CGV distinguent une annulation par le parc d’une interruption après le début de l’activité, avec des modalités de remboursement ou d’avoir différentes.

## Tenue et accès

Le parc demande des chaussures fermées, un pantalon ou un short adapté à l’activité et les cheveux attachés.

Pour les gants, sa page des activités donne deux indications contradictoires: elle les présente comme obligatoires, puis comme fortement conseillés. **Faites confirmer la consigne avant la visite.** Vous pouvez apporter les vôtres; une vente sur place est annoncée à 2 €.

Le parc se situe au **lieu-dit Suarti, à San-Nicolao**. Depuis la RT10, suivez les panneaux Parc Aventure. Un parking se trouve à proximité immédiate de l’entrée.

## Dormir à Moriani pour en faire un week-end

Si vous prolongez la sortie par un séjour en Costa Verde, l’[appartement 6 pers centre de MORIANI](https://www.booking.com/hotel/fr/moriani-centre-lumineux-t3-a-deux-pas-de-la-mer-et-commerces.fr.html) est présenté pour six personnes, avec deux chambres, dont une équipée de deux lits simples, une cuisine équipée et un parking privé gratuit. Renseignez vos dates et les âges des enfants pour vérifier les disponibilités, le montant total et les conditions d’annulation.

Pour une autre journée, notre article sur [Mariana en famille, à Lucciana](/articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/) propose de passer des mosaïques du musée aux vestiges de la cité antique.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(12)/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/index.md

---
title: À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents
subtitle: "Parcours au sol, filet suspendu ou baudrier: choisir selon la taille et les envies de chacun"
summary: Au Parc Aventure Moriani, jeux au sol et parcours dans les arbres permettent de varier les plaisirs en famille. Tailles minimales, tarifs et horaires d’hiver.
slug: a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents
status: published
publishedAt: 2026-12-10T11:09:00+01:00
updatedAt: null
category: sorties
readingTime: 4
publicationOrigin: region
location:
  city: San-Nicolao
  department: Haute-Corse
  region: Corse
topic:
  key: sorties|san-nicolao|a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents|2026
  keywords:
    - Parc Aventure Moriani
    - accrobranche en famille en Corse
image:
  src: "/images/articles/2026/12/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents.webp"
  alt: "Vue de l'église Saint-Nicolas, de Moriani-Plage et du littoral de San-Nicolao en Corse."
sources:
  - title: Agence du tourisme de la Corse - Parc Aventure Moriani
    url: https://www.visit-corsica.com/fr/Mon-sejour/Activites-Loisirs/Toutes-les-activites/PARC-AVENTURE-MORIANI
  - title: Parc Aventure Moriani - Présentation et tarifs
    url: https://www.parc-aventure-moriani.corsica/
  - title: Parc Aventure Moriani - Activités et tarifs
    url: https://www.parc-aventure-moriani.corsica/activites-tarifs/
  - title: Parc Aventure Moriani - Préparer sa visite
    url: https://www.parc-aventure-moriani.corsica/preparer-visite/
  - title: Parc Aventure Moriani - Conditions générales de vente
    url: https://www.parc-aventure-moriani.corsica/conditions-generales-de-vente/
affiliate:
  enabled: true
  type: travel
  destination: San-Nicolao
---

À Moriani-Plage, sur la commune de San-Nicolao en Haute-Corse, le Parc Aventure Moriani propose une sortie entre cabanes, ateliers suspendus et tyroliennes. Installé en Costa Verde, près de la plage, il permet de découvrir l’accrobranche dès 3 ans, comme le présente l’[Agence du tourisme de la Corse](https://www.visit-corsica.com/fr/Mon-sejour/Activites-Loisirs/Toutes-les-activites/PARC-AVENTURE-MORIANI).

Pour une fratrie, l’intérêt tient à la variété des activités: tous les enfants n’ont pas besoin de rechercher la même hauteur. Le choix dépend toutefois de leur taille, de leurs envies et de l’accompagnement possible par les adultes.

## Au sol, dans un filet ou avec un baudrier

Le parc distingue trois expériences:

- **Le parcours rose, dit Pichoune**, se déroule au sol, entre cabanes et filets, sans baudrier.
- **Le filet suspendu**, accessible dès 3 ans, se pratique sans baudrier à six mètres de hauteur, avec trampoline et descente en toboggan.
- **Les parcours avec baudrier** proposent des ateliers dans les arbres et des tyroliennes, avec des accès différents selon la taille.

Pour un enfant inquiet du vide, le filet suspendu mérite donc autant de réflexion qu’un parcours avec baudrier: l’absence d’équipement ne signifie pas que l’activité reste près du sol.

## Quels parcours selon la taille?

Chaque enfant est mesuré à l’accueil. Selon la fiche des activités publiée par l’exploitant, les seuils sont les suivants:

- **Jaune**: dès 3 ans, avec baudrier.
- **Jaune + et orange**: dès 3 ans et à partir de 1 m.
- **Vert**: à partir de 1,20 m.
- **Bleu et tyrolienne**: à partir de 1,30 m.
- **Rouge**: à partir de 1,40 m.
- **Noir**: à partir de 1,45 m.

La mention «dès 3 ans» ne donne donc pas accès à tous les circuits. Si l’un des enfants mesure moins de 1,30 m, mieux vaut éviter de lui promettre le parcours tyrolienne avec son aîné. Choisissez ensemble parmi les possibilités qui lui sont ouvertes.

## Prévoir l’accompagnement des enfants

Les conditions générales de vente imposent un adulte responsable pour les moins de 14 ans dans les activités collectives. Elles ne détaillent pas, parcours par parcours, les situations où cet adulte doit grimper ou peut accompagner depuis le sol.

**Avant de réserver, communiquez les âges, les tailles et le nombre d’adultes présents.** Faites préciser l’accompagnement attendu en hauteur et l’éventuel tarif d’un adulte qui reste au sol.

Cette vérification compte particulièrement si vous venez seul avec plusieurs enfants souhaitant pratiquer dans des espaces différents. Les châteaux gonflables, destinés aux 3-8 ans, restent sous la responsabilité des parents.

## Quel budget prévoir?

Les tarifs affichés par le parc lors de notre vérification sont de:

- **15 €** pour les activités sans baudrier: parcours rose, espace filet et gonflables;
- **18 €** pour les 3-5 ans avec baudrier;
- **20 €** pour les 6-17 ans;
- **25 €** pour les adultes pratiquants.

Les formules avec baudrier comprennent les parcours accessibles selon la taille et les espaces sans baudrier, dans les limites d’âge propres à chaque activité.

Pour réserver l’accrobranche, vous pouvez consulter l’[offre du Parc Aventure Moriani sur KKday](https://tp.media/r?campaign_id=633&marker=728434&p=9074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.kkday.com%2Ffr%2Fproduct%2F838975). Vérifiez la formule proposée, les espaces inclus, le prix pour chaque participant et les conditions d’annulation à votre date.

## En hiver, confirmer le créneau avant de partir

La grille de l’exploitant annonce, hors vacances scolaires, une ouverture **le week-end de 11 h à 17 h d’octobre à mars**, et le mercredi uniquement sur réservation. Les vacances de Noël n’y ont pas de ligne spécifique.

La durée disponible reste à clarifier: la page pratique affiche aussi des créneaux génériques incompatibles avec ces horaires hivernaux, tandis que les conditions générales de vente évoquent deux heures d’activité.

**Appelez le 06 25 62 81 00** pour confirmer votre date, la durée incluse, l’heure d’arrivée recommandée et la fermeture des parcours. Une arrivée en fin de journée ne garantit pas une séance complète.

En cas de météo incertaine, demandez également quels espaces seront ouverts. Les gonflables peuvent fermer selon les conditions météorologiques. Les CGV distinguent une annulation par le parc d’une interruption après le début de l’activité, avec des modalités de remboursement ou d’avoir différentes.

## Tenue et accès

Le parc demande des chaussures fermées, un pantalon ou un short adapté à l’activité et les cheveux attachés.

Pour les gants, sa page des activités donne deux indications contradictoires: elle les présente comme obligatoires, puis comme fortement conseillés. **Faites confirmer la consigne avant la visite.** Vous pouvez apporter les vôtres; une vente sur place est annoncée à 2 €.

Le parc se situe au **lieu-dit Suarti, à San-Nicolao**. Depuis la RT10, suivez les panneaux Parc Aventure. Un parking se trouve à proximité immédiate de l’entrée.

## Dormir à Moriani pour en faire un week-end

Si vous prolongez la sortie par un séjour en Costa Verde, l’[appartement MORIANI Centre Lumineux T3](https://www.booking.com/hotel/fr/moriani-centre-lumineux-t3-a-deux-pas-de-la-mer-et-commerces.fr.html) est présenté pour six personnes, avec deux chambres, dont une équipée de deux lits simples, une cuisine équipée et un parking privé gratuit. Renseignez vos dates et les âges des enfants pour vérifier les disponibilités, le montant total et les conditions d’annulation.

Pour une autre journée, notre article sur [Mariana en famille, à Lucciana](/articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/) propose de passer des mosaïques du musée aux vestiges de la cité antique.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/festival-film-lama-2026-famille/ | Festival du Film de Lama 2026 en Corse: préparer une soirée cinéma en famille | evenements | Lama, Haute-Corse, Corse
- /articles/sorties/parc-family-aventure-en-haute-loire-tarifs-parcours-et-conseils-en-famille/ | Parc Family Aventure La Séauve: tarifs 2026 et parcours dès 3 ans | sorties | La Séauve-sur-Semène, Haute-Loire, Auvergne-Rhône-Alpes
- /articles/sorties/a-cupulatta-en-famille-duree-tarifs-et-conseils-pour-preparer-la-visite/ | A Cupulatta en famille: durée, tarifs et conseils pour préparer la visite | sorties | Vero, Corse-du-Sud, Corse
- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/activites/sherwood-parc-avec-des-enfants-quel-billet-choisir-avant-de-reserver/ | Sherwood Parc avec des enfants: quel billet choisir avant de réserver? | activites | Viarmes, Val-d'Oise, Île-de-France
- /articles/bons-plans/loups-de-chabrieres-en-famille-quel-pass-choisir-en-2026/ | Loups de Chabrières en famille: préparer la visite en 2026 | bons-plans | Sainte-Feyre, Creuse, Nouvelle-Aquitaine
- /articles/evenements/citatella-in-festa-bastia-2026-famille/ | Citatella in Festa 2026 à Bastia: préparer la fête du 15 août en famille | evenements | Bastia, Haute-Corse, Corse
- /articles/voyages/visiter-guedelon-avec-des-enfants-preparer-la-journee-en-2026/ | Visiter Guédelon avec des enfants: préparer la journée en 2026 | voyages | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/sorties/a-moriani-preparer-une-sortie-accrobranche-avec-des-enfants-d-ages-differents/ | À Moriani, préparer une sortie accrobranche avec des enfants d’âges différents | sorties | San-Nicolao, Haute-Corse, Corse
- /articles/voyages/etang-de-biguglia-en-famille-observer-les-oiseaux-en-hiver/ | Étang de Biguglia en famille: observer les oiseaux en hiver | voyages | Haute-Corse, Corse
- /articles/sorties/a-bastia-decouvrir-les-seismes-en-famille-a-la-casa-di-e-scenze/ | À Bastia, découvrir les séismes en famille à la Casa di e Scenze | sorties | Bastia, Haute-Corse, Corse
- /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | Près de Saint-Florent, découvrir la Corse en ULM avec un ado | voyages | Haute-Corse, Corse
- /articles/sorties/mariana-en-famille-du-musee-aux-vestiges-de-la-cite-antique/ | Mariana en famille: du musée aux vestiges de la cité antique | sorties | Lucciana, Haute-Corse, Corse
- /articles/bons-plans/train-de-balagne-en-famille-arrets-plages-et-tarifs-entre-calvi-et-l-ile-rousse/ | Train de Balagne en famille: arrêts, plages et tarifs entre Calvi et L'Île-Rousse | bons-plans | Haute-Corse, Corse
- /articles/maison/a-venaco-composter-en-famille-avec-ou-sans-jardin/ | À Venaco, composter en famille avec ou sans jardin | maison | Venaco, Haute-Corse, Corse
- /articles/parentalite/laep-a-bastia-et-en-balagne-deux-lieux-gratuits-pour-les-tout-petits/ | LAEP à Bastia et en Balagne: deux lieux gratuits pour les tout-petits | parentalite | Bastia, Haute-Corse, Corse
- /articles/cuisine/a-nebbiulinca-a-murato-faut-il-reserver-la-balade-gourmande-autour-de-la-chataigne/ | A Nebbiulinca à Murato: faut-il réserver la balade gourmande autour de la châtaigne? | cuisine | Murato, Haute-Corse, Corse
- /articles/maison/encombrants-a-bastia-ou-deposer-meubles-electromenager-et-dechets-verts/ | Encombrants à Bastia: où déposer meubles, électroménager et déchets verts | maison | Bastia, Haute-Corse, Corse
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/sorties/nancy-en-famille-aquarium-parc-animalier-gratuit-et-musees-offerts-aux-moins-de-26-ans/ | Nancy en famille: aquarium, parc animalier gratuit et musées offerts aux moins de 26 ans | sorties | Nancy, Meurthe-et-Moselle, Grand Est
- /articles/sorties/musee-des-confluences-en-famille-papillons-animaux-et-entree-gratuite-pour-les-enfants/ | Musée des Confluences en famille: papillons, animaux et entrée gratuite pour les enfants | sorties | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/sorties/cite-de-l-espace-a-toulouse-en-famille-pokemon-lunexplorer-et-le-bon-rythme-de-visite/ | Cité de l'espace à Toulouse en famille: Pokémon, LuneXplorer et le bon rythme de visite | sorties | Toulouse, Haute-Garonne, Occitanie

### Historique Radar lié

- refresh | /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | 2026-12-03T13:33:13.984Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
