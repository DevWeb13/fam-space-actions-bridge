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
title: "Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle?"
subtitle: Une carte municipale gratuite pour réduire certains tarifs de loisirs, avec des conditions qui vont au-delà des seules familles nombreuses
summary: La carte famille de Bourges est gratuite et ouvre droit à des tarifs réduits dans certaines structures municipales. Voici qui peut la demander et comment l'utiliser.
slug: carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle
status: published
publishedAt: 2026-08-28T14:01:50+02:00
updatedAt: 2026-08-31T13:41:38+02:00
category: vie-pratique
readingTime: 4
location:
  city: Bourges
  department: Cher
  region: Centre-Val de Loire
topic:
  key: vie-pratique|bourges|carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle|2026
  keywords:
    - carte famille Bourges
    - aides familles Bourges
image:
  src: /images/articles/2026/08/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle.webp
  alt: Hôtel de Ville de Bourges où les familles peuvent effectuer leurs démarches municipales
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(08)/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/index.md
  targetSha: 5d458a693690e6cdcdf9027d1a276fd87a94cab7
  targetUrl: /articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/
  decision: Un parent qui habite Bourges distingue la carte famille municipale, qui donne des tarifs réduits, de l'Espace Familles en ligne, qui sert aux démarches des enfants, et sait quelle démarche faire dans chaque cas et avec quelles pièces.
  affiliationPotential: "Absence d'affiliation naturelle: démarche municipale locale, aucun hébergement ni billet à ajouter."
  gsc:
    retrievedAt: 2026-12-21T08:55:29.845Z
    dataThrough: 2026-12-19
    signal: coverage_loss
    basis: "Visibilité récente : 108 impressions sur trois jours, puis 23 sur les trois derniers jours consolidés; cause non établie. Baisse d'exposition sur les requêtes visibles (ratio 0.211), sans recul de classement comparable établi."
    peakStart: 2026-12-13
    peakEnd: 2026-12-15
    recentStart: 2026-12-17
    recentEnd: 2026-12-19
    peakImpressions: 108
    recentImpressions: 23
    commonQueries: 1
    positionDelta: -0.822
    impressionRatio: 0.211
    focusQueries:
      - espace famille bourges
      - portail famille bourges
      - espace famille mairie
      - mairie espace famille
      - mairie de bourges espace famille
---

## Mission retenue
Refresh de l'article carte famille de Bourges. L'article répond bien à l'éligibilité, mais il ne traite qu'en deux lignes, en fin de texte, l'Espace Familles de la Ville, alors que les recherches qui mènent à cette page portent d'abord sur « espace famille » et « portail famille » à Bourges. Il renvoie aussi la liste des pièces à fournir à la page officielle sans la résumer.

## Pourquoi cette mission
C'est le candidat en chute rapide le plus fort du snapshot du jour, avec un signal de perte de couverture: l'exposition baisse sur les requêtes visibles sans recul de classement comparable établi. La lacune est indépendante du signal et vérifiée sur les pages officielles de la Ville le 21 décembre 2026: l'Espace Familles est un guichet en ligne distinct de la carte, et l'article ne permet pas au lecteur arrivé avec cette intention de comprendre quoi y faire ni comment y accéder.

## Décision du lecteur
Le parent berruyer doit repartir en sachant: pour des tarifs réduits aux piscines ou au Muséum, c'est la carte famille, demandée à l'Accueil Famille ou en mairie annexe; pour les inscriptions, réservations, factures et attestations liées aux enfants, c'est l'Espace Familles en ligne, avec un compte personnel. Il doit aussi savoir quelles pièces préparer avant de se déplacer pour la carte.

## Faits à traiter
- Ajouter tôt dans l'article une distinction claire carte famille / Espace Familles, sans transformer l'article en doublon d'un guide complet du portail.
- Espace Familles, d'après la page actuelle de la Ville: guichet en ligne, partie publique et partie privée avec identifiant et mot de passe; consultation des présences et absences des enfants, consultation et paiement des factures, dématérialisation des factures, demandes d'attestation fiscale ou de présence, modification des coordonnées, demande de réinscription à une activité déjà fréquentée, actualités publiques et privées.
- La FAQ officielle du portail, actualisée le 26 août 2022, décrit en plus la création du compte avec une clé citoyen délivrée par le service accueil famille, la gestion des inscriptions et réservations cantine, périscolaire et centres de loisirs, la consultation du quotient familial et la simulation de tarifs. Document ancien: revérifier chaque point retenu sur une source municipale actuelle avant de l'affirmer, en particulier la clé citoyen, les délais de réservation et les numéros de téléphone; écarter ce qui ne peut pas être confirmé.
- Résumer la liste officielle des pièces à fournir pour la carte: photo d'identité récente par carte demandée, justificatif de nationalité des parents selon la situation, justificatif de domicile récent, livret de famille ou extraits d'acte de naissance de tous les membres; pièces complémentaires selon la situation familiale (attestation de l'organisme versant les allocations familiales de moins de 6 mois, certificat de vie maritale, PACS, jugement de divorce, tutelle ou enfant recueilli); justificatif de revenus pour les familles monoparentales ou modestes de moins de 3 enfants. Rester en résumé utile, sans recopier toute la page.
- Préserver ce qui est juste et vérifié le 21 décembre 2026 sur la page officielle: résidence à Bourges obligatoire, au moins 3 enfants de moins de 18 ans, familles recomposées au moins 5 enfants mineurs vivant ensemble depuis 3 ans, familles monoparentales ou modestes sous le plafond de l'allocation de rentrée scolaire, carte gratuite valable trois ans jusqu'aux 18 ans des enfants, présentation à l'entrée des structures municipales, réductions notamment piscines et Muséum pour des activités non indexées sur le quotient familial.
- Préserver la distinction avec la carte Familles nombreuses nationale et le passage sur la Caisse des écoles, toujours utiles.
- Ne pas affirmer de tarif chiffré piscines ou Muséum sans grille tarifaire municipale actuelle ouverte; sinon garder la formulation conditionnelle existante.

## Sources de départ
- Ville de Bourges, carte famille: https://www.ville-bourges.fr/site/carte-famille
- Ville de Bourges, pièces à fournir pour la carte famille: https://www.ville-bourges.fr/site/a-tout-age_pieces-carte-famille
- Ville de Bourges, Espace familles: https://www.ville-bourges.fr/site/espace-familles
- Ville de Bourges, FAQ utilisation du portail famille (actualisée le 26 août 2022, à revérifier): https://www.ville-bourges.fr/__medias__/files/pdfs/FAQ-espace-familles.pdf

## Affiliation
Absence d'affiliation naturelle. Démarche municipale locale sans logique de déplacement: aucun hébergement, aucun billet, aucun lien partenaire à ajouter.

## Continuations internes
- L'article Bourges en famille à petit budget peut prendre le relais sur les sorties peu chères; ne pas redévelopper ce sujet ici.
- Garder le maillage existant vers les pages municipales officielles, qui sont les sources responsables des deux démarches.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(08)/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/index.md

---
title: "Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle?"
subtitle: Une carte municipale gratuite pour réduire certains tarifs de loisirs, avec des conditions qui vont au-delà des seules familles nombreuses
summary: La carte famille de Bourges est gratuite et ouvre droit à des tarifs réduits dans certaines structures municipales. Voici qui peut la demander et comment l'utiliser.
slug: carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle
status: published
publishedAt: 2026-08-28T14:01:50+02:00
updatedAt: 2026-08-31T13:41:38+02:00
category: vie-pratique
readingTime: 4
location:
  city: Bourges
  department: Cher
  region: Centre-Val de Loire
topic:
  key: vie-pratique|bourges|carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle|2026
  keywords:
    - carte famille Bourges
    - aides familles Bourges
image:
  src: "/images/articles/2026/08/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle.webp"
  alt: "Hôtel de Ville de Bourges où les familles peuvent effectuer leurs démarches municipales"
---
<!-- article-image-credit -->
*Photo: [Jgm18](https://commons.wikimedia.org/wiki/File:Bourges_mairie_de_la_ville_de_Bourges_18000_france_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Bourges, certaines familles peuvent demander gratuitement une carte municipale qui donne accès à des tarifs réduits dans des structures de la ville. Son nom peut prêter à confusion: la carte famille de Bourges n'est pas réservée uniquement aux foyers ayant trois enfants ou plus.

La [Ville de Bourges détaille les conditions de la carte famille](https://www.ville-bourges.fr/site/carte-famille), sa durée de validité et les équipements concernés. Avant de vous déplacer, vérifiez aussi sur cette page la liste des justificatifs demandés.

## Qui peut demander la carte famille?

Il faut d'abord habiter Bourges. La Ville prévoit ensuite plusieurs situations permettant d'obtenir la carte.

Elle peut être délivrée aux familles ayant au moins trois enfants de moins de 18 ans. Une règle spécifique existe pour les familles recomposées: la Ville indique au moins cinq enfants mineurs vivant ensemble depuis trois ans.

La carte est également ouverte à certaines familles monoparentales ou modestes lorsque leurs revenus ne dépassent pas le plafond retenu pour l'attribution de l'allocation de rentrée scolaire.

Ce dernier point est important: un parent seul avec un ou deux enfants peut donc avoir intérêt à vérifier son éligibilité, même s'il ne correspond pas à l'image classique d'une famille nombreuse.

## Combien coûte la carte et combien de temps est-elle valable?

La carte est gratuite. La Ville annonce une validité de trois ans, dans la limite des 18 ans des enfants concernés.

Il ne s'agit pas d'une réduction automatique appliquée à tous les services municipaux. Bourges l'a créée pour diminuer certains tarifs qui ne sont pas déjà calculés selon le quotient familial.

La page municipale cite notamment les **piscines** et le **Muséum** parmi les équipements où la carte peut ouvrir droit à une réduction. Pour une activité précise, mieux vaut contrôler le tarif en vigueur au moment où vous prévoyez de l'utiliser, car les grilles tarifaires peuvent évoluer.

## Comment demander la carte?

La démarche se fait auprès de l'Accueil Famille de l'Hôtel de Ville ou dans une mairie annexe. La mairie centrale se trouve au 11 rue Jacques Rimbault à Bourges.

Pour éviter un déplacement inutile, consultez d'abord la liste des pièces demandées depuis la page officielle de la carte. Vous pouvez également joindre la mairie au [02 48 57 80 00](tel:+33248578000) si votre situation familiale ou vos justificatifs nécessitent une vérification préalable.

Une fois la carte obtenue, chaque membre concerné doit la présenter à l'entrée des structures municipales pour bénéficier du tarif prévu.

## Ne la confondez pas avec la carte Familles nombreuses de la SNCF

La carte de Bourges reprend l'idée d'une carte destinée à alléger certaines dépenses familiales, mais elle reste un dispositif municipal. Elle ne remplace donc pas la carte Familles nombreuses nationale et ne donne pas automatiquement droit à des réductions sur les trains ou chez des partenaires privés.

Inversement, les critères berruyers ne sont pas strictement ceux de la carte SNCF. C'est notamment le cas pour les foyers monoparentaux ou modestes prévus dans les conditions de la Ville.

## Et si la carte ne s'applique pas à votre dépense?

À Bourges, plusieurs services liés aux enfants utilisent déjà le quotient familial ou leurs propres conditions tarifaires. La carte famille n'est donc qu'un levier parmi d'autres.

Pour les démarches concernant les activités municipales, la restauration, le périscolaire ou les loisirs, l'[Espace Familles de Bourges](https://www.ville-bourges.fr/site/espace-familles) permet de suivre différentes demandes et consommations liées aux enfants.

Les familles en difficulté financière peuvent aussi avoir intérêt à connaître la Caisse des écoles. Elle peut intervenir notamment pour la restauration scolaire, l'accueil périscolaire ou les centres de loisirs des enfants domiciliés à Bourges et scolarisés dans les écoles publiques maternelles et élémentaires. La [Ville explique comment solliciter la Caisse des écoles](https://www.ville-bourges.fr/site/intergeneration_caisse-ecoles), notamment en passant par une assistante sociale de quartier.

## Ce qu'il faut vérifier avant de vous déplacer

Si vous pensez remplir les conditions, vérifiez quatre points: votre domicile à Bourges, la situation familiale correspondant à l'un des critères, les justificatifs demandés et l'activité sur laquelle vous souhaitez utiliser la carte.

La démarche elle-même est gratuite. L'intérêt est surtout de l'avoir en amont, puis de penser à la présenter lorsque vous utilisez une structure municipale concernée. Pour une famille qui fréquente régulièrement les piscines, le Muséum ou d'autres services éligibles, cette vérification peut éviter de payer plusieurs fois le plein tarif alors qu'une réduction municipale est disponible.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/bourges-en-famille-ou-dormir-pour-visiter-sans-voiture/ | Bourges en famille: où dormir pour visiter sans voiture | voyages | Bourges, Cher, Centre-Val de Loire
- /articles/maison/encombrants-a-bourges-quand-sortir-meubles-et-gros-objets/ | Encombrants à Bourges: quand sortir meubles et gros objets | maison | Bourges, Cher, Centre-Val de Loire
- /articles/bons-plans/bourges-en-famille-a-petit-budget-musees-cathedrale-et-jardins/ | Bourges en famille à petit budget: musées, cathédrale et jardins | bons-plans | Bourges, Cher, Centre-Val de Loire
- /articles/maison/ecotravo-a-rennes-metropole-qui-peut-obtenir-jusqu-a-15-000-pour-renover-sa-maison/ | écoTravo à Rennes Métropole: qui peut obtenir jusqu'à 15 000 € pour rénover sa maison? | maison | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/guad-iles-qui-peut-obtenir-la-reduction-sur-les-traversees-en-guadeloupe/ | GUAD'ÎLES: qui peut obtenir la réduction sur les traversées en Guadeloupe ? | vie-pratique | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-cher-ou-aller-avec-son-tout-petit/ | Lieux d’accueil enfants-parents dans le Cher: où aller avec son tout-petit ? | parentalite | Cher, Centre-Val de Loire
- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/galette-aux-pommes-de-terre-du-berry-une-recette-a-faire-en-famille/ | Galette aux pommes de terre du Berry: une recette à faire en famille | cuisine | Bourges, Cher, Centre-Val de Loire
- /articles/vie-pratique/carte-famille-de-bourges-qui-peut-l-obtenir-et-a-quoi-sert-elle/ | Carte famille de Bourges: qui peut l'obtenir et à quoi sert-elle? | vie-pratique | Bourges, Cher, Centre-Val de Loire
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire
- /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | Au Creux de l'Oreille 2026 à Noirlac: spectacles et ateliers en famille du 17 au 22 octobre | evenements | Bruère-Allichamps, Cher, Centre-Val de Loire
- /articles/voyages/week-end-en-famille-au-lac-de-sidiailles-activites-baignade-et-budget/ | Week-end en famille au lac de Sidiailles: activités, baignade et budget | voyages | Sidiailles, Cher, Centre-Val de Loire
- /articles/evenements/guinguette-familles-rians-2026/ | Guinguette des familles 2026 à Rians: les rendez-vous à ne pas manquer jusqu’au 12 août | evenements | Rians, Cher, Centre-Val de Loire
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/evenements/au-creux-de-l-oreille-2026-a-noirlac-quels-spectacles-et-ateliers-choisir-avec-les-enfants/ | 2026-10-14T13:49:08.708Z
- refresh | /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | 2026-10-06T08:50:37.159Z
- refresh | /articles/maison/encombrants-a-bourges-quand-sortir-meubles-et-gros-objets/ | 2026-10-03T03:24:30.315Z
- refresh | /articles/maison/encombrants-a-bourges-quand-sortir-meubles-et-gros-objets/ | 2026-11-19T12:34:11.025Z
- refresh | /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | 2026-12-19T14:27:42.399Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
