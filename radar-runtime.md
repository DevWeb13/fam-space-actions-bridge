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
title: "Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates"
subtitle: Demande complète avant le 31 décembre 2026 pour garder les 2e et 3e trimestres, aide de 20 % à 100 % selon le quotient familial
summary: Échéance du 31 décembre 2026, barème, simulateur, démarches et plafonds des collèges privés pour l'aide à la restauration scolaire en Haute-Garonne.
slug: aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates
status: published
publishedAt: 2026-09-28T09:22:04+02:00
updatedAt: 2026-09-28T11:56:59+02:00
category: vie-pratique
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: vie-pratique|toulouse|aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates|2026
  keywords:
    - aide restauration scolaire Haute-Garonne
    - aide cantine collège Haute-Garonne
    - ARS Haute-Garonne 2026-2027
image:
  src: /images/articles/2026/09/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates.webp
  alt: Bâtiment du Conseil départemental de la Haute-Garonne boulevard de la Marquette à Toulouse
sources:
  - title: Aide à la restauration scolaire (ARS)
    url: https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars
    accessedAt: 2026-12-23
  - title: Aide à la Restauration Scolaire - FAQ 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm
    accessedAt: 2026-12-23
  - title: Justificatifs 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/justificatifs-2026-2027-13191.htm
  - title: Modalité de prise en charge des établissements privés 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm
    accessedAt: 2026-12-23
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(09)/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/index.md
  targetSha: a3424de70f2c89ed228ecae144b70a68bb907862
  targetUrl: /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/
  decision: Savoir, avant le 31 décembre 2026, si une demande complète d'aide à la restauration scolaire peut encore ouvrir les droits des 2e et 3e trimestres pour son collégien, à quel taux, et ce qui sera réellement remboursé dans un collège privé
  affiliationPotential: "Absence d'affiliation naturelle pour ce service public départemental: ne pas ajouter d'offre partenaire"
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-29
    peakEnd: 2026-12-05
    recentStart: 2026-12-15
    recentEnd: 2026-12-21
    peakImpressions: 291
    recentImpressions: 170
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - aide restauration scolaire Haute-Garonne
      - aide cantine collège Haute-Garonne
      - ARS Haute-Garonne 2026-2027
reviewAt: 2027-01-02
---

Il reste peu de temps pour ne pas perdre un trimestre d'aide. En Haute-Garonne, une demande complète d'Aide à la Restauration Scolaire (ARS) déposée jusqu'au 31 décembre 2026 inclus ouvre encore les droits des 2e et 3e trimestres. À partir du 1er janvier 2027, seul le 3e trimestre reste ouvert.

Le mot important est « complète ». C'est la demande complète déposée dans le délai qui compte, pas un dossier commencé. Pour l'année 2026-2027, l'aide du Conseil départemental peut couvrir de 20 % à 100 % du tarif de demi-pension du collège, selon les ressources de la famille.

## Les dates qui changent les trimestres couverts

Le [calendrier officiel de l'ARS](https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars) prévoit trois échéances :

- demande complète jusqu'au 30 septembre 2026 inclus : droits pour toute l'année scolaire ;
- demande complète du 1er octobre au 31 décembre 2026 inclus : droits pour les 2e et 3e trimestres, le 1er étant clôturé ;
- demande complète du 1er janvier au 31 mars 2027 inclus : droits pour le seul 3e trimestre.

Une famille qui a dépassé le 30 septembre peut donc encore déposer. Elle perd seulement le trimestre déjà clôturé.

## Quel taux selon le quotient familial ?

Avant de déposer, la page du Département propose un simulateur pour tester le taux de l'aide. Le taux dépend du quotient familial mensuel CAF ou MSA :

- jusqu'à 599 € : 100 % ;
- de 600 à 699 € : 70 % ;
- de 700 à 799 € : 60 % ;
- de 800 à 899 € : 50 % ;
- de 900 à 999 € : 40 % ;
- de 1 000 à 1 199 € : 20 %.

Au-delà de 1 199 €, le barème publié ne prévoit pas de prise en charge. Le taux s'applique au tarif de demi-pension pratiqué par le collège. Ce n'est donc pas un montant identique pour toutes les familles. Cette année, le barème va jusqu'à 1 199 €, le nombre d'enfants à charge n'entre plus dans le calcul du taux et le quotient familial peut être récupéré automatiquement via la CAF ou la MSA.

## Qui peut bénéficier de l'aide ?

Le [Conseil départemental de la Haute-Garonne](https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars) retient quatre conditions. La famille doit résider en Haute-Garonne, avoir la garde légale et effective de l'enfant et respecter le barème de ressources. Le collégien doit être scolarisé de la 6e à la 3e dans un collège public ou privé sous contrat situé en Haute-Garonne, ou dans un établissement limitrophe à moins de 20 km du département.

L'aide concerne les demi-pensionnaires réguliers, en principe au moins quatre repas par semaine, sauf aménagement du temps scolaire pour raisons de santé. La [FAQ départementale 2026-2027](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm) précise que la prise en charge peut s'étendre à cinq jours si le collège sert aussi le mercredi. Pour les internes, seule la partie des repas du midi relève du dispositif.

Certains élèves ne relèvent pas de cette aide. Les élèves en Maison Familiale et Rurale ou en pré-apprentissage sont hors dispositif. L'enseignement agricole a ses propres aides. Les élèves de 3e scolarisés en lycée, comme les lycéens, doivent s'adresser au lycée d'affectation pour les bourses. Pour la maternelle et le primaire, c'est la commune qui est l'interlocuteur.

Les familles de l'Hérault ne doivent pas mélanger les deux barèmes : [l'aide à la cantine au collège dans l'Hérault](/articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/) suit ses propres règles.

## Comment déposer ou renouveler la demande ?

La demande se fait sur l'application ARS du Département : [cd31.net/ars](https://cd31.net/ars). Une famille qui n'a jamais déposé choisit « Nouvelle demande ». Une famille qui a déjà déposé l'an dernier choisit « Renouveler ou suivre ma demande ».

Si la famille est reconnue par la connexion CAF ou MSA, son quotient familial est récupéré automatiquement. Aucun justificatif n'est alors demandé pour cette vérification. Si la récupération automatique ne fonctionne pas, ou si la famille ne souhaite pas l'utiliser, les documents dépendent de la situation. La [liste officielle des justificatifs](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/justificatifs-2026-2027-13191.htm) prévoit notamment des attestations CAF ou MSA récentes, avec des règles particulières pour les non-allocataires, les familles venant d'un autre département ou les gardes alternées.

Après instruction, la décision est communiquée par courriel à la famille. Le collège est aussi informé.

## Collège privé : des plafonds chiffrés, un remboursement après coup

Dans un collège privé sous contrat, le fonctionnement est différent. Le Département verse l'aide à l'établissement, sur la base des éléments financiers transmis en fin de trimestre. Le collège rembourse ensuite la famille. Il ne faut donc pas attendre une déduction immédiate sur la facture de demi-pension.

La prise en charge est aussi plafonnée. Pour septembre à décembre 2026, la [FAQ des établissements privés](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm) donne ces montants :

- forfait 5 jours par semaine : plafond de 256,90 € ;
- forfait 4 jours par semaine : plafond de 205,52 € ;
- tarif au ticket : 3,67 € par repas effectivement consommé.

Le plafond appliqué dépend du forfait choisi à l'inscription au service de demi-pension. La FAQ consultée le 23 décembre 2026 ne donne que les montants de septembre à décembre 2026. Pour le calendrier concret du remboursement et la suite de l'année, le service comptabilité du collège reste l'interlocuteur utile.

## En cas de blocage sur le dossier

La plateforme d'assistance ARS du Département est joignable au 05 34 33 14 56. La page officielle indique également un accueil au Conseil départemental à Toulouse.

Avant de redéposer un dossier, mieux vaut utiliser le suivi de la demande existante. Le collège est informé de la décision du Département et peut aider à repérer un dossier en attente ou une pièce manquante.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(09)/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/index.md

---
title: "Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates"
subtitle: L'aide départementale peut couvrir de 20 % à 100 % de la demi-pension selon le quotient familial
summary: Barème, conditions, démarches et échéances 2026-2027 de l'aide à la restauration scolaire pour les collégiens de Haute-Garonne.
slug: aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates
status: published
publishedAt: 2026-09-28T09:22:04+02:00
updatedAt: 2026-09-28T11:56:59+02:00
category: vie-pratique
readingTime: 4
location:
  city: Toulouse
  department: Haute-Garonne
  region: Occitanie
topic:
  key: vie-pratique|toulouse|aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates|2026
  keywords:
    - aide restauration scolaire Haute-Garonne
    - aide cantine collège Haute-Garonne
    - ARS Haute-Garonne 2026-2027
image:
  src: "/images/articles/2026/09/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates.webp"
  alt: "Bâtiment du Conseil départemental de la Haute-Garonne boulevard de la Marquette à Toulouse"
sources:
  - title: Aide à la restauration scolaire (ARS)
    url: https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars
  - title: Aide à la Restauration Scolaire - FAQ 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm
  - title: Justificatifs 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/justificatifs-2026-2027-13191.htm
  - title: Modalité de prise en charge des établissements privés 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm
---

En Haute-Garonne, l'Aide à la Restauration Scolaire (ARS) du Conseil départemental réduit le coût de la demi-pension des collégiens en fonction des ressources de la famille. Pour l'année 2026-2027, elle peut couvrir de 20 % à 100 % du tarif facturé par le collège.

Le dispositif a évolué cette année: le barème va désormais jusqu'à un quotient familial mensuel de 1 199 €, le nombre d'enfants à charge n'entre plus dans le calcul du taux et la récupération du quotient familial peut être automatisée via la CAF ou la MSA.

## Qui peut bénéficier de l'aide ?

Le [Conseil départemental de la Haute-Garonne](https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars) retient quatre conditions principales. La famille doit résider en Haute-Garonne, avoir la garde légale et effective de l'enfant et respecter le barème de ressources. Le collégien doit être scolarisé de la 6e à la 3e dans un collège public ou privé sous contrat situé en Haute-Garonne, ou dans un établissement limitrophe à moins de 20 km du département.

L'aide concerne les demi-pensionnaires qui fréquentent régulièrement le service de restauration, en principe au moins quatre repas par semaine. La [FAQ départementale 2026-2027](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm) précise que la prise en charge peut s'étendre à cinq jours lorsque le collège sert également le mercredi. Pour les élèves internes, seule la partie correspondant aux repas du midi relève de ce dispositif.

Les élèves de maternelle, de primaire ou de lycée ne relèvent pas de cette aide départementale pour collégiens. Les familles doivent alors se tourner vers la commune ou l'établissement selon la situation.

## Quel taux d'aide selon le quotient familial ?

Pour 2026-2027, le taux appliqué au coût de la demi-pension dépend du quotient familial mensuel CAF ou MSA:

- jusqu'à 599 €: 100 %;
- de 600 à 699 €: 70 %;
- de 700 à 799 €: 60 %;
- de 800 à 899 €: 50 %;
- de 900 à 999 €: 40 %;
- de 1 000 à 1 199 €: 20 %.

Au-delà de 1 199 €, le barème publié ne prévoit pas de prise en charge. Le taux s'applique au tarif de demi-pension pratiqué par le collège, il ne s'agit donc pas d'un montant forfaitaire identique pour toutes les familles.

## La date de la demande change les trimestres couverts

Le 30 septembre n'est pas la date de fermeture définitive du dispositif. Elle détermine surtout l'ouverture des droits pour le premier trimestre.

Le [calendrier officiel de l'ARS](https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars) prévoit trois échéances:

- une demande complète déposée au plus tard le 30 septembre 2026 ouvre les droits pour les trois trimestres;
- une demande complète déposée du 1er octobre au 31 décembre 2026 ouvre les droits pour les deuxième et troisième trimestres;
- une demande complète déposée du 1er janvier au 31 mars 2027 ouvre les droits uniquement pour le troisième trimestre.

Une famille qui dépasse le 30 septembre peut donc encore déposer une demande. Elle perd en revanche la prise en charge du ou des trimestres déjà clôturés.

## Comment déposer ou renouveler la demande ?

La demande se fait en ligne sur la plateforme ARS du Département, accessible depuis la [page officielle du dispositif](https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars). Une famille qui n'a jamais utilisé l'aide choisit une nouvelle demande. Une famille déjà bénéficiaire l'année précédente utilise le parcours de renouvellement ou de suivi.

Pour 2026-2027, le Département utilise une connexion sécurisée avec la CAF et la MSA. Si le demandeur est reconnu par ce système, son quotient familial est récupéré automatiquement et aucun justificatif n'est demandé pour cette vérification.

Si la récupération automatique ne fonctionne pas, ou si la famille ne souhaite pas l'utiliser, les documents à fournir dépendent de la situation. La [liste officielle des justificatifs](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/justificatifs-2026-2027-13191.htm) prévoit notamment des attestations CAF ou MSA récentes, avec des règles particulières pour les non-allocataires, les familles venant d'un autre département ou les gardes alternées.

Après instruction, la décision est communiquée à la famille et au collège.

## Dans un collège privé, le remboursement peut arriver après le paiement

Le fonctionnement est différent dans les collèges privés sous contrat. Le Conseil départemental verse l'aide à l'établissement à partir des éléments financiers transmis en fin de trimestre. Le collège rembourse ensuite la famille.

La [FAQ consacrée aux établissements privés](https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm) précise également que la prise en charge est plafonnée. Une famille concernée ne doit donc pas s'attendre nécessairement à voir l'aide déduite immédiatement de sa facture de demi-pension. Pour connaître le calendrier concret du remboursement, le service comptabilité du collège reste l'interlocuteur utile.

## En cas de blocage sur le dossier

La plateforme d'assistance ARS du Département est joignable au 05 34 33 14 56. La page officielle indique également un accueil au Conseil départemental à Toulouse.

Avant de redéposer un dossier, mieux vaut utiliser le suivi de la demande existante: le collège est informé de la décision du Département et peut également aider à identifier un dossier en attente ou une pièce manquante.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/ | Cantine au collège dans l'Hérault: jusqu'à 3,60 € d'aide par repas | bons-plans | Montpellier, Hérault, Occitanie
- /articles/maison/moustique-tigre-en-haute-garonne-proteger-la-maison-et-le-jardin/ | Moustique tigre en Haute-Garonne: protéger la maison et le jardin | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | Muséum de Toulouse en famille: des cristaux aux squelettes | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/cantine-au-college-en-deux-sevres-comment-s-inscrire-en-ligne-pour-2026-2027/ | Cantine au collège en Deux-Sèvres: comment s'inscrire en ligne pour 2026-2027 | vie-pratique | Niort, Deux-Sèvres, Nouvelle-Aquitaine
- /articles/vie-pratique/cantine-au-college-dans-le-pas-de-calais-les-tarifs-2026-et-les-reductions-pour-les-boursiers/ | Cantine au collège dans le Pas-de-Calais: les tarifs 2026 et les réductions pour les boursiers | vie-pratique | Hénin-Beaumont, Pas-de-Calais, Hauts-de-France
- /articles/vie-pratique/cantine-au-college-en-essonne-obtenir-son-tarif-2026-2027-sans-refaire-la-mauvaise-demarche/ | Cantine au collège en Essonne: obtenir son tarif 2026-2027 sans refaire la mauvaise démarche | vie-pratique | Évry-Courcouronnes, Essonne, Île-de-France
- /articles/voyages/luchon-superbagneres-en-famille-ski-luge-et-thermes/ | Luchon-Superbagnères en famille: ski, luge et thermes | voyages | Bagnères-de-Luchon, Haute-Garonne, Occitanie
- /articles/voyages/saint-bertrand-de-comminges-avec-des-enfants-village-seul-ou-grande-boucle-a-pied/ | Saint-Bertrand-de-Comminges avec des enfants: village seul ou grande boucle à pied? | voyages | Saint-Bertrand-de-Comminges, Haute-Garonne, Occitanie
- /articles/sorties/cite-de-l-espace-a-toulouse-en-famille-pokemon-lunexplorer-et-le-bon-rythme-de-visite/ | Cité de l'espace à Toulouse en famille: Pokémon, LuneXplorer et le bon rythme de visite | sorties | Toulouse, Haute-Garonne, Occitanie
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | LAEP à Toulouse: où jouer gratuitement avec son enfant de moins de 6 ans? | parentalite | Toulouse, Haute-Garonne, Occitanie
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | Ateliers de cuisine parent-enfant à Toulouse: chocolat, pâtisserie ou menu complet ? | cuisine | Toulouse, Haute-Garonne, Occitanie
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | Déchets verts à Toulouse Métropole en 2027: collecte, broyage et évacuation des gros volumes | maison | Toulouse, Haute-Garonne, Occitanie
- /articles/sorties/aeroscopia-en-famille-quels-avions-visiter-avec-les-enfants/ | Aeroscopia en famille: quels avions visiter avec les enfants? | sorties | Blagnac, Haute-Garonne, Occitanie
- /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | Festival BD Colomiers 2026 en famille: programme, tarifs et accès | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/vie-pratique/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates/ | Aide à la cantine en Haute-Garonne 2026-2027: montant, conditions et dates | vie-pratique | Toulouse, Haute-Garonne, Occitanie
- /articles/activites/accrocamp-toulouse-avec-des-enfants-quel-pass-choisir-selon-leur-taille/ | AccroCamp Toulouse avec des enfants: quel pass choisir selon leur taille? | activites | Toulouse, Haute-Garonne, Occitanie
- /articles/vie-pratique/loi-montagne-en-savoie-pneus-hiver-chaines-ou-chaussettes-jusqu-au-31-mars-2027/ | Loi Montagne en Savoie: pneus hiver, chaînes ou chaussettes jusqu'au 31 mars 2027 | vie-pratique | Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/pass-hauts-de-seine-2026-2027-80-a-100-d-activites-cantine-imagine-r-et-ordinateur/ | Pass+ Hauts-de-Seine 2026-2027: 80 à 100 € d'activités, cantine, Imagine R et ordinateur | vie-pratique | Hauts-de-Seine, Île-de-France
- /articles/vie-pratique/transport-scolaire-dans-les-cotes-d-armor-inscriptions-reseaux-et-tarifs/ | Transport scolaire dans les Côtes-d'Armor: inscriptions, réseaux et tarifs | vie-pratique | Côtes-d'Armor, Bretagne
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France

### Historique Radar lié

- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-11T05:36:32.395Z
- refresh | /articles/cuisine/ateliers-de-cuisine-parent-enfant-a-toulouse-chocolat-patisserie-ou-menu-complet/ | 2026-11-26T20:35:41.449Z
- refresh | /articles/maison/dechets-verts-a-toulouse-metropole-en-2027-collecte-broyage-et-compostage/ | 2026-11-08T04:30:49.530Z
- opportunity | /articles/evenements/festival-bd-colomiers-2026-en-famille-quel-jour-choisir-et-combien-prevoir/ | 2026-10-29T23:28:55.064Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-11-25T09:33:23.157Z
- refresh | /articles/parentalite/laep-a-toulouse-ou-jouer-gratuitement-avec-son-enfant-de-moins-de-6-ans/ | 2026-12-10T08:35:04.353Z
- refresh | /articles/sorties/museum-de-toulouse-en-famille-des-cristaux-aux-squelettes/ | 2026-12-19T08:56:06.257Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
