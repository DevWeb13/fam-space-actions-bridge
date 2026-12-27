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
title: "Composteur en Charente: comment s'équiper gratuitement et composter à la maison"
subtitle: Composteur de jardin gratuit selon votre collectivité, et aide de 40 € pour un lombricomposteur si vous n'avez pas de jardin.
summary: En Charente, comment demander un composteur gratuit auprès de Calitom, GrandAngoulême ou Grand Cognac, et comment obtenir l'aide de 40 € pour un lombricomposteur en appartement ?
slug: composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison
status: published
publishedAt: 2026-12-15T23:04:12+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Charente
  region: Nouvelle-Aquitaine
topic:
  key: maison|charente|composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison|2026
  keywords:
    - composteur gratuit Charente
    - compostage Calitom
    - composteur GrandAngoulême
    - composteur Grand Cognac
    - lombricompostage appartement
image:
  src: /images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison.webp
  alt: Bac de compostage en bois ouvert, avec des déchets végétaux à l'intérieur
sources:
  - title: Calitom - Évolution de la collecte des déchets (novembre 2025)
    url: https://www.calitom.com/sites/default/files/media/2025-10/livret-chgt-j-col-nov25-bd.pdf
  - title: GrandAngoulême - Le compostage individuel
    url: https://ppmv.grandangouleme.fr/reduire/le-compostage-individuel/
  - title: Grand Cognac - Réduire ses déchets
    url: https://www.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/reduire-ses-dechets-cest-possible
  - title: J'agis pour Réduire - Soutiens financiers
    url: https://www.jagispourreduire.com/actus-outils/soutiens-financiers/
  - title: GrandAngoulême - Les déchets alimentaires
    url: https://ppmv.grandangouleme.fr/trier/les-dechets-alimentaires/
  - title: ADEME - 5 règles pour réussir son compost
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
  - title: ADEME - Composter ses déchets en appartement
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(12)/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/index.md
  targetSha: 6109b53888433f217af31c6943fa9056aad8f365
  targetUrl: /articles/maison/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/
  decision: Savoir, selon sa commune et son logement, comment obtenir un composteur gratuit ou faire financer un lombricomposteur en Charente, pour quel montant et avec quelles pièces
  affiliationPotential: "Absence d'affiliation naturelle: service public local, aucun partenaire pertinent à ajouter"
  gsc:
    retrievedAt: 2026-12-27T00:23:21.579Z
    dataThrough: 2026-12-25
    signal: needs_query_check
    basis: "Visibilité récente : 22 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-17
    peakEnd: 2026-12-19
    recentStart: 2026-12-23
    recentEnd: 2026-12-25
    peakImpressions: 22
    recentImpressions: 6
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - composteur gratuit Charente
      - compostage Calitom
      - composteur GrandAngoulême
      - composteur Grand Cognac
      - lombricompostage appartement
---

En Charente, vous pouvez demander un composteur individuel auprès du service qui gère les déchets de votre commune. Calitom, GrandAngoulême et Grand Cognac annoncent chacun une offre de composteur gratuit, avec des modalités de retrait différentes. Et si vous vivez en appartement sans jardin, une aide départementale de 40 € peut financer l'achat d'un lombricomposteur. Voici comment trouver le bon interlocuteur selon votre logement.

## À qui demander un composteur gratuit ?

**Dans les communes desservies par Calitom**, rapprochez-vous de votre mairie : le [livret de Calitom de novembre 2025](https://www.calitom.com/sites/default/files/media/2025-10/livret-chgt-j-col-nov25-bd.pdf) invite les habitants pas encore équipés à demander à leur mairie les modalités d'obtention gratuite d'un composteur. La mairie vous indiquera le modèle remis, si un bioseau est fourni et comment récupérer le matériel. Pour toute question, le numéro vert de Calitom est le 0 800 500 429.

**Dans les 38 communes de GrandAngoulême**, le [service déchets de l'agglomération](https://ppmv.grandangouleme.fr/reduire/le-compostage-individuel/) indique un premier composteur en plastique de 400 litres gratuit, dans la limite d'une unité par foyer tous les cinq ans. La grille disponible affiche aussi 50 € pour un premier modèle en bois de 600 litres et 40 € pour un composteur plastique supplémentaire, à régler par chèque à l'ordre du Trésor public. Les montants étant datés, vérifiez le tarif actuel au 0 800 77 99 20 avant de vous déplacer. Le retrait est indiqué au 103 route de Saint-Michel, à La Couronne, avec une pièce d'identité et un justificatif de domicile. Les horaires affichés sont du lundi au vendredi, de 9 h à 12 h et de 13 h 30 à 16 h 30.

**Dans le Grand Cognac**, [l'agglomération](https://www.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/reduire-ses-dechets-cest-possible) propose gratuitement un composteur en plastique recyclé de 340 litres et un bioseau de 7 litres. Inscrivez-vous auprès du service Prévention des déchets au 05 86 19 00 95 ou à [collecte.dechets@grand-cognac.fr](mailto:collecte.dechets@grand-cognac.fr). Le retrait se fait sur rendez-vous, au dépôt situé allée des 3 Jeannettes à Jarnac. Demandez au service les justificatifs à prévoir lors de votre inscription.

## Sans jardin : l'aide de 40 € pour un lombricomposteur

<!-- article-image-body:01 -->

![Petit lombricomposteur utilisé pour transformer des déchets organiques avec des vers](/images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison-body-01.webp)

*Photo: [FotoFree](https://commons.wikimedia.org/wiki/File:Worm_compost_bin.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Un lombricomposteur utilise des vers pour transformer une partie des déchets de cuisine. Si vous n'avez pas de jardin, le programme départemental [J'agis pour Réduire](https://www.jagispourreduire.com/actus-outils/soutiens-financiers/) accorde une subvention de 40 € maximum pour l'achat d'un lombricomposteur et des vers. C'est une seule aide pour tout le département : elle vaut pour les Charentais, y compris à GrandAngoulême et dans le Grand Cognac, dont les collectivités participent au même programme coordonné par Calitom. Inutile donc de déposer deux demandes.

Les conditions à retenir :

- un seul achat aidé par foyer, réservé aux personnes sans jardin ;
- les seaux à compost et le petit matériel de jardinage ou de bricolage sont exclus ;
- le fournisseur est libre, vous achetez où vous voulez ;
- la demande se fait en ligne sur le [portail dédié](https://calitom.mgcloud.fr/), dans les 3 mois qui suivent l'achat ;
- il faut fournir la facture d'achat à votre nom, un RIB à votre nom et un justificatif de domicile de moins de 3 mois.

Conservez donc votre facture dès l'achat : passé le délai de 3 mois, la demande n'est plus recevable.

Si vous préférez ne pas garder de vers chez vous, demandez à votre mairie où se trouve le point de compostage partagé ou de collecte des déchets alimentaires le plus proche. À GrandAngoulême, l'agglomération a installé plus de 630 bornes à déchets alimentaires dans ses 38 communes et présente ses [sites de compostage et ses bornes de collecte](https://ppmv.grandangouleme.fr/trier/les-dechets-alimentaires/). Les déchets acceptés peuvent varier selon le dispositif. Consultez les consignes affichées avant d'y déposer vos restes.

## Bien démarrer dans le jardin

<!-- article-image-body:02 -->

![Matières végétales en décomposition à l'intérieur d'un bac de compostage](/images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison-body-02.webp)

<!-- /article-image-body:02 -->

Installez le composteur sur la terre, dans un endroit qui reçoit du soleil et de l'ombre. Ajoutez des épluchures et du marc de café, puis mélangez-les avec des matières sèches comme des feuilles mortes ou du carton non souillé, déchiré en petits morceaux. Gardez une réserve de feuilles sèches à proximité pour pouvoir en ajouter au fil des apports.

Selon les [conseils de l'ADEME](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost), le compost doit rester humide sans être détrempé. Si une mauvaise odeur apparaît et que le mélange est très mouillé, ajoutez de la matière sèche et brassez pour faire circuler l'air. S'il est trop sec, humidifiez-le légèrement.

En lombricomposteur, préparez une litière humide, installez les vers adaptés et attendez deux à trois semaines avant de commencer les apports de déchets coupés. L'[ADEME recommande](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement) d'éviter notamment la viande, les produits laitiers, les agrumes, l'ail, les poireaux, les oignons et les restes très salés ou épicés. Placez le bac à l'abri du soleil direct et des températures extrêmes.

Vous habitez de l'autre côté de la limite départementale ? Les dispositifs changent : voyez comment [composter en Charente-Maritime, avec ou sans jardin](/articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(12)/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/index.md

---
title: "Composteur en Charente: comment s'équiper gratuitement et composter à la maison"
subtitle: Calitom, GrandAngoulême et Grand Cognac proposent des solutions selon votre commune et votre logement.
summary: En Charente, comment demander un composteur gratuit, où le retirer et quelles solutions choisir sans jardin pour recycler ses déchets de cuisine ?
slug: composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison
status: published
publishedAt: 2026-12-15T23:04:12+01:00
updatedAt: null
category: maison
readingTime: 3
location:
  city: ""
  department: Charente
  region: Nouvelle-Aquitaine
topic:
  key: maison|charente|composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison|2026
  keywords:
    - composteur gratuit Charente
    - compostage Calitom
    - composteur GrandAngoulême
    - composteur Grand Cognac
    - lombricompostage appartement
image:
  src: "/images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison.webp"
  alt: "Bac de compostage en bois ouvert, avec des déchets végétaux à l'intérieur"
sources:
  - title: Calitom - Demande de composteurs
    url: https://www.calitom.fr/mes-demarches/demande-composteurs
  - title: GrandAngoulême - Le compostage individuel
    url: https://ppmv.grandangouleme.fr/reduire/le-compostage-individuel/
  - title: Grand Cognac - Réduire ses déchets
    url: https://www.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/reduire-ses-dechets-cest-possible
  - title: Grand Cognac - Trier ses déchets
    url: https://prod-v2.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/trier-ses-dechets
  - title: Calitom - Demande de subvention
    url: https://www.calitom.fr/mes-demarches/demande-subvention
  - title: GrandAngoulême - Les déchets alimentaires
    url: https://ppmv.grandangouleme.fr/trier/les-dechets-alimentaires/
  - title: ADEME - 5 règles pour réussir son compost
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost
  - title: ADEME - Composter ses déchets en appartement
    url: https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement
---

En Charente, vous pouvez demander un composteur individuel auprès du service qui gère les déchets de votre commune. Calitom, GrandAngoulême et Grand Cognac annoncent chacun une offre de composteur gratuit, avec des modalités de retrait différentes. Voici comment trouver le bon interlocuteur, y compris si vous vivez en appartement.

## À qui demander un composteur gratuit ?

**Dans les communes desservies par Calitom**, la demande se fait auprès de votre mairie. D'après la [fiche de Calitom](https://www.calitom.fr/mes-demarches/demande-composteurs), le premier composteur en plastique de 400 litres est gratuit. Vous pouvez aussi demander un bioseau lors de l'inscription. La mairie vous indique ensuite quand et dans quelles conditions récupérer le matériel. La grille affichée date de janvier 2024 et mentionne 40 € à partir du deuxième composteur. Faites confirmer le tarif avant de commander un équipement supplémentaire.

**Dans les 38 communes de GrandAngoulême**, le [service déchets de l'agglomération](https://ppmv.grandangouleme.fr/reduire/le-compostage-individuel/) indique un premier composteur en plastique de 400 litres gratuit, dans la limite d'une unité par foyer tous les cinq ans. La grille disponible affiche aussi 50 € pour un premier modèle en bois de 600 litres et 40 € pour un composteur plastique supplémentaire, à régler par chèque à l'ordre du Trésor public. Les montants étant datés, vérifiez le tarif actuel au 0 800 77 99 20 avant de vous déplacer. Le retrait est indiqué au 103 route de Saint-Michel, à La Couronne, avec une pièce d'identité et un justificatif de domicile. Les horaires affichés sont du lundi au vendredi, de 9 h à 12 h et de 13 h 30 à 16 h 30.

**Dans le Grand Cognac**, [l'agglomération](https://www.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/reduire-ses-dechets-cest-possible) propose gratuitement un composteur en plastique recyclé de 340 litres et un bioseau de 7 litres. Réservez auprès du service Prévention des déchets au 05 86 19 00 95 ou à [collecte.dechets@grand-cognac.fr](mailto:collecte.dechets@grand-cognac.fr). Le retrait se fait sur rendez-vous. Des [campagnes de distribution](https://prod-v2.grand-cognac.fr/vivre-et-participer/gestion-des-dechets/trier-ses-dechets) sont également organisées sur réservation. Demandez au service le lieu de retrait et les justificatifs à prévoir.

## Sans jardin, quelles solutions choisir ?

<!-- article-image-body:01 -->

![Petit lombricomposteur utilisé pour transformer des déchets organiques avec des vers](/images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison-body-01.webp)

*Photo: [FotoFree](https://commons.wikimedia.org/wiki/File:Worm_compost_bin.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Un lombricomposteur utilise des vers pour transformer une partie des déchets de cuisine. À GrandAngoulême, la [page consacrée au compostage individuel](https://ppmv.grandangouleme.fr/reduire/le-compostage-individuel/) mentionne une demande de soutien financier à l'acquisition d'un lombricomposteur, fourniture des vers comprise. Le montant et les conditions sont à confirmer auprès du service. Calitom mentionne également une [aide à l'achat d'un lombricomposteur et de vers](https://www.calitom.fr/mes-demarches/demande-subvention) pour les habitants concernés.

Si vous préférez ne pas garder de vers chez vous, demandez à votre mairie où se trouve le point de compostage partagé ou de collecte des déchets alimentaires le plus proche. À GrandAngoulême, l'agglomération présente ses [sites de compostage et ses bornes de collecte](https://ppmv.grandangouleme.fr/trier/les-dechets-alimentaires/). Les déchets acceptés peuvent varier selon le dispositif. Consultez les consignes affichées avant d'y déposer vos restes.

## Bien démarrer dans le jardin

<!-- article-image-body:02 -->

![Matières végétales en décomposition à l'intérieur d'un bac de compostage](/images/articles/2026/12/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison-body-02.webp)

<!-- /article-image-body:02 -->

Installez le composteur sur la terre, dans un endroit qui reçoit du soleil et de l'ombre. Ajoutez des épluchures et du marc de café, puis mélangez-les avec des matières sèches comme des feuilles mortes ou du carton non souillé, déchiré en petits morceaux. Gardez une réserve de feuilles sèches à proximité pour pouvoir en ajouter au fil des apports.

Selon les [conseils de l'ADEME](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/regles-pour-reussir-compost), le compost doit rester humide sans être détrempé. Si une mauvaise odeur apparaît et que le mélange est très mouillé, ajoutez de la matière sèche et brassez pour faire circuler l'air. S'il est trop sec, humidifiez-le légèrement.

En lombricomposteur, préparez une litière humide, installez les vers adaptés et attendez deux à trois semaines avant de commencer les apports de déchets coupés. L'[ADEME recommande](https://agirpourlatransition.ademe.fr/particuliers/reduire-dechets/composter-pailler/composter-dechets-appartement) d'éviter notamment la viande, les produits laitiers, les agrumes, l'ail, les poireaux, les oignons et les restes très salés ou épicés. Placez le bac à l'abri du soleil direct et des températures extrêmes.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/compostage-dans-la-meuse-quelles-solutions-en-maison-ou-en-appartement/ | Compostage dans la Meuse: quelles solutions en maison ou en appartement? | maison | Meuse, Grand Est
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composteur-gratuit-a-metz-le-bon-modele-selon-votre-logement/ | Composteur gratuit à Metz: le bon modèle selon votre logement | maison | Metz, Moselle, Grand Est
- /articles/maison/composter-a-la-reunion-avec-ou-sans-jardin/ | Composter à La Réunion, avec ou sans jardin | maison | La Réunion
- /articles/maison/composter-en-famille-en-seine-saint-denis-les-solutions-gratuites-d-est-ensemble/ | Composter en famille en Seine-Saint-Denis: les solutions gratuites d'Est Ensemble | maison | Seine-Saint-Denis, Île-de-France
- /articles/maison/composter-en-martinique-demarrer-au-jardin-ou-en-residence/ | Composter en Martinique: démarrer au jardin ou en résidence | maison | Martinique
- /articles/maison/composter-a-bethune-bruay-quel-composteur-choisir-pour-sa-famille/ | Composter à Béthune-Bruay: quel composteur choisir pour sa famille? | maison | Pas-de-Calais, Hauts-de-France
- /articles/maison/composteur-en-charente-comment-s-equiper-gratuitement-et-composter-a-la-maison/ | Composteur en Charente: comment s'équiper gratuitement et composter à la maison | maison | Charente, Nouvelle-Aquitaine
- /articles/vie-pratique/france-services-en-charente-ou-obtenir-de-l-aide-pour-ses-demarches-administratives/ | France services en Charente: où obtenir de l'aide pour ses démarches administratives ? | vie-pratique | Charente, Nouvelle-Aquitaine
- /articles/parentalite/decouvrir-la-bd-avec-ses-enfants-a-angouleme/ | Découvrir la BD avec ses enfants à Angoulême | parentalite | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | Visiter le château de La Rochefoucauld en famille: parcours, tarifs et conseils | activites | La Rochefoucauld-en-Angoumois, Charente, Nouvelle-Aquitaine
- /articles/evenements/gastronomades-2026-a-angouleme-en-famille-faut-il-prevoir-le-week-end/ | Gastronomades 2026 à Angoulême en famille: programme, tarifs et conseils | evenements | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/voyages/ou-dormir-a-angouleme-avec-des-enfants-pour-visiter-la-ville-a-pied/ | Où dormir à Angoulême avec des enfants pour visiter la ville à pied | voyages | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/sorties/musee-de-la-bd-a-angouleme-en-famille-tarifs-horaires-et-conseils-de-visite/ | Musée de la BD à Angoulême en famille: tarifs, horaires et conseils de visite | sorties | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/sorties/ete-actif-en-charente-2026-des-sorties-familiales-a-petit-prix-jusqu-au-29-aout/ | Été actif en Charente 2026: des sorties familiales à petit prix jusqu'au 29 août | sorties | Angoulême, Charente, Nouvelle-Aquitaine
- /articles/maison/poele-a-granules-ou-chaudiere-bois-dans-l-allier-les-aides-a-verifier-en-2027-avant-de-signer-un-devis/ | Poêle à granulés ou chaudière bois dans l'Allier: les aides à vérifier en 2027 avant de signer un devis | maison | Allier, Auvergne-Rhône-Alpes
- /articles/maison/debroussailler-sa-maison-en-corse-du-sud-les-50-metres-le-voisin-et-le-bon-moment/ | Débroussailler sa maison en Corse-du-Sud: les 50 mètres, le voisin et le bon moment | maison | Corse-du-Sud, Corse
- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/maison/maison-en-pise-dans-l-ain-la-renover-sans-etouffer-ses-murs-en-terre/ | Maison en pisé dans l'Ain: la rénover sans étouffer ses murs en terre | maison | Ain, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-territoire-de-belfort-par-ou-commencer-sans-se-tromper-d-aide/ | Rénover sa maison dans le Territoire de Belfort: par où commencer sans se tromper d'aide | maison | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/maison/electromenager-en-panne-a-epinal-faire-reparer-par-ami-en-atelier-ou-a-domicile/ | Électroménager en panne à Épinal: faire réparer par AMI, en atelier ou à domicile | maison | Épinal, Vosges, Grand Est

### Historique Radar lié

- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z
- refresh | /articles/evenements/gastronomades-2026-a-angouleme-en-famille-faut-il-prevoir-le-week-end/ | 2026-11-19T18:35:02.867Z
- refresh | /articles/activites/visiter-le-chateau-de-la-rochefoucauld-en-famille-parcours-tarifs-et-conseils/ | 2026-11-08T22:29:18.327Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
