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
title: "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille"
subtitle: "Billet nocturne ou formule avec les deux parcs: tarifs, calendrier et réservation pour les familles"
summary: "Du 15 octobre 2026 au 3 janvier 2027, choisissez votre billet pour le Safari de Lumières à Lumigny: prix enfants, combiné jusqu'au 30 novembre, horaires et réservation en ligne."
category: evenements
location:
  city: Lumigny-Nesles-Ormeaux
  department: Seine-et-Marne
  region: Île-de-France
image:
  src: /images/articles/2026/10/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille.webp
  alt: Entrée historique du Parc des Félins à Lumigny, photographiée en 2013, sans les illuminations du Safari de Lumières 2026
sources:
  - title: Lumigny Safari Reserve - Safari de Lumières, programme, billets et tarifs
    url: https://lumigny-safari-reserve.com/evenements/lumigny-safari-de-lumieres/
  - title: VisitParisRegion - Lumigny Safari de Lumières, calendrier et accessibilité
    url: https://www.visitparisregion.com/fr/lumigny-safari-de-lumieres
  - title: Lumigny Safari Reserve - Horaires des deux parcs animaliers
    url: https://lumigny-safari-reserve.com/horaires-et-tarifs/
eventEndsAt: 2027-01-03
affiliate:
  enabled: true
  type: travel
  destination: Lumigny-Nesles-Ormeaux
topic:
  key: evenements|lumigny-nesles-ormeaux|lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille|2026
  keywords:
    - Lumigny Safari de Lumières 2026 2027
    - Safari de Lumières Lumigny tarifs famille
    - Lumigny Safari de Lumières billet combiné
slug: lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille
status: published
publishedAt: 2026-10-16T17:46:42.359Z
updatedAt: 2026-11-07T00:30:17.339Z
readingTime: 4
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/index.md
  targetSha: 8ff6b673fe4d11c09c3364913e5589b2746281c8
  targetUrl: /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/
  decision: Choisir une soirée de décembre ou des vacances de Noël, calculer le prix selon les âges et réserver uniquement les illuminations lorsque les parcs animaliers sont fermés.
  affiliationPotential: Conserver Le Royaume des Lions sur Booking.com, fiche familiale vérifiée. Aucun billet nocturne correspondant trouvé chez GetYourGuide, Tiqets ou Klook; conserver la billetterie officielle pour cette prestation.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 1 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-11
    peakEnd: 2026-11-17
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 525
    recentImpressions: 445
    commonQueries: 1
    positionDelta: -0.912
    impressionRatio: 0.764
    focusQueries:
      - lumigny safari lumiere tarif
      - luminy illumination
      - tarifs des billets
      - luminy lumiere
      - 2an
---

## Mission retenue
Actualiser le guide du Safari de Lumières de Lumigny, parcours nocturne distinct des visites animalières.

## Pourquoi cette mission
Bayeux, Amnéville et la Cité des sciences ont déjà été actualisés aujourd'hui. Lumigny présente une baisse d'impressions de cause non établie, mais surtout un changement concret dès le 1er décembre confirmé par l'organisateur: fin du combiné et fermeture des deux parcs animaliers. Le sous-titre et le résumé actuels mettent encore en avant le choix du combiné.

## Décision du lecteur
Identifier les soirées réellement programmées, le prix du billet nocturne selon les âges et les conditions de réservation, sans confondre lanternes et visite des animaux.

## Faits à traiter
Mettre au premier plan la période restante: jeudi à dimanche jusqu'au 18 décembre, puis tous les jours du 19 décembre au 3 janvier sauf 24, 25, 31 décembre et 1er janvier. Horaires 18 h-22 h, dernière entrée 20 h 30. Préserver 16,90 € dès 11 ans, 14,90 € de 3 à 10 ans, gratuit avant 3 ans, exemple familial 63,60 €. Mentionner le combiné 39/29 € seulement comme offre prenant fin le 30 novembre, sans promettre de disponibilité. Conserver réservation obligatoire, exclusion du pass annuel, durée, accessibilité, restauration, parking et crédits. Ajouter le tarif groupe/CSE à partir de 20 personnes seulement si utile. Vérifier la billetterie datée sans inventer de places. Maintenir eventEndsAt au 3 janvier 2027.

## Sources de départ
- https://lumigny-safari-reserve.com/evenements/lumigny-safari-de-lumieres/
- https://lumigny-safari-reserve.com/horaires-et-tarifs/
- https://www.visitparisregion.com/fr/lumigny-safari-de-lumieres

## Affiliation
https://www.booking.com/hotel/fr/le-royaume-des-lions-lumigny-nesles-ormeaux.fr.html : chambres familiales, parking, restaurant sur place, arrivée annoncée jusqu'à 23 h 30 avec information préalable, lit bébé sur demande 10 € pour 0-1 an, dépôt 100 €, contribution conservation 1 € par nuit et personne hors moins de 3 ans. Ne pas garantir une disponibilité en décembre. Aucun billet partenaire nocturne identifié lors de la recherche; ne pas substituer un billet zoo de jour.

## Continuations internes
Éventuellement orienter vers /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ pour une autre sortie lumineuse francilienne, sans redévelopper ce sujet.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/index.md

---
title: "Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille"
subtitle: "Billet nocturne ou formule avec les deux parcs: tarifs, calendrier et réservation pour les familles"
summary: "Du 15 octobre 2026 au 3 janvier 2027, choisissez votre billet pour le Safari de Lumières à Lumigny: prix enfants, combiné jusqu'au 30 novembre, horaires et réservation en ligne."
category: evenements
location:
  city: Lumigny-Nesles-Ormeaux
  department: Seine-et-Marne
  region: Île-de-France
image:
  src: /images/articles/2026/10/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille.webp
  alt: Entrée historique du Parc des Félins à Lumigny, photographiée en 2013, sans les illuminations du Safari de Lumières 2026
sources:
  - title: Lumigny Safari Reserve - Safari de Lumières, programme, billets et tarifs
    url: https://lumigny-safari-reserve.com/evenements/lumigny-safari-de-lumieres/
  - title: VisitParisRegion - Lumigny Safari de Lumières, calendrier et accessibilité
    url: https://www.visitparisregion.com/fr/lumigny-safari-de-lumieres
  - title: Lumigny Safari Reserve - Horaires des deux parcs animaliers
    url: https://lumigny-safari-reserve.com/horaires-et-tarifs/
eventEndsAt: 2027-01-03
affiliate:
  enabled: true
  type: travel
  destination: Lumigny-Nesles-Ormeaux
topic:
  key: evenements|lumigny-nesles-ormeaux|lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille|2026
  keywords:
    - Lumigny Safari de Lumières 2026 2027
    - Safari de Lumières Lumigny tarifs famille
    - Lumigny Safari de Lumières billet combiné
slug: lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille
status: published
publishedAt: 2026-10-16T17:46:42.359Z
updatedAt: 2026-11-07T00:30:17.339Z
readingTime: 4
---

<!-- article-image-credit -->
*Photo: [Aviator12](https://commons.wikimedia.org/wiki/File:Parc_des_F%C3%A9lins_(Entr%C3%A9e).jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Du **15 octobre 2026 au 3 janvier 2027**, le **Lumigny Safari Reserve**, en Seine-et-Marne, célèbre ses 20 ans avec un parcours nocturne de lanternes géantes. Comptez **environ une heure** de promenade parmi des animaux lumineux, **sans visite des animaux vivants le soir**. Jusqu'au **30 novembre 2026**, une formule combinée permet aussi de découvrir les deux parcs animaliers en journée.

## Quel billet réserver pour votre famille?

<!-- article-image-body:01 -->

![Tigre blanc photographié au Parc des Félins en 2018, visite animalière de jour distincte des illuminations nocturnes](/images/articles/2026/10/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille-body-01.webp)

<!-- /article-image-body:01 -->

**Pour les illuminations seules**, le billet coûte **16,90 € dès 11 ans**, **14,90 € de 3 à 10 ans** et est **gratuit avant 3 ans**. Deux adultes avec deux enfants de 3 à 10 ans paient donc **63,60 €**, hors repas.

**Pour une journée dans les deux parcs suivie des lumières**, le billet combiné « deux parcs + Lumières » est proposé **jusqu'au 30 novembre 2026**. Il donne accès à **Lumigny Safari Reserve et Terre de Singes en journée**, puis au parcours nocturne à partir de 18 h. Comptez **39 € dès 11 ans** et **29 € de 3 à 10 ans**, soit **136 €** pour la même famille de quatre personnes. La gratuité avant 3 ans n'est pas explicitement confirmée sur la page de l'événement pour cette formule: vérifiez-la au moment de l'achat.

**Dès le 1er décembre**, les deux parcs zoologiques sont en fermeture hivernale: seul le parcours lumineux reste proposé aux soirées programmées. Le **pass annuel** ne couvre pas le Safari de Lumières.

### Réserver une date réellement disponible

La **réservation en ligne est obligatoire** et les **billets sont datés**. Pour choisir la formule et voir les soirées effectivement proposées, passez par la **[page officielle du Safari de Lumières et son bouton « Je réserve mes billets »](https://lumigny-safari-reserve.com/evenements/lumigny-safari-de-lumieres/)**.

Sélectionnez le billet nocturne ou combiné, puis vérifiez **la date proposée, les places, les âges et le montant final** avant de payer. Le calendrier général indique les jours prévus, mais **ne garantit pas qu'un billet reste disponible** pour votre soirée. Les week-ends et vacances scolaires peuvent être très demandés.

## Quelles dates et quels horaires?

Le parcours lumineux ouvre de **18 h à 22 h**, avec **dernière entrée à 20 h 30**. Le [calendrier publié par VisitParisRegion](https://www.visitparisregion.com/fr/lumigny-safari-de-lumieres) annonce:

- **Du 15 octobre au 1er novembre 2026:** tous les jours.
- **Du 2 novembre au 18 décembre 2026:** jeudi, vendredi, samedi et dimanche hors vacances scolaires; tous les soirs pendant les vacances concernées.
- **Du 19 décembre 2026 au 3 janvier 2027:** tous les jours, **sauf les 24, 25 et 31 décembre et le 1er janvier**.

Si vous choisissez le combiné avant décembre, **Lumigny Safari Reserve ouvre de 10 h à 17 h** et **Terre de Singes de 13 h 30 à 17 h** sur cette période, selon les [horaires des parcs](https://lumigny-safari-reserve.com/horaires-et-tarifs/). Organisez les visites animalières en journée, avant le parcours de 18 h. Un billet nocturne seul **ne permet pas d'entrer voir les animaux l'après-midi**.

## Que découvrent les enfants pendant la promenade?

Trois univers se succèdent: les **fonds marins** avec poissons, méduses et hippocampes géants; les **animaux du monde** en lanternes colorées; puis un univers **fantastique** avec dragons et phénix. Des ambiances sonores accompagnent les scènes.

La visite se fait **librement, au rythme des enfants**. Prévoyez plus d'une heure si vous vous arrêtez souvent et, comme il s'agit d'une promenade extérieure d'automne ou d'hiver, des **vêtements chauds et chaussures adaptées**.

VisitParisRegion indique des **aménagements pour les personnes à mobilité réduite** et un **accès en fauteuil roulant en autonomie**, sans détailler chaque portion du parcours ni les contraintes pour les poussettes. En cas de besoin particulier, mieux vaut interroger le parc **avant l'achat**.

## Accès, parking et repas

Le parc se situe à **La Fortelle, 77540 Lumigny-Nesles-Ormeaux**. Le **parking est gratuit** et accessible durant les soirées. **Snack, restaurant et boutique** restent ouverts; le parc annonce notamment burger raclette, gaufres et autres gourmandises hivernales. **Les repas ne sont pas compris** dans les billets.

Pour toute question sur l'accessibilité, les services ou la visite avec de jeunes enfants, contactez l'équipe au **01 64 51 33 33**.

## Passer la nuit près du parc

Si vous préférez éviter un long retour après les illuminations, **[Le Royaume des Lions à Rigny](https://www.booking.com/hotel/fr/le-royaume-des-lions-lumigny-nesles-ormeaux.fr.html)** propose des **chambres familiales**, un **parking privé gratuit** et un restaurant à proximité. **La chambre se réserve séparément et ne comprend pas automatiquement le billet Safari de Lumières.**

Avant de réserver, vérifiez les couchages, le prix, le petit-déjeuner, l'annulation et les disponibilités aux dates choisies. La fiche de l'établissement indique une **contribution à la conservation animale de 1 € par personne et par nuit** (hors moins de 3 ans), payable sur place, un **dépôt de garantie remboursable de 100 €** à l'arrivée et un **lit bébé à 10 € par séjour sur demande**.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/sorties/planete-prehistorique-a-bordeaux-avec-des-enfants-age-duree-et-tarifs/ | Planète Préhistorique à Bordeaux: dates, durée et tarifs en famille | sorties | Bordeaux, Gironde, Nouvelle-Aquitaine
- /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | Fête des Lumières 2026 à Lyon en famille: dates, horaires et accès | evenements | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | Halloween 2026 au Safari de Peaugres: animations, tarifs et Festival Lumières Sauvages | evenements | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/activites/wow-safari-thoiry-en-famille-tarifs-duree-et-conseils-pour-organiser-la-visite/ | Wow Safari Thoiry en famille: tarifs 2026, billets et durée | activites | Thoiry, Yvelines, Île-de-France
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/sorties/safari-de-peaugres-avec-enfants-quel-billet-choisir-et-comment-organiser-la-journee/ | Safari de Peaugres avec enfants: quel billet choisir et comment organiser la journée | sorties | Peaugres, Ardèche, Auvergne-Rhône-Alpes
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | Lumigny Safari de Lumières 2026-2027: billets, dates et visite en famille | evenements | Lumigny-Nesles-Ormeaux, Seine-et-Marne, Île-de-France
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/voyages/moret-sur-loing-en-famille-sans-voiture-une-journee-entre-remparts-et-riviere/ | Moret-sur-Loing en famille sans voiture: une journée entre remparts et rivière | voyages | Moret-sur-Loing, Seine-et-Marne, Île-de-France
- /articles/sorties/musee-de-la-grande-guerre-a-meaux-avec-des-enfants-que-voir-selon-leur-age/ | Musée de la Grande Guerre à Meaux avec des enfants: que voir selon leur âge ? | sorties | Meaux, Seine-et-Marne, Île-de-France
- /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | Château de Fontainebleau depuis Paris en famille: train R, bus 3401 et budget | voyages | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | Disneyland Paris en RER A avec des enfants: trajet et tarifs 2026 | voyages | Chessy, Seine-et-Marne, Île-de-France
- /articles/evenements/marie-antoinette-a-fontainebleau-2026-2027-exposition-ou-visite-guidee-avec-les-enfants/ | Marie-Antoinette à Fontainebleau 2026-2027: exposition, visites et tarifs en famille | evenements | Fontainebleau, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-des-siecles-2026-au-chateau-de-champs-sur-marne-billets-et-horaires-en-famille/ | Noël des Siècles 2026 à Champs-sur-Marne: billets, budget et horaires en famille | evenements | Champs-sur-Marne, Seine-et-Marne, Île-de-France
- /articles/evenements/noel-a-provins-2026-en-famille-marche-medieval-ou-visite-guidee/ | Noël à Provins 2026: marché médiéval, animations et visites en famille | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | Grand Noël 2026 à Vaux-le-Vicomte en famille: billets, offre enfant et animations | evenements | Maincy, Seine-et-Marne, Île-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes

### Historique Radar lié

- opportunity | /articles/voyages/chateau-de-fontainebleau-depuis-paris-en-famille-train-r-bus-3401-et-budget/ | 2026-10-31T16:31:36.357Z
- opportunity | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-10-31T04:29:30.633Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-10T06:36:15.602Z
- refresh | /articles/voyages/disneyland-paris-en-rer-a-avec-des-enfants-trajet-et-tickets-en-2026/ | 2026-11-25T19:14:12.858Z
- opportunity | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-10-19T19:48:02.164Z
- refresh | /articles/evenements/fete-des-lumieres-2026-a-lyon-en-famille-dates-horaires-et-parcours/ | 2026-11-16T00:35:10.814Z
- opportunity | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-10-20T22:29:05.422Z
- refresh | /articles/evenements/grand-noel-2026-a-vaux-le-vicomte-en-famille-billets-animations-et-budget/ | 2026-11-14T01:32:47.055Z
- opportunity | /articles/evenements/halloween-2026-au-safari-de-peaugres-animations-et-lumieres-sauvages/ | 2026-10-13T05:01:12.150Z
- opportunity | /articles/evenements/lumigny-safari-de-lumieres-2026-2027-balade-nocturne-ou-billet-combine-en-famille/ | 2026-10-16T17:46:42.470Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
