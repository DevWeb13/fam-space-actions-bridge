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
title: "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes"
subtitle: Six collectes gratuites ou trente à 120 € par an, et les solutions pour les branches et les grosses tailles.
summary: "Collecte des déchets verts à Toulouse Métropole en 2027: inscription avant le 16 novembre 2026, tarifs, broyage gratuit, déchèteries et location de benne."
slug: dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage
status: published
publishedAt: 2026-10-15T19:13:56+02:00
updatedAt: 2026-11-08T04:30:49.442Z
category: maison
readingTime: 6
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: maison|toulouse|dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage|2026
  keywords:
    - déchets verts Toulouse Métropole 2027
    - collecte déchets végétaux Toulouse
    - broyage gratuit Toulouse Métropole
image:
  src: /images/articles/2026/10/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage.webp
  alt: Vue de la zone de dépôt d'un composteur collectif, photographie illustrative sans lien avec Toulouse Métropole
sources:
  - title: Toulouse Métropole - S'abonner à la collecte des déchets végétaux
    url: https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-sabonner-au-service
  - title: Toulouse Métropole - FAQ déchets végétaux
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux/faq-dechets-vegetaux
  - title: Toulouse Métropole - Les déchets végétaux
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux
  - title: Toulouse Métropole - Demander un broyage de déchets végétaux
    url: https://metropole.toulouse.fr/demarches/faire-une-demande-de-broyage-de-dechets-vegetaux
  - title: Toulouse Métropole - Demander un composteur individuel
    url: https://metropole.toulouse.fr/demarches/demander-un-composteur-individuel
  - title: Toulouse Métropole - Les déchèteries
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-decheteries
  - title: Toulouse Métropole - Réserver une benne pour déchets végétaux
    url: https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-reserver-une-benne
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(10)/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/index.md
  targetSha: d9a86b04dd9b116f6c1e16998181b5b4bb53ed77
  targetUrl: /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/
  decision: Savoir, fin décembre 2026, si l'on peut encore s'inscrire à la collecte 2027 des déchets végétaux à Toulouse Métropole, ce qui se passe si l'on a raté la date limite ou si l'on était déjà abonné, et quelle solution gratuite utiliser à la place, sapin de Noël compris.
  affiliationPotential: "Aucune affiliation naturelle: service public de Toulouse Métropole, ne rien ajouter."
  gsc:
    retrievedAt: 2026-12-25T01:23:21.435Z
    dataThrough: 2026-12-23
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-12-10
    peakEnd: 2026-12-16
    recentStart: 2026-12-17
    recentEnd: 2026-12-23
    peakImpressions: 768
    recentImpressions: 582
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - déchets verts Toulouse Métropole 2027
      - collecte déchets végétaux Toulouse
      - broyage gratuit Toulouse Métropole
---

## Mission retenue
Refresh de l'article sur les déchets verts à Toulouse Métropole en 2027, recentré sur l'après-date-limite: inscriptions closes, absence de collecte pendant les fêtes, alternatives gratuites et collecte des sapins.

## Pourquoi cette mission
Candidat du snapshot du jour (768 impressions au pic, 582 sur les trois derniers jours consolidés, cause de la baisse non établie). Les baisses rapides examinées d'abord ne donnent pas de lacune vérifiée: Samoëns et Moriani viennent d'être rafraîchis aujourd'hui, Fécamp, les LAEP de l'Yonne, les musées gratuits d'Avignon et Deauville sont à jour, et le programme détaillé de la Fête de la Truffe de Sarlat n'est toujours pas publié. En revanche, cet article, mis à jour le 8 novembre, parle encore au présent de l'inscription « avant le 16 novembre 2026 », alors que la page officielle de Toulouse Métropole annonce désormais « Les inscriptions pour la collecte 2027 sont closes » et « Pas de collecte du 21/12/2026 au 01/01/2027 inclus ». Le lien d'abonnement cité dans l'article renvoie en outre vers une page introuvable. C'est une amélioration précise et immédiate pour les lecteurs qui arrivent maintenant.

## Décision du lecteur
Déterminer sa situation exacte (déjà abonné gratuit, déjà abonné payant renouvelé ou non, nouvel arrivant ou inscription ratée), savoir s'il aura une collecte en 2027, et choisir la solution de remplacement adaptée à ses végétaux pendant les fêtes et en janvier.

## Faits à traiter
- Dire dès l'introduction que les inscriptions pour la collecte 2027 sont closes et qu'aucune inscription hors période n'est possible, y compris pour un nouvel arrivant, selon la FAQ officielle: passée la période du 1er juillet au 16 novembre 2026, les nouvelles demandes ne sont pas prises en compte.
- Passer au passé toute la section d'inscription, sans supprimer les règles encore utiles: renouvellement automatique du forfait gratuit, passage automatique au gratuit si le forfait payant n'a pas été renouvelé, calendrier envoyé par courriel avant les premières collectes 2027 pour les deux forfaits, bac de 240 litres livré en 2025 ou 2026 à conserver en 2027.
- Ajouter l'absence de collecte du 21 décembre 2026 au 1er janvier 2027 inclus, annoncée sur la page officielle des déchets végétaux, et la règle de rattrapage des jours fériés (1er janvier, 1er mai, 25 décembre: collecte le samedi précédent ou suivant, dates communiquées par courriel avant fin décembre), à recouper avec l'absence de collecte de fin d'année pour ne pas les contredire.
- Ajouter la collecte des sapins de Noël dans des espaces dédiés sur la voie publique, avec la liste des points de collecte annoncée du 25 décembre au 26 janvier sur metropole.toulouse.fr, après revérification de cette liste sur la page officielle.
- Mettre en avant, pour les inscriptions ratées, les alternatives gratuites déjà décrites: prêt de broyeur, broyage à domicile limité à deux interventions par foyer et par an, opérations collectives, bennes statiques, composteur gratuit et déchèteries avec Pass déchèterie.
- Retirer ou remplacer le lien d'abonnement qui renvoie vers une page introuvable; pointer vers la page officielle des déchets végétaux et sa FAQ. Corriger aussi la description qui annonce encore l'inscription avant le 16 novembre.
- Conserver sans les affaiblir: les deux forfaits (6 collectes gratuites saisonnières, 30 collectes pour 120 €), les règles de présentation du bac et motifs de refus, les conditions du broyage, du composteur, des bennes statiques et de la location de benne, ainsi que la prudence existante sur les dates d'interruption d'août contradictoires.
- Ne rien supprimer d'encore vrai pour raccourcir; la longueur n'est pas un objectif.

## Sources de départ
- Toulouse Métropole, les déchets végétaux (inscriptions closes, absence de collecte de fin d'année): https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux
- Toulouse Métropole, FAQ déchets végétaux (inscription hors période impossible, alternatives, sapins, rattrapage des fériés): https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux/faq-dechets-vegetaux

## Affiliation
Aucune affiliation naturelle: il s'agit d'un service public métropolitain. Ne pas ajouter de lien partenaire.

## Continuations internes
- Aucune continuation nécessaire; les alternatives gratuites sont déjà traitées dans l'article et doivent simplement remonter dans le parcours du lecteur qui a raté l'inscription.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(10)/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/index.md

---
title: "Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes"
subtitle: Six collectes gratuites ou trente à 120 € par an, et les solutions pour les branches et les grosses tailles.
summary: "Collecte des déchets verts à Toulouse Métropole en 2027: inscription avant le 16 novembre 2026, tarifs, broyage gratuit, déchèteries et location de benne."
slug: dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage
status: published
publishedAt: 2026-10-15T19:13:56+02:00
updatedAt: 2026-11-08T04:30:49.442Z
category: maison
readingTime: 6
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: maison|toulouse|dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage|2026
  keywords:
    - déchets verts Toulouse Métropole 2027
    - collecte déchets végétaux Toulouse
    - broyage gratuit Toulouse Métropole
image:
  src: /images/articles/2026/10/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage.webp
  alt: Vue de la zone de dépôt d'un composteur collectif, photographie illustrative sans lien avec Toulouse Métropole
sources:
  - title: Toulouse Métropole - S'abonner à la collecte des déchets végétaux
    url: https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-sabonner-au-service
  - title: Toulouse Métropole - FAQ déchets végétaux
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux/faq-dechets-vegetaux
  - title: Toulouse Métropole - Les déchets végétaux
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux
  - title: Toulouse Métropole - Demander un broyage de déchets végétaux
    url: https://metropole.toulouse.fr/demarches/faire-une-demande-de-broyage-de-dechets-vegetaux
  - title: Toulouse Métropole - Demander un composteur individuel
    url: https://metropole.toulouse.fr/demarches/demander-un-composteur-individuel
  - title: Toulouse Métropole - Les déchèteries
    url: https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-decheteries
  - title: Toulouse Métropole - Réserver une benne pour déchets végétaux
    url: https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-reserver-une-benne
---

Dans les 37 communes de Toulouse Métropole, les particuliers peuvent choisir entre six collectes gratuites et trente collectes payantes pour leurs déchets de jardin en 2027. Pour les branches et les gros volumes, d'autres services existent: broyage gratuit, compostage, dépôt en benne statique ou déchèterie, et location d'une grande benne. Le choix dépend de la quantité à traiter et de la nécessité de l'évacuer.

## Collecte 2027: six passages gratuits ou trente pour 120 €

Le [service de collecte de Toulouse Métropole](https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-sabonner-au-service) concerne les particuliers des **37 communes de la Métropole**, et non l'ensemble de la Haute-Garonne. Les deux forfaits utilisent un **bac de 240 litres**, fourni lors du premier abonnement.

**Le forfait saisonnier gratuit** prévoit **six collectes par an**, une par mois en mars, avril, mai, juin, octobre et novembre. Un seul abonnement gratuit est autorisé par foyer. Il convient aux jardins produisant peu de déchets ou lorsque le reste peut être broyé, composté ou déposé ailleurs.

**Le forfait annuel à 120 € TTC** comprend **30 collectes**: deux par mois en janvier, février, juillet, août, septembre et décembre, et trois par mois en mars, avril, mai, juin, octobre et novembre. Il convient à un entretien régulier du jardin.

**Attention au calendrier du forfait payant:** aucune collecte n'est prévue du 20 au 31 décembre 2027. Pour août, la page officielle mentionne à un endroit une interruption du **9 au 20 août**, et à un autre du **10 au 21 août**. La Métropole n'ayant pas harmonisé ces indications, vérifiez le calendrier envoyé par courriel pour votre adresse avant de sortir le bac.

## Avant le 16 novembre 2026: qui doit s'inscrire ?

La période d'inscription, de renouvellement payant et de désinscription pour 2027 va **du 1er juillet au 16 novembre 2026**:

- **Déjà au forfait gratuit, sans changement:** reconduction automatique.
- **Au forfait payant et souhaitant garder 30 passages:** renouvellement nécessaire avant la date limite.
- **Au forfait payant, mais souhaitant revenir au gratuit:** sans renouvellement payant, passage automatique au gratuit.
- **Nouvel abonné:** première inscription obligatoire pendant cette période.
- **Souhaitant arrêter toute collecte:** demande explicite de désinscription, et non simple absence de paiement.

Effectuez la démarche sur le [site officiel d'abonnement](https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-sabonner-au-service). Indiquez votre **adresse complète** pour permettre la livraison du bac; les foyers déjà équipés conservent leur bac. Le calendrier de collecte est envoyé par courriel avant les premiers passages.

En cas de déménagement au sein de la Métropole, signalez la nouvelle adresse et **gardez le bac**. Si vous quittez le territoire, demandez la désinscription. La [FAQ officielle](https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux/faq-dechets-vegetaux) détaille ces situations.

## Que mettre dans le bac sans risquer un refus ?

Le bac accueille les **déchets végétaux du jardin**: tontes, feuilles et petites tailles. Le couvercle doit pouvoir fermer entièrement. Branches dépassant du bac, sacs plastiques, terre, fruits et déchets alimentaires peuvent entraîner un refus; les végétaux déposés à côté ne sont pas ramassés.

Sortez le bac **la veille après 19 h**, pour une collecte entre **5 h et 16 h**, puis rentrez-le après le passage. Le format reste limité à **240 litres**. Deux abonnements payants, chacun avec son bac, sont possibles pour un foyer, mais le gratuit ne peut pas être cumulé avec un payant.

## Branches et gros volumes: trois façons de broyer gratuitement

<!-- article-image-body:01 -->

![Broyeur de branches et de végétaux Bugnot exposé au Sommet de l'Élevage 2019, photographie illustrative](/images/articles/2026/10/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage-body-01.webp)

*Photo: [Sebleouf](https://commons.wikimedia.org/wiki/File:Sommet_de_l%27%C3%89levage_2019_-_Broyeur_de_branches_et_v%C3%A9g%C3%A9taux_Bugnot_BV_N.45.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le broyage réduit l'encombrement des branches et permet d'utiliser le broyat comme paillage. Toulouse Métropole propose [trois solutions gratuites](https://metropole.toulouse.fr/demarches/faire-une-demande-de-broyage-de-dechets-vegetaux).

**Emprunter un broyeur.** Le prêt se réserve auprès de cinq agences Kiloutou partenaires, pour un jour en semaine ou un week-end. Au retrait, prévoyez **pièce d'identité, permis de conduire, justificatif de domicile et carte bancaire pour la garantie**. Vérifiez le modèle: le petit broyeur électrique peut tenir dans une voiture avec les sièges rabattus; les modèles thermiques sont plus lourds ou nécessitent un attelage. Le transport et le retour sont à votre charge; retard ou dégradation peuvent entraîner des frais.

**Faire venir un professionnel.** La prestation gratuite est limitée à **deux interventions par foyer et par an**, avec **au moins 2 m³** de végétaux déjà coupés et regroupés. L'accès doit permettre le passage d'un véhicule de 3,5 tonnes et de son broyeur, avec **2,70 m de largeur, 2,70 m de hauteur et 5 m de longueur** libres. Les branches ne doivent pas dépasser **2 m de long et 17 cm de diamètre**. Vous devez être présent et **conserver le broyat sur place**: ce service ne l'évacue pas. Comptez environ 1 h 30 de broyage et 30 minutes de conseils.

**Participer à une opération collective.** Des journées de broyage sont organisées ponctuellement dans les communes participantes. Consultez les dates et conditions officielles; cette option peut être utile si le terrain est difficile d'accès.

## Composteur gratuit: pour valoriser les petits végétaux

<!-- article-image-body:02 -->

![Tas de copeaux de bois destiné au jardin, illustrant le broyat réutilisable en paillage](/images/articles/2026/10/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage-body-02.webp)

*Photo: [Geo Lightspeed7](https://commons.wikimedia.org/wiki/File:Wood_chip_pile.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Feuilles mortes, petits résidus secs et broyat peuvent alimenter un compost ou protéger les plantations en paillage. Les gros branchages doivent généralement être broyés avant réutilisation.

Toulouse Métropole [propose un composteur individuel gratuit](https://metropole.toulouse.fr/demarches/demander-un-composteur-individuel) aux habitants de ses 37 communes disposant d'un jardin. Il faut réserver un retrait et suivre une **session d'information de 30 minutes**. Un foyer ayant déjà reçu un composteur de la Métropole depuis moins de sept ans ne peut normalement pas en obtenir un nouveau.

Le compostage associe déchets alimentaires et végétaux adaptés; il ne permet pas à lui seul d'absorber une grosse taille de haie ni de grandes quantités de tonte fraîche.

## Après une grosse taille: déposer les végétaux ou louer une benne ?

Pour **évacuer** les végétaux plutôt que conserver du broyat, trois possibilités méritent d'être distinguées.

**Les bennes statiques gratuites.** Toulouse Métropole installe ponctuellement des camions-bennes dans certaines communes. Le dépôt est gratuit avec justificatif de domicile; les végétaux sont acceptés en vrac ou en fagots, avec des branches de **2 m maximum et de moins de 20 cm de diamètre**. Consultez les lieux et calendriers sur la [page officielle des déchets végétaux](https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-dechets-vegetaux).

**Les déchèteries grand public.** Elles conviennent lorsque vous pouvez transporter les déchets vous-même. Le **Pass déchèterie est obligatoire**: vérifiez les horaires, les volumes et les déchets admis sur la [page des déchèteries](https://metropole.toulouse.fr/mon-environnement/dechets-et-proprete/les-decheteries) avant de partir.

**La location d'une grande benne.** Pour un arbre abattu ou un chantier de jardin produisant un volume exceptionnel, la Métropole propose des bennes de **8 ou 15 m³**, au tarif annoncé de **500 € par benne pour sept jours**. Le camion doit disposer d'un passage d'au moins **4 m de large** et d'un dégagement vertical d'au moins **4 m**, sans porche, câble ou branche gênante. Si l'accès est insuffisant, contactez le service avant toute demande. Selon la fiche officielle, les modalités peuvent être modifiées après la réservation, mais **l'annulation n'est pas possible**. Vérifiez les conditions et le tarif au moment de [réserver la benne auprès de Toulouse Métropole](https://metropole.toulouse.fr/demarches/collecte-de-dechets-vegetaux-reserver-une-benne).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/cite-de-l-espace-a-toulouse-en-famille-en-2026-une-journee-suffit-elle-et-ou-dormir/ | Cité de l'espace à Toulouse en famille en 2026: une journée suffit-elle et où dormir | voyages | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/pass-explorateurs-toulouse-en-famille-quand-est-il-vraiment-rentable/ | Pass Explorateurs Toulouse en famille: quand est-il vraiment rentable? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/cite-de-l-espace-a-toulouse-en-famille-pokemon-lunexplorer-et-le-bon-rythme-de-visite/ | Cité de l'espace à Toulouse en famille: Pokémon, LuneXplorer et le bon rythme de visite | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/un-ete-au-bord-du-lac-toulouse-2026-famille/ | Un été au bord du lac à Toulouse: activités gratuites en famille à la Reynerie | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/voyages/luchon-superbagneres-en-famille-ski-luge-et-thermes/ | Luchon-Superbagnères en famille: ski, luge et thermes | voyages | Bagnères-de-Luchon, Haute-Garonne, Occitanie
- /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | Festival BD Colomiers 2026 en famille: programme, tarifs et accès | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/evenements/festival-cite-en-jeux-2026-a-colomiers-quel-jour-choisir-avec-des-enfants/ | Festival Cité en Jeux 2026 à Colomiers: quel jour choisir avec des enfants | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/voyages/saint-bertrand-de-comminges-avec-des-enfants-village-seul-ou-grande-boucle-a-pied/ | Saint-Bertrand-de-Comminges avec des enfants: village seul ou grande boucle à pied? | voyages | Saint-Bertrand-de-Comminges, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-a-blagnac-en-famille-tarifs-avions-et-conseils-de-visite/ | Aeroscopia à Blagnac en famille: tarifs, avions et conseils de visite | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/maison/maison-en-pise-dans-l-ain-la-renover-sans-etouffer-ses-murs-en-terre/ | Maison en pisé dans l'Ain: la rénover sans étouffer ses murs en terre | maison | Ain, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-territoire-de-belfort-par-ou-commencer-sans-se-tromper-d-aide/ | Rénover sa maison dans le Territoire de Belfort: par où commencer sans se tromper d'aide | maison | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/maison/electromenager-en-panne-a-epinal-faire-reparer-par-ami-en-atelier-ou-a-domicile/ | Électroménager en panne à Épinal: faire réparer par AMI, en atelier ou à domicile | maison | Épinal, Vosges, Grand Est

### Historique Radar lié

- refresh | /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | 2026-12-23T16:22:31.072Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-26T20:35:41.449Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-11T05:36:32.395Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- opportunity | /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | 2026-10-29T23:28:55.064Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
