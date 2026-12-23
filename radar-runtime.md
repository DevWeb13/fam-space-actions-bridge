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
  src: /images/articles/2026/09/aide-a-la-cantine-en-haute-garonne-2026-2027-montant-conditions-et-dates.webp
  alt: Bâtiment du Conseil départemental de la Haute-Garonne boulevard de la Marquette à Toulouse
sources:
  - title: Aide à la restauration scolaire (ARS)
    url: https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars
  - title: Aide à la Restauration Scolaire - FAQ 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm
  - title: Justificatifs 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/justificatifs-2026-2027-13191.htm
  - title: Modalité de prise en charge des établissements privés 2026-2027
    url: https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm
radar:
  schemaVersion: 1
  phase: 1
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
---

## Mission retenue
Refresh de l'article sur l'Aide à la Restauration Scolaire (ARS) de Haute-Garonne 2026-2027, recentré sur l'échéance du 31 décembre 2026 et complété par le simulateur officiel et les plafonds chiffrés des collèges privés, absents de l'article actuel.

## Pourquoi cette mission
Le snapshot du jour signale une baisse d'impressions sans cause établie (291 impressions sur la fenêtre pic, 170 sur la récente), mais l'amélioration repose sur un fait daté et vérifié le 23 décembre sur la page officielle du Département : une demande complète déposée jusqu'au 31 décembre 2026 inclus ouvre encore les droits des 2e et 3e trimestres, alors qu'à partir du 1er janvier 2027 seul le 3e trimestre reste ouvert. Il reste donc huit jours pour ne pas perdre un trimestre d'aide, et l'article, inchangé depuis le 28 septembre, ne met pas cette échéance en avant. Il dit aussi que l'aide en collège privé est plafonnée, sans donner les montants, et il ne mentionne pas le simulateur de taux officiel. Les articles en chute rapide examinés avant celui-ci n'ont pas montré de lacune aussi nette : Moriani est récent avec l'hiver déjà traité, la Maison pour les parents de Mulhouse, le car liO du Tarn et Thoiry Lumières Sauvages ont été rafraîchis aujourd'hui même. Parmi les autres baisses, Sarlat et Provins attendent toujours leur programme détaillé, et Mogettes, ÉduConnect, les gaufres de Dunkerque et la carte Tattoo Isère ne présentent pas de changement daté à corriger.

## Décision du lecteur
Décider de déposer ou de compléter sa demande avant le 31 décembre 2026 pour conserver les droits des 2e et 3e trimestres, estimer son taux selon son quotient familial, et savoir à l'avance ce qui sera pris en charge ou remboursé selon que le collège est public ou privé.

## Faits à traiter
- Mettre l'échéance en tête d'article, d'après le calendrier officiel consulté le 23 décembre : demande complète jusqu'au 30 septembre 2026, droits pour toute l'année ; du 1er octobre au 31 décembre 2026 inclus, droits pour les 2e et 3e trimestres, le 1er étant clôturé ; du 1er janvier au 31 mars 2027 inclus, droits pour le seul 3e trimestre. Insister sur le mot « complète » : c'est la demande complète déposée dans le délai qui compte, pas une demande commencée.
- Ajouter le simulateur officiel de taux, présent sur la page du Département et absent de l'article, pour que la famille estime son aide avant de déposer. Donner aussi l'accès direct à l'application, cd31.net/ars, avec le choix « Nouvelle demande » ou « Renouveler ou suivre ma demande » selon que la famille a déjà déposé l'an dernier.
- Chiffrer le plafond des collèges privés pour septembre à décembre 2026, d'après la FAQ officielle des établissements privés consultée le 23 décembre : forfait 5 jours par semaine plafonné à 256,90 €, forfait 4 jours à 205,52 €, et tarif au ticket de 3,67 € par repas effectivement consommé. Préciser que le plafond appliqué dépend du choix de forfait fait à l'inscription, que le Département verse l'aide à l'établissement en fin de trimestre et que le collège rembourse ensuite la famille, donc sans déduction immédiate sur la facture. Vérifier en phase 2 si des plafonds de janvier à mars 2027 sont publiés avant d'en parler.
- Compléter les exclusions d'après la FAQ officielle d'éligibilité : les élèves en Maison Familiale et Rurale ou en pré-apprentissage ne relèvent pas du dispositif, l'enseignement agricole a ses propres aides, et les élèves de 3e scolarisés en lycée relèvent des bourses du lycée d'affectation. Conserver l'orientation déjà présente pour la maternelle, le primaire et le lycée.
- Préserver les informations encore vraies et utiles : barème inchangé de 100 % jusqu'à 599 € de quotient familial mensuel à 20 % de 1 000 à 1 199 €, taux appliqué au tarif de demi-pension du collège, quatre conditions d'éligibilité, demi-pension régulière de quatre repas par semaine minimum avec extension au mercredi si le service est ouvert, récupération automatique du quotient familial via la CAF ou la MSA sans justificatif quand la famille est reconnue, liste officielle des justificatifs sinon, décision communiquée par courriel à la famille et au collège, plateforme d'assistance au 05 34 33 14 56.
- Ne pas promettre de délai d'instruction ni de date de remboursement que les sources officielles ne donnent pas : pour le calendrier concret en collège privé, renvoyer au service comptabilité de l'établissement, comme la FAQ le demande.

## Sources de départ
- Conseil départemental de la Haute-Garonne, page officielle de l'aide à la restauration scolaire, barème, calendrier des droits, simulateur et accès à l'application, consultée le 23 décembre 2026 : https://www.haute-garonne.fr/aide-la-restauration-scolaire-ars
- CD31 eCollège, FAQ 2026-2027 sur les modalités de prise en charge des établissements privés, plafonds septembre à décembre 2026, consultée le 23 décembre 2026 : https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/2026-2027-modalite-de-prise-en-charge-des-etablissements-prives-13193.htm
- CD31 eCollège, FAQ 2026-2027 sur les conditions d'éligibilité et les exclusions, consultée le 23 décembre 2026 : https://www.ecollege.haute-garonne.fr/restauration-scolaire/aide-a-la-restauration-scolaire-faq-2026-2027/-13187.htm

## Affiliation
Aucune affiliation naturelle pour ce service public départemental. Ne pas ajouter d'offre partenaire.

## Continuations internes
- L'article cantine au collège dans l'Hérault reste le relais pour les familles de ce département : ne pas mélanger les deux barèmes dans cet article.
- Si le Département publie les plafonds du privé pour janvier à mars 2027, ce sera le point à revérifier au prochain passage utile, sans attendre la clôture du 31 mars 2027.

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
