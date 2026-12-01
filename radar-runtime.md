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
title: "Noël 2026 à Quimper en famille: village, concert et animations gratuites"
subtitle: Dates, lieux, âges et inscriptions pour quatre rendez-vous de décembre
summary: À Quimper, le village de Noël est annoncé du 3 au 31 décembre 2026, un concert gratuit a lieu le 4 décembre et deux animations jeunesse sont prévues le 16 décembre. Horaires, lieux et âges à vérifier avant de venir en famille.
category: evenements
location:
  city: Quimper
  department: Finistère
  region: Bretagne
image:
  src: /images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits.webp
  alt: Place Terre-au-Duc à Quimper et ses maisons anciennes, photographiées hors période de Noël.
sources:
  - title: Ville de Quimper - Appel à candidature pour le Village de Noël 2026
    url: https://www.quimper.bzh/1591-autorisation-d-occupation-du-domaine-public.htm
  - title: Conservatoire de Quimper - Concert de Noël des cuivres du 4 décembre
    url: https://conservatoire.quimper.bzh/actualite/51652/857-4-dec.-concert-de-noel-des-cuivres.htm
  - title: Ville de Quimper - Atelier cré'actif spécial Noël du 16 décembre
    url: https://www.quimper.bzh/evenement/52619/151-atelier-cre-actif-special-noel.htm
  - title: Ville de Quimper - Heure du conte du 16 décembre
    url: https://www.quimper.bzh/evenement/52183/151-heure-du-conte.htm
  - title: Acceslibre - Médiathèque Alain-Gérard
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-alain-gerard/
  - title: Acceslibre - Médiathèque d'Ergué-Armel
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-dergue-armel/
eventEndsAt: 2026-12-31
topic:
  key: evenements|quimper|noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits|2026
  keywords:
    - Noël Quimper 2026 famille
    - village de Noël Quimper 2026
    - animations gratuites Noël Quimper enfants
slug: noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits
status: published
publishedAt: 2026-11-01T18:35:45.768Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Quimper
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/index.md
  targetSha: b8a835f545806fa9de574236baf50262e8615be3
  targetUrl: /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/
  decision: Choisir les dates et animations de Noël adaptées aux enfants à Quimper, connaître les horaires réels des lieux et éviter un déplacement le jour de fermeture.
  affiliationPotential: Conserver l'offre d'hébergement Hôtel de la Gare sur Expedia.fr déjà présente, dont la fiche et la chambre familiale ont été vérifiées; aucune réservation payante indispensable pour les animations municipales gratuites.
  gsc:
    retrievedAt: 2026-12-01T07:36:00.000Z
    dataThrough: 2026-11-29
    signal: uncertain
    basis: "Visibilité récente : 49 impressions sur trois jours, puis 14 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-12
    peakEnd: 2026-11-14
    recentStart: 2026-11-27
    recentEnd: 2026-11-29
    peakImpressions: 49
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.143
    focusQueries:
      - quimper noel 2026
      - quimper noël 2026
---

## Mission retenue
Actualiser le guide Noël 2026 à Quimper à partir du programme définitif « Quimper & Merveilles », publié par la Ville et mis à jour le 1er décembre.

## Pourquoi cette mission
L'article actuellement sur master utilise l'ancien appel à candidatures et annonce le village dès le 3 décembre sans horaires. Le programme municipal actualisé confirme le **4 au 31 décembre, sauf le 25**, fournit les horaires par période et révèle plusieurs animations familiales absentes. Le snapshot signale un rapidDrop (diagnostic « uncertain »): aucune causalité SEO n'est établie; la lacune éditoriale est indépendamment vérifiée. Le sujet est déjà publié: pas de nouvel article en doublon.

## Décision du lecteur
Savoir quel jour venir avec un enfant, à quelle heure et sur quelle place, choisir des activités gratuites selon son âge et distinguer un programme du centre-ville d'un atelier en médiathèque sur inscription.

## Faits à traiter
- Corriger l'ouverture: village place Terre-au-Duc du 4 au 31 décembre, fermé le 25, quinze exposants; horaires du 4 au 18 puis du 19 au 31 et exceptions des 4, 11, 18, 24, 27, 31 décembre. Distinguer ce village des festivités « Quimper & Merveilles » qui durent jusqu'au 3 janvier.
- Rendre utiles quelques choix gratuits vérifiés: illuminations dès le 27 novembre, visites du Père Noël les après-midi annoncés, jeu de l'oie animé place Saint-Corentin, mapping gratuit du 11 au 31 selon ses jours précis, et « La Station » esplanade François-Mitterrand du 19 au 31 (fermée le 25). Distinguer entrée gratuite, dépenses facultatives (photo Père Noël à 4 €) et horaires détaillés.
- Vérifier le concert du 4 décembre avant d'affirmer un lieu ou une heure: la page municipale individuelle affiche 18 h-19 h et Terre-au-Duc / esplanade François-Mitterrand; le programme général actualisé annonce 18 h 30-19 h place Saint-Corentin. Présenter cette divergence explicitement si elle persiste plutôt que d'inventer une certitude.
- Préserver les deux animations des médiathèques le 16 décembre: horaires, lieux différents, gratuité, réservation de l'atelier, numéros, contradictions d'âge déjà documentées; conserver les informations d'accès, sanitaires, les deux images et tous leurs crédits, le lien utile vers Trévarez et l'hébergement familial Expedia. Ne pas traiter les données d'une fiche partenaire comme une preuve du programme municipal.
- Éviter la simple énumération de tout le programme; guider les familles entre marché, animations et lieux.

## Sources de départ
- Ville de Quimper, programme « Quimper & Merveilles » mis à jour le 1er décembre 2026: https://www.quimper.bzh/actualite/52599/151-quimper-merveilles-du-4-decembre-2026-au-3-janvier-2027.htm
- Ville de Quimper, fiche du concert des cuivres mise à jour le 30 novembre: https://www.quimper.bzh/evenement/52921/151-concert-de-noel-des-cuivres.htm
- Ville de Quimper, atelier créatif et Heure du conte du 16 décembre: https://www.quimper.bzh/evenement/52619/151-atelier-cre-actif-special-noel.htm et https://www.quimper.bzh/evenement/52183/151-heure-du-conte.htm

## Affiliation
L'offre actuelle de l'Hôtel de la Gare sur Expedia.fr existe toujours et propose une chambre familiale de quatre personnes. La conserver après contrôle du lien; ne pas en ajouter artificiellement.

## Continuations internes
Conserver le renvoi actuel vers Noël à Trévarez pour la sortie illuminée payante dans le Finistère. Pas de nouvelle page Noël Quimper: rafraîchir l'article existant.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/index.md

---
title: "Noël 2026 à Quimper en famille: village, concert et animations gratuites"
subtitle: Dates, lieux, âges et inscriptions pour quatre rendez-vous de décembre
summary: À Quimper, le village de Noël est annoncé du 3 au 31 décembre 2026, un concert gratuit a lieu le 4 décembre et deux animations jeunesse sont prévues le 16 décembre. Horaires, lieux et âges à vérifier avant de venir en famille.
category: evenements
location:
  city: Quimper
  department: Finistère
  region: Bretagne
image:
  src: "/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits.webp"
  alt: "Place Terre-au-Duc à Quimper et ses maisons anciennes, photographiées hors période de Noël."
sources:
  - title: Ville de Quimper - Appel à candidature pour le Village de Noël 2026
    url: https://www.quimper.bzh/1591-autorisation-d-occupation-du-domaine-public.htm
  - title: Conservatoire de Quimper - Concert de Noël des cuivres du 4 décembre
    url: https://conservatoire.quimper.bzh/actualite/51652/857-4-dec.-concert-de-noel-des-cuivres.htm
  - title: Ville de Quimper - Atelier cré'actif spécial Noël du 16 décembre
    url: https://www.quimper.bzh/evenement/52619/151-atelier-cre-actif-special-noel.htm
  - title: Ville de Quimper - Heure du conte du 16 décembre
    url: https://www.quimper.bzh/evenement/52183/151-heure-du-conte.htm
  - title: Acceslibre - Médiathèque Alain-Gérard
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-alain-gerard/
  - title: Acceslibre - Médiathèque d'Ergué-Armel
    url: https://acceslibre.beta.gouv.fr/app/29-quimper/a/bibliotheque-mediatheque/erp/mediatheque-dergue-armel/
eventEndsAt: 2026-12-31
topic:
  key: evenements|quimper|noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits|2026
  keywords:
    - Noël Quimper 2026 famille
    - village de Noël Quimper 2026
    - animations gratuites Noël Quimper enfants
slug: noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits
status: published
publishedAt: 2026-11-01T18:35:45.768Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Quimper
---
<!-- article-image-credit -->
*Photo: [Moreau.henri](https://commons.wikimedia.org/wiki/File:Quimper_104_La_place_Terre-au-Duc.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Quimper, quatre rendez-vous sont annoncés pour Noël 2026: le village de Noël tout au long de décembre, un concert de cuivres le 4 décembre, puis un conte et un atelier créatif le mercredi 16 décembre. Le concert et les deux animations en médiathèque sont gratuits. Pour les activités jeunesse, les fiches municipales donnent toutefois des indications d'âge contradictoires.

## Le village de Noël, du 3 au 31 décembre

La Ville prévoit la huitième édition du **village de Noël du jeudi 3 au jeudi 31 décembre 2026**, **place Terre-au-Duc**. L'appel à candidature municipal concerne **15 chalets** destinés à l'exploitation commerciale. Il confirme les dates et le lieu envisagés, mais pas encore le programme définitif destiné aux visiteurs.

Les horaires d'ouverture, les commerçants, les animations pour enfants et les services sur place ne sont pas précisés dans cet avis. En particulier, ni la venue du Père Noël ni la présence d'un espace de change bébé ou de sanitaires ne sont confirmées. Ces points restent à vérifier lorsque la Ville publiera son programme complet.

## Vendredi 4 décembre: concert de Noël gratuit

L'ensemble de cuivres du Conservatoire de Quimper donne un **concert le vendredi 4 décembre à 18 h, place Terre-au-Duc**, à l'occasion des festivités et des illuminations. L'entrée est **libre, dans la limite des places disponibles**.

La durée et un éventuel âge minimum ne sont pas annoncés. Pour une famille avec un tout-petit, il s'agit donc d'un rendez-vous musical à durée non précisée, en extérieur sur la place.

## Mercredi 16 décembre: conte le matin, atelier l'après-midi

<!-- article-image-body:01 -->

![Bâtiment de la médiathèque Alain-Gérard à Quimper, photographié en 2022, où se tient le conte annoncé.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-01.webp)

<!-- /article-image-body:01 -->

**À 11 h 15, l'Heure du conte** se tient à la **médiathèque Alain-Gérard**, esplanade Julien-Gracq. La séance est **gratuite**. Son descriptif vise les **3 à 8 ans**, alors que les champs d'âge de la même fiche indiquent **4 à 10 ans**. Pour un enfant de 3 ans ou de 9-10 ans, faites confirmer l'admission au **02 98 98 86 60**. Aucune réservation obligatoire n'est mentionnée sur la fiche; la capacité d'accueil reste à vérifier.

**À 15 h, l'atelier créatif spécial Noël** a lieu à la **médiathèque d'Ergué-Armel, 18 rue Roger-Salengro**. Les enfants réalisent une décoration de lutin en papier cartonné. L'activité est **gratuite, mais sur inscription préalable**. Le texte annonce **à partir de 6 ans**, tandis que le champ d'âge indique **4 ans minimum**: pour un enfant de 4 ou 5 ans, confirmez les conditions et l'inscription au **02 98 98 40 81**.

Les deux animations ne se déroulent **pas dans la même médiathèque**. Si vous prévoyez les deux, il faut rejoindre Ergué-Armel après la séance du matin à Alain-Gérard.

## Poussettes, accès et sanitaires

Le village et le concert se tiennent place Terre-au-Duc, dans le centre-ville. Les deux médiathèques sont situées à des adresses différentes.

D'après la fiche collaborative Acceslibre, **Alain-Gérard** dispose d'une entrée de plain-pied, d'un ascenseur et de **toilettes adaptées**. Aucun espace de change bébé n'y est confirmé. À **Ergué-Armel**, Acceslibre indique une entrée de plain-pied, mais sa fiche est peu renseignée: elle ne permet pas de confirmer les sanitaires ou les équipements pour bébés. Ces données d'accessibilité peuvent évoluer; renseignez-vous auprès des établissements si elles conditionnent votre venue.

Pour une autre sortie de Noël dans le Finistère, le [parcours illuminé de Trévarez](https://www.fam-space.fr/articles/evenements/noel-a-trevarez-2026-en-famille-dates-horaires-et-reservation/) fait l'objet d'un guide distinct avec horaires, tarifs et réservation.

## Dormir à Quimper près de la gare

<!-- article-image-body:02 -->

![Façade et entrée de la gare ferroviaire de Quimper, photographiées en 2009.](/images/articles/2026/11/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits-body-02.webp)

<!-- /article-image-body:02 -->

Pour un séjour avec arrivée en train, l'[Hôtel de la Gare sur Expedia.fr](https://www.expedia.fr/Quimper-Hotel-Hotel-De-La-Gare.h13415908.Description-Hotel) présente une **chambre familiale pour quatre personnes** (17 m²): selon la configuration, un lit double et un canapé-lit double, ou deux lits simples et un canapé-lit double. Indiquez les dates du séjour et l'âge des enfants pour vérifier le prix, la disponibilité et la configuration effectivement proposée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | Noël 2026 à Paris La Défense en famille: marché, animations et patinoire | evenements | Puteaux, Hauts-de-Seine, Île-de-France
- /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | Noël 2026 à Rochefort-en-Terre avec des enfants: village et illuminations | evenements | Rochefort-en-Terre, Morbihan, Bretagne
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | Marchés de Noël de Tours 2026 en famille: horaires, animations et budget | evenements | Tours, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | Marché de Noël de Bordeaux 2026 en famille: horaires, animations et budget | evenements | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/marche-de-noel-de-lille-2026-en-famille-village-grande-roue-et-infos-pratiques/ | Marché de Noël de Lille 2026 en famille: village, Grande Roue et infos pratiques | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | Noël 2026 à Quimper en famille: village, concert et animations gratuites | evenements | Quimper, Finistère, Bretagne
- /articles/bons-plans/pass-domaines-et-musees-du-finistere-90-ou-pass-decouverte-lequel-choisir/ | Pass Domaines et Musées du Finistère: 90 € ou Pass Découverte, lequel choisir? | bons-plans | Quimper, Finistère, Bretagne
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/cuisine/kig-ha-farz-en-famille-recette-et-organisation-d-un-repas-breton/ | Kig ha farz en famille: recette et organisation d'un repas breton | cuisine | Finistère, Bretagne
- /articles/parentalite/cafes-parents-enfants-dans-le-finistere-deux-adresses-pour-jouer-et-faire-une-pause/ | Cafés parents-enfants dans le Finistère: deux adresses pour jouer et faire une pause | parentalite | Finistère, Bretagne
- /articles/maison/materiaux-de-reemploi-dans-le-finistere-ou-acheter-a-brest-et-quimper/ | Matériaux de réemploi dans le Finistère: où acheter à Brest et Quimper ? | maison | Finistère, Bretagne
- /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | Noël 2026 à Brest en famille: marché, projections et horaires | evenements | Brest, Finistère, Bretagne
- /articles/vie-pratique/ouessant-avec-des-enfants-sans-voiture-ferry-bagages-et-deplacements/ | Ouessant avec des enfants sans voiture: ferry, bagages et déplacements | vie-pratique | Ouessant, Finistère, Bretagne
- /articles/activites/espace-des-sciences-de-morlaix-en-famille-que-decouvrir-a-la-manufacture/ | Espace des sciences de Morlaix en famille: que découvrir à la Manufacture? | activites | Morlaix, Finistère, Bretagne
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-de-bordeaux-2026-en-famille-dates-animations-et-acces/ | 2026-10-21T07:36:18.372Z
- opportunity | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-10-28T21:29:26.054Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-22T03:33:27.882Z
- refresh | /articles/evenements/marches-de-noel-de-tours-2026-en-famille-chalets-ou-village-gourmand/ | 2026-11-23T00:35:31.900Z
- opportunity | /articles/evenements/noel-2026-a-brest-en-famille-marche-projections-et-jours-a-privilegier/ | 2026-10-30T06:28:26.726Z
- opportunity | /articles/evenements/noel-2026-a-paris-la-defense-en-famille-marche-animations-ou-patinoire/ | 2026-11-01T01:35:08.448Z
- opportunity | /articles/evenements/noel-2026-a-quimper-en-famille-village-concert-ou-ateliers-gratuits/ | 2026-11-01T18:35:45.871Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-15T12:33:21.761Z
- refresh | /articles/evenements/noel-2026-a-rochefort-en-terre-avec-des-enfants-village-et-illuminations/ | 2026-11-30T20:35:45.622Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
