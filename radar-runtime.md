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
title: "Pass châteaux du Loir-et-Cher: quelles économies en famille ?"
subtitle: Comparer les billets groupés autour de Blois selon l'âge des enfants et la saison
summary: Comparez les pass de Blois, Chambord et Cheverny, les gratuités enfants et les offres de Noël pour réduire le budget de vos visites.
slug: pass-chateaux-du-loir-et-cher-quelles-economies-en-famille
status: published
publishedAt: 2026-11-25T19:59:08+01:00
updatedAt: null
category: bons-plans
readingTime: 5
location:
  city: ""
  department: Loir-et-Cher
  region: Centre-Val de Loire
topic:
  key: bons-plans|loir-et-cher|pass-chateaux-du-loir-et-cher-quelles-economies-en-famille|2026
  keywords:
    - pass châteaux Loir-et-Cher
    - châteaux de la Loire tarifs famille
    - pass Blois Chambord Cheverny
    - pass Noël châteaux
image:
  src: /images/articles/2026/11/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille.webp
  alt: Vue extérieure du château de Chambord dans le Loir-et-Cher en octobre 2022
sources:
  - title: "Office de tourisme Blois Chambord: pass T01"
    url: https://www.bloischambord.com/organiser-son-sejour/pass-chateaux/tous-les-pass-chateaux-de-la-loire/pass-a-blois-chambord-cheverny/
  - title: "Boutique officielle: pass 2026"
    url: https://boutique.bloischambord.com/fr/categorie/pass-chateaux-2026
  - title: "Chambord: tarifs et gratuités"
    url: https://www.chambord.org/informations-pratiques/tarifs
  - title: "Château royal de Blois: préparer sa visite"
    url: https://www.chateaudeblois.fr/EvenementChateauVisite/PERIODE_CALENDRIER/1768345200/2027-preparer-sa-visite.htm
  - title: "Cheverny: tarifs et horaires"
    url: https://www.chateau-cheverny.fr/informations-pratiques/tarifs/
  - title: "Val de Loire: pass de Noël"
    url: https://www.val-de-loire-41.com/agenda/noel-aux-chateaux-et-au-zoo/pass-billets-noel/
  - title: "Domaine de Chaumont-sur-Loire: informations pratiques"
    url: https://www.domaine-chaumont.fr/article-16/informations-pratiques-1114
affiliate:
  enabled: true
  type: travel
  destination: Loir-et-Cher
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(11)/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/index.md
  targetSha: bbe4f3c454faf741d6c8c24c7ae9581aabb8e757
  targetUrl: /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/
  decision: Choisir les billets les moins chers pour deux adultes et des enfants selon les châteaux visités et la date du séjour, sans acheter un pass 2026 pour des visites en 2027 ni perdre une gratuité enfant.
  affiliationPotential: Conserver le Pass Châteaux de la Loire sur Tiqets comme formule différente (Chambord, Chenonceau et un château au choix), et l'appartement Côté Château sur Booking pour un séjour à Blois; aucun partenaire vérifié pour le T1 exact de l'office de tourisme.
  gsc:
    retrievedAt: 2026-12-13T07:27:52.740Z
    dataThrough: 2026-12-10
    signal: uncertain
    basis: "Visibilité récente : 30 impressions sur trois jours, puis 4 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-05
    peakEnd: 2026-12-07
    recentStart: 2026-12-08
    recentEnd: 2026-12-10
    peakImpressions: 30
    recentImpressions: 4
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - pass chateaux
      - pass chateau
---

## Mission retenue
Rafraîchir le comparatif des Pass'Châteaux du Loir-et-Cher pour distinguer l'achat fin 2026, les pass festifs et les précommandes 2027, avec une comparaison adaptée aux familles.

## Pourquoi cette mission
L'article figure parmi les pertes rapides d'impressions du snapshot, mais son diagnostic GSC reste « uncertain »: la baisse ne prouve aucune perte de classement. La lacune éditoriale est établie indépendamment: le guide ne présente que le T01 classique 2026 à 48,50 € et indique que les tarifs 2027 restent à vérifier, alors que l'office de tourisme commercialise désormais en précommande le **T1 Blois–Chambord–Cheverny 2027 à 51 € par adulte**, avec billets définitifs envoyés courant janvier. La recette de fougasse et l'article Illusion Nantes, mieux classés dans la shortlist, ont été lus sans lacune comparable prouvée; le guide Optymo a déjà fait l'objet du précédent cycle Radar. Le comparatif 2027 rend une décision d'achat actuellement plus sûre.

## Décision du lecteur
Déterminer s'il vaut mieux acheter un pass T01/T1, un pass de Noël ou des billets individuels selon ses dates, les âges, les réductions et les châteaux effectivement visités. Ne pas extrapoler les économies calculées sur les tarifs 2026 aux visites 2027.

## Faits à traiter
- **Préserver** les calculs adultes/enfants pour 2026, les gratuités et réductions, les conseils sur Cheverny/Tintin, les options exclues, les trajets et la possibilité de visites réparties sur plusieurs jours.
- Distinguer visiblement T01 **2026 à 48,50 €** (valable uniquement en 2026) et T1 **2027 à 51 €** en précommande; e-billets définitifs envoyés en janvier, valables en 2027. Vérifier les prix unitaires 2027 avant de calculer une éventuelle économie nouvelle. Ne pas reprendre les tarifs 2026 comme des tarifs 2027.
- Préciser qu'un pass adulte n'est pas automatiquement intéressant pour des enfants, étudiants, familles nombreuses ou titulaires d'autres réductions. Les visites guidées, HistoPad, exposition Tintin et spectacles ne sont pas inclus dans le pass T1 selon l'office de tourisme; ne pas confondre avec les inclusions des billets individuels.
- Contrôler précisément la **date de fin du pass Noël 2026** avant de l'affirmer: la page française du T1 de Noël et l'organisateur « Noël aux châteaux et au zoo » indiquent le **10 janvier 2027**, mais d'autres fiches françaises de pass de Noël indiquent le **3 janvier 2027**. Vérifier la période propre à la formule effectivement achetée; ne pas traiter ces dates contradictoires comme interchangeables.
- Préserver le lien Tiqets, qui porte sur une offre **différente** de T1 (Chambord et Chenonceau + troisième château au choix). Contrôler la composition et la disponibilité à la rédaction, sans assimiler son prix au pass de l'office de tourisme.
- Préserver l'appartement Côté Château sur Booking: recherche de repli effectuée sur **la fiche exacte** « Côté Château - Grand appartement au cœur de Blois », **10 rue Porte Côte, Blois**, deux chambres, salon et cuisine équipée. La consultation directe Booking n'a pas rendu son contenu; sa présence, identité, adresse et équipements ont été recoupés par des résultats indexés de la même fiche. Ne pas prétendre avoir vérifié capacité maximale officielle, lit bébé, stationnement, prix par date, disponibilité ou conditions d'annulation; inviter à contrôler ces points selon la composition familiale.

## Sources de départ
- Office de tourisme Blois Chambord, T1 2027: https://www.bloischambord.com/organiser-son-sejour/pass-chateaux/tous-les-pass-chateaux-de-la-loire/t01-blois-chambord-cheverny-2027/
- Boutique officielle, précommandes 2027: https://boutique.bloischambord.com/fr/categorie/precommande-2027-pass-chateaux
- Boutique officielle, détail T1 2027: https://boutique.bloischambord.com/fr/produit/t1-blois-chambord-cheverny
- Office de tourisme, pass Noël Blois-Chambord-Cheverny: https://www.bloischambord.com/organiser-son-sejour/pass-chateaux/tous-les-pass-chateaux-de-la-loire/blois-chambord-cheverny-noel/
- Organisateur Noël aux Châteaux et au Zoo, pass Noël: https://www.val-de-loire-41.com/agenda/noel-aux-chateaux-et-au-zoo/pass-billets-noel/
- Tiqets, catalogue des pass de la Loire: https://www.tiqets.com/fr/billets-pass-touristiques-de-la-vallee-de-la-loire-l204304/
- Booking, appartement Côté Château Blois: https://www.booking.com/hotel/fr/cote-chateau-blois.fr.html

## Affiliation
Conserver les deux liens existants et pertinents: Tiqets pour sa combinaison propre de trois châteaux, Booking pour l'appartement familial à Blois. Ne pas insérer le T1 de l'office de tourisme comme un produit partenaire: c'est une offre distincte non vérifiée sur le réseau d'affiliation. Les sources officielles établissent les faits et les conditions, pas les commissions.

## Continuations internes
- Conserver le renvoi vers l'itinéraire Fam Space « Blois sans voiture en trois jours » pour organiser les trajets; éviter de redévelopper les transports.
- Préserver la distinction entre la visite ordinaire et les événements de Noël dans les articles Fam Space dédiés aux châteaux; ne pas diluer ce comparatif de prix.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(11)/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/index.md

---
title: "Pass châteaux du Loir-et-Cher: quelles économies en famille ?"
subtitle: Comparer les billets groupés autour de Blois selon l'âge des enfants et la saison
summary: Comparez les pass de Blois, Chambord et Cheverny, les gratuités enfants et les offres de Noël pour réduire le budget de vos visites.
slug: pass-chateaux-du-loir-et-cher-quelles-economies-en-famille
status: published
publishedAt: 2026-11-25T19:59:08+01:00
updatedAt: null
category: bons-plans
readingTime: 5
location:
  city: ""
  department: Loir-et-Cher
  region: Centre-Val de Loire
topic:
  key: bons-plans|loir-et-cher|pass-chateaux-du-loir-et-cher-quelles-economies-en-famille|2026
  keywords:
    - pass châteaux Loir-et-Cher
    - châteaux de la Loire tarifs famille
    - pass Blois Chambord Cheverny
    - pass Noël châteaux
image:
  src: "/images/articles/2026/11/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille.webp"
  alt: "Vue extérieure du château de Chambord dans le Loir-et-Cher en octobre 2022"
sources:
  - title: "Office de tourisme Blois Chambord: pass T01"
    url: https://www.bloischambord.com/organiser-son-sejour/pass-chateaux/tous-les-pass-chateaux-de-la-loire/pass-a-blois-chambord-cheverny/
  - title: "Boutique officielle: pass 2026"
    url: https://boutique.bloischambord.com/fr/categorie/pass-chateaux-2026
  - title: "Chambord: tarifs et gratuités"
    url: https://www.chambord.org/informations-pratiques/tarifs
  - title: "Château royal de Blois: préparer sa visite"
    url: https://www.chateaudeblois.fr/EvenementChateauVisite/PERIODE_CALENDRIER/1768345200/2027-preparer-sa-visite.htm
  - title: "Cheverny: tarifs et horaires"
    url: https://www.chateau-cheverny.fr/informations-pratiques/tarifs/
  - title: "Val de Loire: pass de Noël"
    url: https://www.val-de-loire-41.com/agenda/noel-aux-chateaux-et-au-zoo/pass-billets-noel/
  - title: "Domaine de Chaumont-sur-Loire: informations pratiques"
    url: https://www.domaine-chaumont.fr/article-16/informations-pratiques-1114
affiliate:
  enabled: true
  type: travel
  destination: Loir-et-Cher
---

Autour de Blois, dans le Loir-et-Cher, plusieurs châteaux de la Loire se découvrent au cours d'un même séjour. Les appartements royaux de Blois, l'architecture monumentale de Chambord et les intérieurs meublés de Cheverny offrent trois expériences différentes. L'office de tourisme vend des billets groupés pour ces monuments, mais le meilleur prix pour une famille dépend surtout de l'âge des enfants.

Les comparaisons suivantes reposent sur les tarifs 2026 consultés le 25 novembre. Pour un séjour en 2027, vérifiez les nouvelles grilles avant de réserver.

## Trois châteaux: combien économise-t-on avec le pass classique ?

<!-- article-image-body:01 -->

![Salle à manger meublée du château de Cheverny en mai 2019](/images/articles/2026/11/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille-body-01.webp)

*Photo: [Fab5669](https://commons.wikimedia.org/wiki/File:Cheverny_-_ch%C3%A2teau,_int%C3%A9rieur_(01).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le [pass T01 de Blois Chambord](https://www.bloischambord.com/organiser-son-sejour/pass-chateaux/tous-les-pass-chateaux-de-la-loire/pass-a-blois-chambord-cheverny/) est affiché à **48,50 € par adulte** dans la boutique officielle (la version anglaise de la présentation indique 47,50 €: vérifiez le prix au panier) et comprend les visites libres des trois monuments et leurs jardins accessibles avec le billet.

Voici les prix individuels pour un adulte sans autre réduction, ressortissant ou résident de l'Espace économique européen (EEE):

- Blois: 16 €.
- Chambord: 21 €.
- [Cheverny](https://www.chateau-cheverny.fr/informations-pratiques/tarifs/): 15,50 €.

Les trois entrées séparées reviennent à 52,50 €, soit **4 € d'économie par adulte** avec le pass. Chambord applique un tarif de 31 € aux visiteurs qui ne sont ni ressortissants ni résidents de l'EEE. Ceux-ci doivent vérifier les conditions du pass avant de comparer.

Si vous ne comptez visiter que deux des trois monuments, les billets individuels sont moins chers que le pass T01.

Si vous souhaitez plutôt découvrir Chenonceau, comparez le [Pass Châteaux de la Loire sur Tiqets](https://www.tiqets.com/fr/billets-pass-touristiques-de-la-vallee-de-la-loire-l204304/), qui associe Chambord et Chenonceau à un troisième château au choix, dont Blois. Ce n'est pas le T01: Cheverny n'est pas compris dans cette formule. Comparez les prix pour vos dates et les gratuités avant de réserver.

## Quels billets acheter pour les enfants ?

À Chambord, les moins de 18 ans bénéficient de la gratuité, ainsi que les jeunes de 18 à 25 ans remplissant les conditions liées à l'EEE. Il faut retirer le billet gratuit sur place avec un justificatif.

À Blois, l'entrée coûte 8 € de 6 à 17 ans et reste gratuite avant 6 ans. À Cheverny, la visite simple est gratuite avant 7 ans et coûte 11,50 € de 7 à 14 ans.

Pour deux adultes au tarif standard EEE et deux enfants de 5 et 10 ans, sans option supplémentaire, les trois châteaux reviennent à:

- **124,50 €** avec les billets individuels.
- **116,50 €** avec deux pass T01 adultes et les billets enfants séparés.

Les familles nombreuses et les bénéficiaires de réductions ont intérêt à refaire le calcul. À Cheverny, les adultes de famille nombreuse peuvent notamment bénéficier du tarif réduit sur justificatif. À Chambord, les bénéficiaires des minima sociaux entrent gratuitement sur justificatif de moins de six mois.

## À Noël, une formule différente à 45 €

<!-- article-image-body:02 -->

![Façade sud du château de Chaumont-sur-Loire vue à travers les arbres en août 2012](/images/articles/2026/11/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille-body-02.webp)

*Photo: [Bachelot Pierre J-P](https://commons.wikimedia.org/wiki/File:Ch%C3%A2teau_de_Chaumont-sur-Loire.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Les [pass de Noël du Loir-et-Cher](https://www.val-de-loire-41.com/agenda/noel-aux-chateaux-et-au-zoo/pass-billets-noel/) sont annoncés du 28 novembre 2026 au 10 janvier 2027. Ils proposent quatre combinaisons de trois monuments à 45 € par adulte et une formule réunissant Blois, Chambord, Cheverny et Chaumont-sur-Loire à 61 €.

Pour Blois, Chambord et Cheverny, les prix individuels 2026 cités plus haut donnent une économie de 7,50 € par adulte avec le pass de Noël, soit 15 € pour deux adultes. Cette comparaison suppose que les tarifs et prestations restent identiques aux dates choisies.

Pour les combinaisons avec Chaumont, ne vous fiez pas uniquement à la remise annoncée: le prix de référence de la formule Chaumont-Chambord-Blois est incohérent. Le Domaine de Chaumont-sur-Loire affiche par ailleurs un tarif ordinaire de basse saison de 16 € en fin d'année 2026, ainsi qu'un billet famille à 32 € pour deux adultes et deux enfants de moins de 12 ans. Vérifiez le tarif applicable aux festivités et comparez le coût réel pour votre groupe plutôt que la remise publicitaire.

Les tarifs individuels 2027 n'étant pas confirmés par les grilles 2026 consultées, les économies calculées ici ne doivent pas être extrapolées aux visites de janvier.

## Les options qui peuvent changer le budget

Le pass classique ne couvre pas toutes les activités. À Cheverny, par exemple, l'exposition consacrée à Tintin peut être un moment fort pour les enfants. Le billet individuel associant château, jardins et exposition coûte 20,50 € pour un adulte et 16 € au tarif réduit. Il reste gratuit avant 7 ans. Si cette exposition est indispensable à votre programme, demandez le prix du supplément applicable au pass avant de l'acheter.

Les visites guidées et certains dispositifs de visite sont également exclus du pass. À Blois, le château indique toutefois que l'HistoPad est compris dans le droit d'entrée ordinaire payant, selon disponibilité. Vérifiez les conditions propres à votre billet.

## Peut-on répartir les visites sur plusieurs jours ?

<!-- article-image-body:03 -->

![Vue panoramique du château royal de Blois en 2010](/images/articles/2026/11/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille-body-03.webp)

*Photo: [Temporalior](https://commons.wikimedia.org/wiki/File:Panorama_du_Ch%C3%A2teau_de_Blois.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

Les billets du T01 sont utilisables séparément pendant leur période de validité, qui s'arrête à la fin de 2026. Il est donc possible de consacrer une journée à Chambord et de visiter Blois ou Cheverny un autre jour. Ils ne peuvent être ni échangés ni remboursés.

Pour les offres de Noël, vérifiez les conditions de vente et les dates d'ouverture de chaque château avant de payer. Blois ferme notamment le 25 décembre et le 1er janvier, même si ces dates se trouvent dans la période annoncée du pass festif. Prévoyez un programme compatible avec le rythme des enfants: une visite non effectuée peut suffire à annuler l'économie du billet groupé. Pour organiser les trajets, retrouvez notre [itinéraire de trois jours autour de Blois sans voiture](/articles/voyages/blois-sans-voiture-en-2026-3-jours-pour-chambord-cheverny-et-le-centre-ville/).

## Dormir à Blois pour étaler les visites

Si vous passez plusieurs jours dans le département, comparez aussi le coût du logement et des repas. L'[appartement Côté Château à Blois](https://www.booking.com/hotel/fr/cote-chateau-blois.fr.html) dispose de deux chambres et d'une cuisine équipée, à proximité du château royal. Vérifiez le prix total et la disponibilité pour votre famille aux dates choisies.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/blois-sans-voiture-en-2026-3-jours-pour-chambord-cheverny-et-le-centre-ville/ | Blois sans voiture en 2026: 3 jours pour Chambord, Cheverny et le centre-ville | voyages | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/cuisine/ateliers-de-cuisine-en-famille-dans-le-loir-et-cher-chocolat-patisserie-ou-legumes/ | Ateliers de cuisine en famille dans le Loir-et-Cher: chocolat, pâtisserie ou légumes ? | cuisine | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/noel-a-chambord-2026-avec-des-enfants-quand-venir-et-que-prevoir/ | Noël à Chambord 2026 avec des enfants: quand venir et que prévoir | evenements | Chambord, Loir-et-Cher, Centre-Val de Loire
- /articles/parentalite/laep-dans-le-loir-et-cher-ou-rencontrer-d-autres-parents-avec-son-tout-petit/ | LAEP dans le Loir-et-Cher: où rencontrer d'autres parents avec son tout-petit ? | parentalite | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | Noël au château de Cheverny 2026: billets, mapping et animations en famille | evenements | Cheverny, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/balade-en-bateau-a-saint-dye-sur-loire-journee-pique-nique-ou-crepuscule/ | Balade en bateau à Saint-Dyé-sur-Loire: journée, pique-nique ou crépuscule ? | activites | Saint-Dyé-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/romorantin-en-famille-deux-musees-entre-nature-de-sologne-et-voitures-matra/ | Romorantin en famille: deux musées entre nature de Sologne et voitures Matra | sorties | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/vie-pratique/transport-scolaire-remi-41-que-faire-apres-la-rentree/ | Transport scolaire Rémi 41: que faire après la rentrée ? | vie-pratique | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/activites/beauval-en-hiver-en-famille-animaux-serres-et-parcours-adaptes-aux-enfants/ | Beauval en hiver en famille: animaux, serres et parcours adaptés aux enfants | activites | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/bons-plans/pass-chateaux-du-loir-et-cher-quelles-economies-en-famille/ | Pass châteaux du Loir-et-Cher: quelles économies en famille ? | bons-plans | Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | Noël 2026 au château royal de Blois: décors, spectacles et tarifs en famille | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | MonstroZoo 2026-2027 à Beauval: parcours inclus, visite guidée et tarifs | evenements | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/bd-boum-2026-a-blois-en-famille-ateliers-bd-expositions-et-cinema-selon-l-age/ | bd BOUM 2026 à Blois en famille: ateliers, expositions et cinéma | evenements | Blois, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/center-parcs-les-hauts-de-bruyeres-en-famille-quel-cottage-choisir-apres-la-renovation/ | Center Parcs Les Hauts de Bruyères en famille: quel cottage choisir après la rénovation? | voyages | Chaumont-sur-Tharonne, Loir-et-Cher, Centre-Val de Loire
- /articles/sorties/chateau-de-chambord-en-famille-tarifs-2026-activites-et-conseils-de-visite/ | Château de Chambord en famille: tarifs 2026, activités et conseils de visite | sorties | Chambord, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/beauval-a-la-toussaint-2026-billets-duree-de-visite-et-hebergement/ | Beauval à la Toussaint 2026: billets, durée de visite et hébergement | voyages | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/voyages/zooparc-de-beauval-en-famille-en-2026-un-ou-deux-jours-quel-hotel-et-quel-budget-prevoir/ | ZooParc de Beauval: billets, 1 ou 2 jours, hôtel et budget 2026 | voyages | Saint-Aignan, Loir-et-Cher, Centre-Val de Loire
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/evenements/bd-boum-2026-a-blois-en-famille-ateliers-bd-expositions-et-cinema-selon-l-age/ | 2026-10-18T19:49:09.191Z
- opportunity | /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | 2026-10-22T15:49:20.816Z
- refresh | /articles/evenements/monstrozoo-2026-2027-a-beauval-enquete-libre-ou-visite-guidee-en-famille/ | 2026-11-15T21:32:34.113Z
- opportunity | /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | 2026-10-23T19:58:30.214Z
- refresh | /articles/evenements/noel-2026-au-chateau-de-cheverny-visite-ou-mapping-seul-en-famille/ | 2026-11-13T19:31:25.370Z
- opportunity | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-10-27T22:28:21.356Z
- refresh | /articles/evenements/noel-2026-au-chateau-royal-de-blois-decors-spectacles-et-visites-selon-l-age/ | 2026-11-18T14:33:26.167Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
