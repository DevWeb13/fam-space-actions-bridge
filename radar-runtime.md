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
title: "Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation"
subtitle: À Montpellier, Frontignan et ailleurs dans le département, où faire réparer un objet et comment réduire la facture
summary: Jouet, aspirateur ou lave-linge en panne? Découvrez les Repair Cafés de l'Hérault, les dates 2027 à Frontignan, les réparateurs QualiRépar et les montants du bonus réparation.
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
  - title: Ville de Frontignan - ateliers Repair Café de L'Établi des Bleus, janvier 2027
    url: https://www.frontignan.fr/evenement/atelier-repair-cafe-2027-semaine-03/
  - title: Ville de Frontignan - fermeture de fin d'année et atelier du 4 janvier maintenu
    url: https://www.frontignan.fr/fermeture-de-la-maison-des-projets-et-de-la-citoyennet-du-24-dcembre-au-4-janvier/
  - title: ecosystem - montants et conditions du Bonus Réparation
    url: https://www.ecosystem.eco/comprendre/bonus-reparation
  - title: ecosystem - trouver un réparateur QualiRépar
    url: https://www.ecosystem.eco/reparer/
  - title: Ministère de l'Économie - fonctionnement du bonus réparation
    url: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche
  - title: Montpellier Méditerranée Métropole - réparer, réutiliser et donner
    url: https://www.montpellier.fr/vie-quotidienne/vivre-ici/gerer-ses-dechets/reparer-reutiliser-reduire-mes-dechets
radar:
  schemaVersion: 1
  phase: 2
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
reviewAt: 2027-03-06
---

Une cafetière qui ne chauffe plus, un jouet électronique en panne ou un lave-linge à l'arrêt: dans l'Hérault, il existe plusieurs solutions avant de remplacer l'appareil. Pour un petit objet transportable, un Repair Café peut aider à rechercher la panne. Pour un gros électroménager ou une panne éligible, un professionnel labellisé peut parfois appliquer le bonus réparation directement sur la facture.

## Faire réparer un petit objet dans un Repair Café

<!-- article-image-body:01 -->

![Atelier de réparation participatif dans un Repair Café à Amsterdam, photographie illustrative hors Hérault.](/images/articles/2026/11/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation-body-01.webp)

*Photo: [Ilvy Njiokiktjien](https://commons.wikimedia.org/wiki/File:Repair_Cafe_by_Ilvy_Njiokiktjien.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Dans un Repair Café, des bénévoles vous aident à comprendre et, si possible, à réparer votre objet. Vous participez à la démarche: il ne s'agit pas d'un service où l'on dépose un appareil pour le récupérer plus tard. La réparation n'est pas garantie, notamment lorsqu'une pièce manque ou que la panne dépasse les compétences disponibles.

### Montpellier: des ateliers gratuits dans différents lieux

[Repair Café Montpellier](https://repaircafemontpellier.com/ateliers/) organise en moyenne deux ateliers par mois, à des adresses qui changent selon les dates. L'accès est gratuit, sans rendez-vous ni inscription préalable. Une participation libre peut soutenir l'association.

Selon les bénévoles présents, les ateliers peuvent accueillir du petit électroménager, des jouets, des appareils électroniques ou des textiles. Les [conditions d'accueil](https://repaircafemontpellier.com/faq/) limitent toutefois les interventions aux objets que l'on peut porter dans les bras. L'association ne prend pas en charge les lave-linge, les réfrigérateurs, les téléviseurs ni les imprimantes.

Un seul objet est accepté par personne au début de l'atelier; un deuxième peut éventuellement être examiné s'il reste du temps. Consultez les prochaines dates avant de vous déplacer et venez plutôt en début de séance. L'association ne propose ni accueil permanent pour les réparations ni intervention à domicile.

### Frontignan: les dates 2027 de L'Établi des Bleus

À Frontignan, près de Sète, L'Établi des Bleus accompagne les habitants dans la réparation d'objets facilement transportables. Les outils et consommables sont mis à disposition, et les participants réalisent les gestes avec les conseils d'un membre de l'association.

En 2027, les ateliers ont lieu le lundi de 17 h à 19 h 30 à la Maison des projets et de la citoyenneté, et le vendredi de 16 h à 18 h 30 au 14, rue Brossolette. Les prochaines dates annoncées par la ville sont les lundi 4 et vendredi 8 janvier, lundi 18 et vendredi 22 janvier, lundi 1er et vendredi 5 février, lundi 22 et vendredi 26 février, puis lundi 1er et vendredi 5 mars 2027.

Petite exception de fin d'année: la Maison des projets et de la citoyenneté est fermée du 24 décembre 2026 après-midi au 4 janvier 2027 inclus, mais [l'atelier Repair Café du lundi 4 janvier est maintenu](https://www.frontignan.fr/fermeture-de-la-maison-des-projets-et-de-la-citoyennet-du-24-dcembre-au-4-janvier/), d'après la ville.

Pour les renseignements et l'inscription, contactez l'association à contact@etablidesbleus.fr ou au 07 61 04 06 24. La [page des ateliers de janvier 2027 de la ville de Frontignan](https://www.frontignan.fr/evenement/atelier-repair-cafe-2027-semaine-03/) confirme les lieux, les horaires et ce contact.

## Aspirateur, micro-ondes, lave-linge: trouver un réparateur

Pour un appareil volumineux ou une panne qu'un atelier bénévole ne peut pas traiter, tournez-vous vers un professionnel. Si l'appareil est encore sous garantie, contactez d'abord le vendeur ou le service après-vente.

Pour un appareil hors garantie, l'[annuaire des réparateurs QualiRépar d'ecosystem](https://www.ecosystem.eco/reparer/) permet de chercher un professionnel selon votre commune et le type d'équipement. Avant de prendre rendez-vous, demandez si la réparation est possible à domicile pour un gros appareil et quels frais de diagnostic ou de déplacement peuvent s'ajouter.

### Bonus réparation: quels montants?

Le bonus réparation est une réduction directement déduite de la facture par un réparateur labellisé QualiRépar. Selon le [barème officiel d'ecosystem en vigueur depuis le 1er janvier 2026](https://www.ecosystem.eco/comprendre/bonus-reparation), toujours affiché ainsi fin décembre 2026, il atteint notamment **40 € pour un aspirateur**, **50 € pour un lave-linge** et **20 € pour un four micro-ondes**. Le dispositif couvre 261 objets éligibles; la recherche par objet sur jerepare.fr aide à vérifier le vôtre avant de demander un devis.

Ces montants ne sont pas accordés pour n'importe quelle intervention. L'appareil doit être détenu par un ménage, hors garantie, non couvert par une assurance, et disposer d'une plaque signalétique ou d'un numéro d'identification. Une casse qui empêche le fonctionnement et le remplacement d'une batterie inamovible peuvent être éligibles. L'entretien courant, le remplacement de consommables ou de batteries amovibles et les dommages seulement esthétiques sont notamment exclus.

Chez un réparateur labellisé, la réparation bénéficie d'une garantie commerciale de 3 mois minimum. Faites confirmer l'éligibilité et le montant de la réduction avant d'accepter la réparation. Le [ministère de l'Économie explique également les conditions du dispositif](https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche).

## Avant l'atelier ou le rendez-vous

Décrivez la panne et les circonstances dans lesquelles elle se produit. Pour un petit objet, apportez les accessoires utiles au diagnostic: cordon, chargeur, batterie amovible ou télécommande. L'objet doit être propre.

N'essayez pas de démonter un appareil électrique sous tension. Si un câble est abîmé ou si l'appareil a chauffé anormalement, signalez-le avant toute intervention.

## Si l'objet ne peut pas être réparé

Pour un appareil dont la réparation coûterait trop cher, comparez le devis au prix d'un remplacement équivalent. Un objet encore utilisable peut être donné ou orienté vers le réemploi plutôt que jeté. [Montpellier Méditerranée Métropole présente des solutions locales de don, de réparation et de seconde main](https://www.montpellier.fr/vie-quotidienne/vivre-ici/gerer-ses-dechets/reparer-reutiliser-reduire-mes-dechets), ainsi que des points de réemploi dans certaines déchèteries. Pour un appareil électrique hors d'usage, utilisez une filière de collecte adaptée.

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
