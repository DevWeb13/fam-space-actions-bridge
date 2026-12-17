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

## Candidat validé de la phase précédente

---
title: "Ordi'Lot 2026-2027: prix, démarches et délais pour les familles"
subtitle: Qui peut bénéficier de l'ordinateur du collège dans le Lot et quelles démarches restent possibles après novembre ?
summary: Conditions, participation de 0 à 380 €, justificatifs, dates limites et contacts pour obtenir Ordi'Lot dans le Lot.
slug: ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles
status: published
publishedAt: 2026-11-20T00:04:40+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Lot
  region: Occitanie
topic:
  key: vie-pratique|lot|ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles|2026
  keywords:
    - Ordi'Lot 2026-2027
    - ordinateur collège Lot
    - aide ordinateur collégien
image:
  src: /images/articles/2026/11/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles.webp
  alt: Élèves utilisant un ordinateur portable dans un établissement scolaire, photographie illustrative sans lien avec Ordi'Lot
sources:
  - title: Département du Lot - Tout savoir sur Ordi'Lot
    url: https://www.lot.fr/ordilot
  - title: Département du Lot - Règlement Ordi'Lot 2026-2027
    url: https://lot.fr/sites/lot.fr/files/75598.pdf
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/index.md
  targetSha: 413f5e34b6314ec8bbe0ad67567d84a102bf934b
  targetUrl: /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/
  decision: Savoir si son enfant reste éligible, notamment avant la date limite des élèves de troisième, quel montant payer et que faire si le stock est épuisé.
  affiliationPotential: "Aucune affiliation naturelle : équipement attribué via le prestataire départemental."
  gsc:
    retrievedAt: 2026-12-17T04:52:00.000Z
    dataThrough: 2026-12-15
    signal: uncertain
    basis: "Visibilité récente : 38 impressions sur trois jours, puis 12 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-13
    recentEnd: 2026-12-15
    peakImpressions: 38
    recentImpressions: 12
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.286
    focusQueries:
      - ordilot
      - ordi lot
reviewAt: 2026-12-31
---

Dans le Lot, **Ordi'Lot** permet aux familles éligibles d'obtenir un ordinateur portable destiné à accompagner leur enfant pendant ses années de collège. Le Département finance une partie de l'équipement: selon le quotient familial, la participation à payer varie de **20 à 380 €**, et certaines situations ouvrent droit à une prise en charge intégrale.

Les distributions prévues les 3, 5, 10 et 12 novembre 2026 sont passées. Les familles dont le dossier est déjà engagé peuvent encore être concernées par une remise différée. Pour une nouvelle demande, en revanche, les dates limites dépendent de la situation de l'élève.

## Qui peut bénéficier d'Ordi'Lot ?

L'aide concerne principalement les enfants entrant en **6e dans un collège public ou privé sous contrat du Lot**. Elle peut également bénéficier aux élèves de 5e, 4e ou 3e scolarisés **pour la première fois** dans un collège du département.

Le [règlement Ordi'Lot 2026-2027](https://lot.fr/sites/lot.fr/files/75598.pdf) prévoit aussi l'instruction en famille, avec un avis favorable des services départementaux de l'Éducation nationale du Lot, et les enfants accueillis en structure spécialisée (IME, ITEP notamment), sur justificatif. La page départementale mentionne également les élèves de 6e domiciliés dans le Lot et en classe d'intégration.

**Une seule aide est attribuée par enfant.** L'éligibilité ne se renouvelle pas automatiquement : même si la famille n'a pas demandé l'ordinateur pendant l'année où l'enfant était éligible, elle ne peut pas compter sur une nouvelle demande l'année suivante.

## Quel prix pour les familles ?

La participation dépend du **quotient familial mensuel CAF ou MSA**, et non du seul revenu du foyer. Voici le barème officiel 2026-2027:

- Jusqu'à 650 € de quotient familial: **20 €**.
- De 651 à 750 €: **50 €**.
- De 751 à 870 €: **90 €**.
- De 871 à 1 010 €: **130 €**.
- De 1 011 à 1 170 €: **170 €**.
- De 1 171 à 1 350 €: **240 €**.
- De 1 351 à 1 550 €: **310 €**.
- À partir de 1 551 €: **380 €**.

Les demandeurs d'asile, réfugiés et bénéficiaires de la protection subsidiaire ou temporaire peuvent bénéficier d'une **prise en charge intégrale**, sur justificatif. Pour les enfants éligibles placés sous l'autorité du président du Département du Lot, l'équipement est intégralement financé et aucune démarche familiale n'est nécessaire. Pour un enfant relevant de l'aide sociale à l'enfance (ASE) d'un autre département, la participation est de **20 €**, sur justificatif.

Un [simulateur est disponible sur la page officielle Ordi'Lot](https://www.lot.fr/ordilot). Il faut fournir une attestation CAF ou MSA datant de moins de trois mois et indiquant le quotient familial mensuel. Sans attestation valide, le foyer est classé dans la tranche la plus élevée. **Après validation et paiement, le montant ne peut plus être réexaminé.**

## Comment faire la demande ?

Les familles concernées reçoivent normalement un message du Département avec un **code personnel Ordi'Lot**. Un courrier est prévu pour celles qui ne disposent pas d'adresse électronique.

La procédure se déroule depuis la [page officielle Ordi'Lot](https://www.lot.fr/ordilot), qui renvoie vers la plateforme demarches.lot.fr:

1. Créer un compte et renseigner le code personnel.
2. Compléter le dossier et transmettre l'attestation CAF ou MSA, ainsi que les justificatifs particuliers éventuels.
3. Attendre la validation et la communication du montant à payer.
4. Régler la participation par carte bancaire en ligne, chèque à l'ordre du prestataire ou virement avec justificatif.
5. Attendre le bon de retrait indiquant où et quand récupérer l'ordinateur.

Si le code n'est pas arrivé ou si une pièce manque, contactez le service Ordi'Lot avant de déposer une nouvelle demande ou de procéder au paiement.

## Peut-on encore demander Ordi'Lot après novembre 2026 ?

Pour les élèves ayant fait leur rentrée en septembre 2026, **le dépôt devait intervenir au plus tard le 27 septembre et le paiement au plus tard le 6 octobre 2026**. Le règlement précise que les dossiers incomplets ou impayés dans ces délais ne peuvent pas être pris en compte.

La page du Département mentionne une **remise différée** pour les demandes complètes transmises tardivement. Cette possibilité ne constitue pas une réouverture générale des inscriptions. Si votre dossier est concerné, demandez confirmation directement au service Ordi'Lot.

Pour les **élèves arrivés en cours d'année scolaire**, le règlement prévoit un dépôt jusqu'au **28 février 2027 inclus**, puis un paiement au plus tard le **14 mars 2027**, dans la limite des stocks disponibles. Les pièces manquantes doivent être remises dans les délais, sinon le dossier est clôturé. Si le stock est insuffisant, le Département propose aux familles ayant un dossier complet une remise lors de la première distribution de la campagne suivante. Les nouveaux élèves éligibles arrivant après la date limite peuvent être rattachés à cette prochaine campagne. Des dérogations restent possibles sur décision du Département.

**Attention pour les élèves de 3e** scolarisés pour la première fois dans un collège du Lot: le dossier, paiement compris, doit être complet **avant le 31 décembre 2026**. Passé ce délai, il ne sera plus instruit.

Si vous avez manqué une distribution, consultez les consignes figurant sur votre bon de retrait ou contactez le Département pour connaître la suite prévue pour votre dossier.

## Quel ordinateur est fourni ?

Pour l'année 2026-2027, le Département annonce un **ASUS ExpertBook B1 B1403CVA** avec écran 14 pouces Full HD, 8 Go de mémoire vive, SSD de 128 Go et Windows 11 Education. Une souris et une sacoche sont fournies.

L'équipement donne accès aux ressources pédagogiques et à l'espace numérique de travail du collège. Le manuel utilisateur 2026-2027 est accessible depuis la page officielle Ordi'Lot. Il bénéficie d'une **garantie de deux ans**.

La famille devient propriétaire de l'ordinateur à sa remise, mais s'engage à le conserver au bénéfice de l'enfant durant sa scolarité au collège. Le Département ne prévoit ni assurance ni remplacement automatique en cas de perte ou de vol. Une revente anticipée peut entraîner une demande de remboursement de l'aide, conformément au [règlement départemental](https://lot.fr/sites/lot.fr/files/75598.pdf).

## Qui contacter en cas de difficulté ?

Pour l'éligibilité, le code personnel, le paiement ou le suivi du dossier, contactez **le service Ordi'Lot**:

- Téléphone: **0800 00 00 46**, de 9 h à 12 h et de 14 h à 17 h.
- Courriel: **ordilot@lot.fr**.

Pour un problème technique avec l'ordinateur, contactez le **service après-vente**:

- Téléphone: **0800 979 970**.
- Courriel: **assistance.ordilot@spie.com**.

Si vous avez besoin d'aide pour remplir le dossier en ligne, les conseillers numériques du Département peuvent vous accompagner:

- Figeac: **05 65 53 46 55** ou 06 58 23 71 75.
- Gramat: **05 65 53 47 69** ou 06 64 18 89 96.
- Saint-Géry: **05 65 53 47 73** ou 07 65 18 35 30.

Les coordonnées et modalités d'accompagnement figurent sur la [page officielle Ordi'Lot](https://www.lot.fr/ordilot). Contactez le conseiller avant de vous déplacer.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/index.md

---
title: "Ordi'Lot 2026-2027: prix, démarches et délais pour les familles"
subtitle: Qui peut bénéficier de l'ordinateur du collège dans le Lot et quelles démarches restent possibles après novembre ?
summary: Conditions, participation de 0 à 380 €, justificatifs, dates limites et contacts pour obtenir Ordi'Lot dans le Lot.
slug: ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles
status: published
publishedAt: 2026-11-20T00:04:40+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Lot
  region: Occitanie
topic:
  key: vie-pratique|lot|ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles|2026
  keywords:
    - Ordi'Lot 2026-2027
    - ordinateur collège Lot
    - aide ordinateur collégien
image:
  src: "/images/articles/2026/11/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles.webp"
  alt: "Élèves utilisant un ordinateur portable dans un établissement scolaire, photographie illustrative sans lien avec Ordi'Lot"
sources:
  - title: Département du Lot - Tout savoir sur Ordi'Lot
    url: https://www.lot.fr/ordilot
  - title: Département du Lot - Règlement Ordi'Lot 2026-2027
    url: https://lot.fr/sites/lot.fr/files/75598.pdf
---

Dans le Lot, **Ordi'Lot** permet aux familles éligibles d'obtenir un ordinateur portable destiné à accompagner leur enfant pendant ses années de collège. Le Département finance une partie de l'équipement: selon le quotient familial, la participation à payer varie de **20 à 380 €**, et certaines situations ouvrent droit à une prise en charge intégrale.

Les distributions prévues les 3, 5, 10 et 12 novembre 2026 sont passées. Les familles dont le dossier est déjà engagé peuvent encore être concernées par une remise différée. Pour une nouvelle demande, en revanche, les dates limites dépendent de la situation de l'élève.

## Qui peut bénéficier d'Ordi'Lot ?

L'aide concerne principalement les enfants entrant en **6e dans un collège public ou privé sous contrat du Lot**. Elle peut également bénéficier aux élèves de 5e, 4e ou 3e scolarisés **pour la première fois** dans un collège du département.

Des dispositions particulières concernent notamment l'instruction en famille, certaines structures spécialisées et les enfants relevant de l'aide sociale à l'enfance. Le [règlement Ordi'Lot 2026-2027](https://lot.fr/sites/lot.fr/files/75598.pdf) détaille les justificatifs et les conditions propres à chaque situation.

**Une seule aide est attribuée par enfant.** Un collégien ayant déjà bénéficié d'Ordi'Lot ne peut pas obtenir un nouvel équipement au titre de ce dispositif l'année suivante.

## Quel prix pour les familles ?

La participation dépend du **quotient familial mensuel CAF ou MSA**, et non du seul revenu du foyer. Voici le barème officiel 2026-2027:

- Jusqu'à 650 € de quotient familial: **20 €**.
- De 651 à 750 €: **50 €**.
- De 751 à 870 €: **90 €**.
- De 871 à 1 010 €: **130 €**.
- De 1 011 à 1 170 €: **170 €**.
- De 1 171 à 1 350 €: **240 €**.
- De 1 351 à 1 550 €: **310 €**.
- À partir de 1 551 €: **380 €**.

Les demandeurs d'asile, réfugiés et bénéficiaires de la protection subsidiaire ou temporaire peuvent bénéficier d'une **prise en charge intégrale**, sur justificatif. Les enfants concernés par certaines mesures de protection de l'enfance disposent également de règles spécifiques.

Un [simulateur est disponible sur la page officielle Ordi'Lot](https://www.lot.fr/ordilot). Il faut fournir une attestation CAF ou MSA datant de moins de trois mois et indiquant le quotient familial mensuel. Sans attestation valide, le foyer est classé dans la tranche la plus élevée. **Après validation et paiement, le montant ne peut plus être réexaminé.**

## Comment faire la demande ?

Les familles concernées reçoivent normalement un message du Département avec un **code personnel Ordi'Lot**. Un courrier est prévu pour celles qui ne disposent pas d'adresse électronique.

La procédure se déroule depuis la [page officielle Ordi'Lot](https://www.lot.fr/ordilot), qui renvoie vers la plateforme demarches.lot.fr:

1. Créer un compte et renseigner le code personnel.
2. Compléter le dossier et transmettre l'attestation CAF ou MSA, ainsi que les justificatifs particuliers éventuels.
3. Attendre la validation et la communication du montant à payer.
4. Régler la participation selon les modalités proposées.
5. Attendre le bon de retrait indiquant où et quand récupérer l'ordinateur.

Si le code n'est pas arrivé ou si une pièce manque, contactez le service Ordi'Lot avant de déposer une nouvelle demande ou de procéder au paiement.

## Peut-on encore demander Ordi'Lot après novembre 2026 ?

Pour les élèves ayant fait leur rentrée en septembre 2026, **le dépôt devait intervenir au plus tard le 27 septembre et le paiement au plus tard le 6 octobre 2026**. Le règlement précise que les dossiers incomplets ou impayés dans ces délais ne peuvent pas être pris en compte.

La page du Département mentionne une **remise différée** pour les demandes complètes transmises tardivement. Cette possibilité ne constitue pas une réouverture générale des inscriptions. Si votre dossier est concerné, demandez confirmation directement au service Ordi'Lot.

Pour les **élèves arrivés en cours d'année scolaire**, le règlement prévoit un dépôt jusqu'au **28 février 2027 inclus**, puis un paiement au plus tard le **14 mars 2027**, dans la limite des stocks disponibles. Le Département peut aussi examiner des situations particulières au titre des dérogations prévues au règlement.

**Attention pour les élèves de 3e** scolarisés pour la première fois dans un collège du Lot: le dossier, paiement compris, doit être complet **avant le 31 décembre 2026**. Passé ce délai, il ne sera plus instruit.

Si vous avez manqué une distribution, consultez les consignes figurant sur votre bon de retrait ou contactez le Département pour connaître la suite prévue pour votre dossier.

## Quel ordinateur est fourni ?

Pour l'année 2026-2027, le Département annonce un **ASUS ExpertBook B1 B1403CVA** avec écran 14 pouces Full HD, 8 Go de mémoire vive, SSD de 128 Go et Windows 11 Education. Une souris et une sacoche sont fournies.

L'équipement donne accès aux ressources pédagogiques et à l'espace numérique de travail du collège. Il bénéficie d'une **garantie de deux ans**.

La famille devient propriétaire de l'ordinateur à sa remise, mais s'engage à le conserver au bénéfice de l'enfant durant sa scolarité au collège. Le Département ne prévoit ni assurance ni remplacement automatique en cas de perte ou de vol. Une revente anticipée peut entraîner une demande de remboursement de l'aide, conformément au [règlement départemental](https://lot.fr/sites/lot.fr/files/75598.pdf).

## Qui contacter en cas de difficulté ?

Pour l'éligibilité, le code personnel, le paiement ou le suivi du dossier, contactez **le service Ordi'Lot**:

- Téléphone: **0800 00 00 46**, de 9 h à 12 h et de 14 h à 17 h.
- Courriel: **ordilot@lot.fr**.

Pour un problème technique avec l'ordinateur, contactez le **service après-vente**:

- Téléphone: **0800 979 970**.
- Courriel: **assistance.ordilot@spie.com**.

Si vous avez besoin d'aide pour remplir le dossier en ligne, les conseillers numériques du Département peuvent vous accompagner:

- Figeac: **05 65 53 46 55**.
- Gramat: **05 65 53 47 69**.
- Saint-Géry: **05 65 53 47 73**.

Les coordonnées et modalités d'accompagnement figurent sur la [page officielle Ordi'Lot](https://www.lot.fr/ordilot). Contactez le conseiller avant de vous déplacer.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/carte-tattoo-isere-2026-2027-comment-obtenir-60-a-120-pour-les-activites-d-un-collegien/ | Carte Tattoo Isère 2026-2027: comment obtenir 60 à 120 € pour les activités d'un collégien | bons-plans | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/bons-plans/carte-top-dep-art-comment-utiliser-les-45-et-les-4-sorties-offertes-dans-la-drome/ | Carte Top Dép'Art: comment utiliser les 45 € et les 4 sorties offertes dans la Drôme | bons-plans | Valence, Drôme, Auvergne-Rhône-Alpes
- /articles/bons-plans/aide-caf-bafa-2026-200-euros-demarches/ | Aide Caf au Bafa 2026: 200 € et les démarches à ne pas rater | bons-plans
- /articles/bons-plans/bourses-college-lycee-2026-2027-montants-demarches/ | Bourses de collège et de lycée 2026-2027: montants et démarches avant le 15 octobre | bons-plans
- /articles/vie-pratique/cantine-et-periscolaire-a-roanne-les-demarches-avant-la-rentree-2026/ | Cantine et périscolaire à Roanne: les démarches avant la rentrée 2026 | vie-pratique | Roanne, Loire, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/ | Cantine au collège dans l'Hérault: jusqu'à 3,60 € d'aide par repas | bons-plans | Montpellier, Hérault, Occitanie
- /articles/maison/renover-sa-maison-dans-l-aisne-en-2026-2027-les-demarches-et-les-aides/ | Rénover sa maison dans l’Aisne en 2026-2027: les démarches et les aides | maison | Aisne, Hauts-de-France
- /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/ | Ordi'Lot 2026-2027: prix, démarches et délais pour les familles | vie-pratique | Lot, Occitanie
- /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | Parc animalier de Gramat en famille: billets, Noël et conseils de visite | activites | Gramat, Lot, Occitanie
- /articles/evenements/hop-hop-hop-festival-2026-en-famille-quel-jour-choisir/ | Hop Hop Hop Festival 2026 en famille: quel jour choisir? | evenements | Saint-Cirgues, Lot, Occitanie
- /articles/voyages/ou-dormir-a-rocamadour-avec-des-enfants-cite-plateau-ou-campagne/ | Où dormir à Rocamadour avec des enfants: cité, plateau ou campagne? | voyages | Rocamadour, Lot, Occitanie
- /articles/sorties/gouffre-de-padirac-en-famille-tarifs-poussette-et-conseils-pour-la-visite/ | Gouffre de Padirac avec des enfants: à partir de quel âge et tarifs 2026 | sorties | Padirac, Lot, Occitanie
- /articles/evenements/rue-enfants-montcuq-2026-famille/ | La Rue des Enfants 2026 à Montcuq: deux jours d’arts de rue en famille | evenements | Montcuq-en-Quercy-Blanc, Lot, Occitanie
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/arriver-a-ajaccio-en-famille-sans-voiture-navette-taxi-et-bagages/ | Arriver à Ajaccio en famille sans voiture: navette, taxi et bagages | vie-pratique | Ajaccio, Corse-du-Sud, Corse

### Historique Radar lié

- refresh | /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | 2026-10-06T08:50:37.159Z
- refresh | /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | 2026-11-08T19:34:02.934Z
- refresh | /articles/activites/parc-animalier-de-gramat-en-famille-animaux-duree-et-conseils-de-visite/ | 2026-11-23T22:33:54.938Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
