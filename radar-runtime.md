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
title: "Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation"
subtitle: À Montpellier, Frontignan et ailleurs dans le département, où faire réparer un objet et comment réduire la facture
summary: Jouet, aspirateur ou lave-linge en panne? Découvrez les Repair Cafés de l’Hérault, les réparateurs QualiRépar et les montants du bonus réparation en 2026.
slug: reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation
status: published
publishedAt: 2026-11-02T21:01:53+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Hérault
  region: Occitanie
topic:
  key: maison|herault|reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation|2026
  keywords:
    - réparer objets Hérault
    - Repair Café Montpellier
    - Repair Café Frontignan
    - bonus réparation 2026
    - réparateur QualiRépar
image:
  src: /images/articles/2026/11/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation.webp
  alt: Bâtiments éclairés de la place de la Comédie à Montpellier, dans l’Hérault, de nuit; vue géographique illustrative, sans atelier de réparation.
sources:
  - title: Repair Café Montpellier - ateliers et fonctionnement
    url: https://repaircafemontpellier.com/ateliers/
  - title: Repair Café Montpellier - questions pratiques
    url: https://repaircafemontpellier.com/faq/
  - title: Repair Café Montpellier - conditions d'accueil
    url: https://repaircafemontpellier.com/contact/
  - title: Ville de Frontignan - ateliers Repair Café de L’Établi des Bleus
    url: https://www.frontignan.fr/evenement/atelier-repair-cafe-2026-semaine-50/
  - title: ecosystem - montants et conditions du Bonus Réparation
    url: https://www.ecosystem.eco/comprendre/bonus-reparation
  - title: ecosystem - trouver un réparateur QualiRépar
    url: https://www.ecosystem.eco/reparer/
  - title: Ministère de l’Économie - fonctionnement du bonus réparation
    url: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche
  - title: Montpellier Méditerranée Métropole - réparer, réutiliser et donner
    url: https://www.montpellier.fr/vie-quotidienne/vivre-ici/gerer-ses-dechets/reparer-reutiliser-reduire-mes-dechets
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(11)/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/index.md
  targetSha: 167ead13008e278527461e659a1752a7c0c2410f
  targetUrl: /articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/
  decision: Savoir, pour un objet en panne dans l'Hérault, s'il vaut mieux attendre un Repair Café daté à Frontignan ou à Montpellier, ou passer par un réparateur QualiRépar avec le bonus déduit de la facture, et ce qu'il faut vérifier avant de se déplacer ou d'accepter un devis.
  affiliationPotential: "Absence d'affiliation naturelle: service local de réparation et aide publique, aucun achat ni hébergement lié au sujet."
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: needs_query_check
    basis: "Visibilité récente : 21 impressions sur trois jours, puis 6 sur les trois derniers jours consolidés; cause non établie."
    peakStart: 2026-12-11
    peakEnd: 2026-12-13
    recentStart: 2026-12-22
    recentEnd: 2026-12-24
    peakImpressions: 21
    recentImpressions: 6
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - réparer objets Hérault
      - Repair Café Montpellier
      - Repair Café Frontignan
      - bonus réparation 2026
      - réparateur QualiRépar
---

## Mission retenue
Refresh de l'article Hérault sur les Repair Cafés de Montpellier et Frontignan et le bonus réparation QualiRépar. L'article date du 2 novembre 2026 et n'a jamais été mis à jour.

## Pourquoi cette mission
Signal rapidDrop du snapshot du jour: 21 impressions sur trois jours au pic (11 au 13 décembre), puis 6 sur les trois derniers jours consolidés (22 au 24 décembre), cause non établie. La lacune est indépendante et vérifiée: la section Frontignan renvoie encore à une annonce de semaine 50 de 2026 et dit seulement de vérifier la séance, alors que la ville a publié le calendrier 2027. Le résumé et le titre de section datent aussi le bonus de 2026, à quelques jours de 2027. Les candidats classés devant ont été écartés après contrôle: Maïdo déjà rafraîchi le 9 décembre et complet, LAEP Loir-et-Cher conforme à l'annuaire Caf actuel, Fécamp, Vannes et Yonne récents et déjà précis, Deauville sans fait nouveau.

## Décision du lecteur
Choisir la bonne voie selon l'objet: petit objet transportable vers un atelier daté, gros électroménager ou panne éligible vers un professionnel labellisé, en connaissant les prochaines dates, les lieux, l'inscription et les conditions qui peuvent faire refuser le bonus.

## Faits à traiter
- Frontignan, calendrier officiel 2027 de la ville: ateliers de L'Établi des Bleus le lundi de 17 h à 19 h 30 à la Maison des projets et de la citoyenneté et le vendredi de 16 h à 18 h 30 au 14, rue Brossolette, par exemple lundi 18 et vendredi 22 janvier 2027, puis 1er et 5 février, 22 et 26 février, 1er et 5 mars. Renseignements et inscription: contact@etablidesbleus.fr, 07 61 04 06 24. Donner les prochaines dates utiles sans recopier tout le semestre, et remplacer le lien semaine 50 par la page 2027.
- Frontignan, exception proche: la Maison des projets est fermée du 24 décembre 2026 après-midi au 4 janvier 2027 inclus, mais l'atelier Repair Café du lundi 4 janvier est maintenu, d'après la ville le 22 décembre. Le mentionner brièvement si la date n'est pas passée à la publication, sans en faire le centre de l'article.
- Montpellier: conserver le fonctionnement déjà juste (environ deux ateliers par mois, gratuit, sans rendez-vous, un objet porté dans les bras, pas de gros électroménager), revérifié sur le site de l'association le 26 décembre; aucune date 2027 n'y est publiée, ne pas en inventer.
- Bonus réparation: la page ecosystem consultée le 26 décembre affiche toujours les tarifs officiels à compter du 1er janvier 2026 (aspirateur 40 €, lave-linge 50 €, micro-ondes 20 €). Ne pas rebaptiser ce barème 2027 sans source officielle datée; revérifier au moment de la rédaction et formuler la date du barème honnêtement. Retirer la datation 2026 du résumé si elle devient trompeuse.
- Conditions utiles absentes de l'article, d'après ecosystem: appareil détenu par un ménage, plaque signalétique ou numéro d'identification, casse empêchant le fonctionnement et batterie inamovible éligibles, consommables et batteries amovibles exclus, garantie commerciale de 3 mois minimum sur la réparation chez un labellisé, 261 objets éligibles et recherche par objet sur jerepare.fr. N'ajouter que ce qui aide la décision, sans transformer l'article en catalogue.
- Préserver: la distinction atelier participatif et service de dépôt, la réparation non garantie, les exclusions déjà citées, l'annuaire QualiRépar, les conseils de préparation et la partie réemploi de Montpellier Méditerranée Métropole.

## Sources de départ
- Ville de Frontignan, ateliers repair café 18 au 22 janvier 2027: https://www.frontignan.fr/evenement/atelier-repair-cafe-2027-semaine-03/
- Ville de Frontignan, fermeture de fin d'année et atelier du 4 janvier maintenu: https://www.frontignan.fr/fermeture-de-la-maison-des-projets-et-de-la-citoyennet-du-24-dcembre-au-4-janvier/
- Repair Café Montpellier, ateliers: https://repaircafemontpellier.com/ateliers/
- ecosystem, montants et conditions du Bonus Réparation: https://www.ecosystem.eco/comprendre/bonus-reparation
- ecosystem, annuaire QualiRépar: https://www.ecosystem.eco/reparer/
- Ministère de l'Économie, bonus réparation: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche

## Affiliation
Absence d'affiliation naturelle. Ne pas ajouter d'hébergement ni d'offre marchande à un sujet de réparation locale et d'aide publique.

## Continuations internes
- L'article Repair Cafés en Touraine, déjà rafraîchi le 17 décembre, garde son territoire: ne pas élargir l'article Hérault hors du département.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(11)/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/index.md

---
title: "Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation"
subtitle: À Montpellier, Frontignan et ailleurs dans le département, où faire réparer un objet et comment réduire la facture
summary: Jouet, aspirateur ou lave-linge en panne? Découvrez les Repair Cafés de l’Hérault, les réparateurs QualiRépar et les montants du bonus réparation en 2026.
slug: reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation
status: published
publishedAt: 2026-11-02T21:01:53+01:00
updatedAt: null
category: maison
readingTime: 4
location:
  city: ""
  department: Hérault
  region: Occitanie
topic:
  key: maison|herault|reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation|2026
  keywords:
    - réparer objets Hérault
    - Repair Café Montpellier
    - Repair Café Frontignan
    - bonus réparation 2026
    - réparateur QualiRépar
image:
  src: "/images/articles/2026/11/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation.webp"
  alt: "Bâtiments éclairés de la place de la Comédie à Montpellier, dans l’Hérault, de nuit; vue géographique illustrative, sans atelier de réparation."
sources:
  - title: Repair Café Montpellier - ateliers et fonctionnement
    url: https://repaircafemontpellier.com/ateliers/
  - title: Repair Café Montpellier - questions pratiques
    url: https://repaircafemontpellier.com/faq/
  - title: Repair Café Montpellier - conditions d'accueil
    url: https://repaircafemontpellier.com/contact/
  - title: Ville de Frontignan - ateliers Repair Café de L’Établi des Bleus
    url: https://www.frontignan.fr/evenement/atelier-repair-cafe-2026-semaine-50/
  - title: ecosystem - montants et conditions du Bonus Réparation
    url: https://www.ecosystem.eco/comprendre/bonus-reparation
  - title: ecosystem - trouver un réparateur QualiRépar
    url: https://www.ecosystem.eco/reparer/
  - title: Ministère de l’Économie - fonctionnement du bonus réparation
    url: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche
  - title: Montpellier Méditerranée Métropole - réparer, réutiliser et donner
    url: https://www.montpellier.fr/vie-quotidienne/vivre-ici/gerer-ses-dechets/reparer-reutiliser-reduire-mes-dechets
---

Une cafetière qui ne chauffe plus, un jouet électronique en panne ou un lave-linge à l’arrêt: dans l’Hérault, il existe plusieurs solutions avant de remplacer l’appareil. Pour un petit objet, un Repair Café peut aider à rechercher la panne. Pour l’électroménager, un professionnel labellisé peut parfois appliquer le bonus réparation directement sur la facture.

## Faire réparer un petit objet dans un Repair Café

<!-- article-image-body:01 -->

![Atelier de réparation participatif dans un Repair Café à Amsterdam, photographie illustrative hors Hérault.](/images/articles/2026/11/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation-body-01.webp)

*Photo: [Ilvy Njiokiktjien](https://commons.wikimedia.org/wiki/File:Repair_Cafe_by_Ilvy_Njiokiktjien.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans un Repair Café, des bénévoles vous aident à comprendre et, si possible, à réparer votre objet. Vous participez à la démarche: il ne s’agit pas d’un service où l’on dépose un appareil pour le récupérer plus tard. La réparation n’est pas garantie, notamment lorsqu’une pièce manque ou que la panne dépasse les compétences disponibles.

### Montpellier: des ateliers gratuits dans différents lieux

[Repair Café Montpellier](https://repaircafemontpellier.com/ateliers/) organise en moyenne deux ateliers par mois, à des adresses qui changent selon les dates. L’accès est gratuit, sans rendez-vous ni inscription préalable. Une participation libre peut soutenir l’association.

Selon les bénévoles présents, les ateliers peuvent accueillir du petit électroménager, des jouets, des appareils électroniques ou des textiles. Les [conditions d’accueil](https://repaircafemontpellier.com/faq/) limitent toutefois les interventions aux objets que l’on peut porter dans les bras. L’association ne prend pas en charge les lave-linge, les réfrigérateurs, les téléviseurs ni les imprimantes.

Un seul objet est accepté par personne au début de l’atelier; un deuxième peut éventuellement être examiné s’il reste du temps. Consultez les prochaines dates avant de vous déplacer et venez plutôt en début de séance. L’association ne propose ni accueil permanent pour les réparations ni intervention à domicile.

### Frontignan: les ateliers de L’Établi des Bleus

À Frontignan, près de Sète, L’Établi des Bleus accompagne les habitants dans la réparation d’objets facilement transportables. Les outils et consommables sont mis à disposition, et les participants réalisent les gestes avec les conseils d’un membre de l’association.

La [ville de Frontignan annonce les séances](https://www.frontignan.fr/evenement/atelier-repair-cafe-2026-semaine-50/), notamment à la Maison des projets et de la citoyenneté et au 14, rue Brossolette. Les jours, les horaires et les modalités d’inscription dépendent de la séance: vérifiez l’annonce correspondante et utilisez le contact indiqué pour vous renseigner.

## Aspirateur, micro-ondes, lave-linge: trouver un réparateur

Pour un appareil volumineux ou une panne qu’un atelier bénévole ne peut pas traiter, tournez-vous vers un professionnel. Si l’appareil est encore sous garantie, contactez d’abord le vendeur ou le service après-vente.

Pour un appareil hors garantie, l’[annuaire des réparateurs QualiRépar d’ecosystem](https://www.ecosystem.eco/reparer/) permet de chercher un professionnel selon votre commune et le type d’équipement. Avant de prendre rendez-vous, demandez si la réparation est possible à domicile pour un gros appareil et quels frais de diagnostic ou de déplacement peuvent s’ajouter.

### Bonus Réparation 2026: quels montants?

Le bonus réparation est une réduction directement déduite de la facture par un réparateur labellisé QualiRépar. Selon le [barème officiel d’ecosystem en vigueur depuis le 1er janvier 2026](https://www.ecosystem.eco/comprendre/bonus-reparation), il atteint notamment **40 € pour un aspirateur**, **50 € pour un lave-linge** et **20 € pour un four micro-ondes**.

Ces montants ne sont pas accordés pour n’importe quelle intervention. L’appareil doit être hors garantie, ne pas être couvert par une assurance et présenter une panne éligible. L’entretien courant, le remplacement de consommables et les dommages seulement esthétiques sont notamment exclus. Faites confirmer l’éligibilité et le montant de la réduction avant d’accepter la réparation. Le [ministère de l’Économie explique également les conditions du dispositif](https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche).

## Avant l’atelier ou le rendez-vous

Décrivez la panne et les circonstances dans lesquelles elle se produit. Pour un petit objet, apportez les accessoires utiles au diagnostic: cordon, chargeur, batterie amovible ou télécommande. L’objet doit être propre.

N’essayez pas de démonter un appareil électrique sous tension. Si un câble est abîmé ou si l’appareil a chauffé anormalement, signalez-le avant toute intervention.

## Si l’objet ne peut pas être réparé

Pour un appareil dont la réparation coûterait trop cher, comparez le devis au prix d’un remplacement équivalent. Un objet encore utilisable peut être donné ou orienté vers le réemploi plutôt que jeté. [Montpellier Méditerranée Métropole présente des solutions locales de don, de réparation et de seconde main](https://www.montpellier.fr/vie-quotidienne/vivre-ici/gerer-ses-dechets/reparer-reutiliser-reduire-mes-dechets), ainsi que des points de réemploi dans certaines déchèteries. Pour un appareil électrique hors d’usage, utilisez une filière de collecte adaptée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/ | Montpellier ou Sète sans voiture avec des enfants: où poser ses valises ? | voyages | Montpellier, Hérault, Occitanie
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/cuisine/ateliers-de-cuisine-pour-enfants-a-montpellier-ou-aller-selon-leur-age/ | Ateliers de cuisine pour enfants à Montpellier: où aller selon leur âge? | cuisine | Montpellier, Hérault, Occitanie
- /articles/maison/donner-acheter-d-occasion-ou-reparer-dans-le-val-d-oise-cinq-adresses-utiles/ | Donner, acheter d’occasion ou réparer dans le Val-d’Oise: cinq adresses utiles | maison | Cergy, Val-d'Oise, Île-de-France
- /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | Électroménager en panne à Dijon: réparer ou acheter reconditionné | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/musee-parc-des-dinosaures-de-meze-en-famille-fossiles-visite-et-conseils/ | Musée-Parc des Dinosaures de Mèze en famille: fossiles, visite et conseils | activites | Mèze, Hérault, Occitanie
- /articles/sorties/grotte-des-demoiselles-avec-des-enfants-visite-guidee-contee-ou-lanterne/ | Grotte des Demoiselles avec des enfants: visite guidée, contée ou lanterne? | sorties | Saint-Bauzille-de-Putois, Hérault, Occitanie
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie
- /articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/ | Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation | maison | Hérault, Occitanie
- /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges | evenements | Montpellier, Hérault, Occitanie
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/cuisine/moulin-du-mont-ramus-a-bessan-choisir-son-huile-d-olive-en-famille/ | Moulin du Mont Ramus à Bessan: choisir son huile d’olive en famille | cuisine | Bessan, Hérault, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/evenements/grands-zyeux-p-tites-zoreilles-2026-quelles-seances-gratuites-avec-les-tout-petits/ | Grands Zyeux P'tites Zoreilles 2026: spectacles gratuits avec les tout-petits autour de Béziers | evenements | Béziers, Hérault, Occitanie
- /articles/evenements/abracada-bouh-2026-a-montpellier-animations-et-billets-en-famille/ | Abracada BOUH 2026 à Montpellier: programme et tarifs au château de Flaugergues | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/coeur-de-ville-en-lumieres-2026-avec-des-enfants-comment-preparer-la-soiree-sans-voiture/ | Cœur de Ville en Lumières 2026 avec des enfants: comment préparer la soirée sans voiture? | evenements | Montpellier, Hérault, Occitanie
- /articles/maison/debroussailler-sa-maison-en-corse-du-sud-les-50-metres-le-voisin-et-le-bon-moment/ | Débroussailler sa maison en Corse-du-Sud: les 50 mètres, le voisin et le bon moment | maison | Corse-du-Sud, Corse
- /articles/maison/renover-sa-maison-dans-l-oise-par-ou-commencer-pour-ne-pas-perdre-les-aides/ | Rénover sa maison dans l'Oise: par où commencer pour ne pas perdre les aides | maison | Oise, Hauts-de-France
- /articles/maison/maison-en-pise-dans-l-ain-la-renover-sans-etouffer-ses-murs-en-terre/ | Maison en pisé dans l'Ain: la rénover sans étouffer ses murs en terre | maison | Ain, Auvergne-Rhône-Alpes
- /articles/maison/renover-sa-maison-dans-le-territoire-de-belfort-par-ou-commencer-sans-se-tromper-d-aide/ | Rénover sa maison dans le Territoire de Belfort: par où commencer sans se tromper d'aide | maison | Territoire de Belfort, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-12-26T05:22:51.950Z
- refresh | /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | 2026-12-17T13:28:34.491Z
- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-12-08T22:28:20.074Z
- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-11-22T15:52:27.624Z
- refresh | /articles/cuisine/moulin-du-mont-ramus-a-bessan-choisir-son-huile-d-olive-en-famille/ | 2026-11-09T23:32:58.789Z
- opportunity | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-10-29T08:29:37.767Z
- opportunity | /articles/evenements/grands-zyeux-p-tites-zoreilles-2026-quelles-seances-gratuites-avec-les-tout-petits/ | 2026-10-14T07:31:28.976Z
- opportunity | /articles/evenements/abracada-bouh-2026-a-montpellier-animations-et-billets-en-famille/ | 2026-10-13T20:41:25.500Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
