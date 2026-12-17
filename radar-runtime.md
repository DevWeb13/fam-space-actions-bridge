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
title: "Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur"
subtitle: Deux dispositifs locaux, des plafonds différents et des démarches à faire avant tout achat
summary: "Réfrigérateur, lit ou ordinateur: découvrez les aides de la Caf de Charente-Maritime, leurs conditions, les montants possibles et comment déposer une demande."
slug: aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur
status: published
publishedAt: 2026-11-22T06:03:42+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Charente-Maritime
  region: Nouvelle-Aquitaine
topic:
  key: vie-pratique|charente-maritime|aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur|2026
  keywords:
    - aide équipement Caf Charente-Maritime
    - aide électroménager mobilier Caf 17
    - aide ordinateur Caf Charente-Maritime
image:
  src: /images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur.webp
  alt: Entrée du Vieux-Port de La Rochelle et ses deux tours, en Charente-Maritime
sources:
  - title: "Caf de Charente-Maritime: aide à l'équipement ménager ou mobilier de première nécessité"
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite
  - title: "Caf de Charente-Maritime: aide à l'équipement informatique"
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/index.md
  targetSha: cfa035a63e7ff0a1e5c06d2e2d0e033bd3f67b94
  targetUrl: /articles/vie-pratique/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/
  decision: Savoir quel équipement peut être financé, combien il coûte selon la taille du foyer, quelle mensualité prévoir et comment transmettre le dossier avant achat.
  affiliationPotential: Aucune affiliation naturelle pour cette démarche sociale.
  gsc:
    retrievedAt: 2026-12-17T04:52:00.000Z
    dataThrough: 2026-12-15
    signal: uncertain
    basis: "Visibilité récente : 46 impressions sur trois jours, puis 16 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-23
    peakEnd: 2026-11-25
    recentStart: 2026-12-13
    recentEnd: 2026-12-15
    peakImpressions: 46
    recentImpressions: 16
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - pret caf charente maritime
---

## Mission retenue
Actualiser le guide des aides locales à l'équipement de la Caf de Charente-Maritime.

## Pourquoi cette mission
Premier candidat rapidDrop du snapshot. Cause SEO non établie. La lecture intégrale sur master révèle une lacune indépendante : le formulaire officiel 2026 précise les forfaits électroménagers selon la taille du foyer, le remboursement minimal de 15 euros par mois sur 48 mois maximum et les modalités d'envoi, absents du guide.

## Décision du lecteur
Identifier le dispositif adapté, estimer le coût et le remboursement, puis envoyer le bon dossier sans achat prématuré.

## Faits à traiter
Vérifier le formulaire actuellement lié par la Caf et ses annexes : exemples de forfaits réfrigérateur et lave-linge selon trois tailles de foyer, matériel rénové Envie 17 et choix limité à la gamme disponible, consentement à la transmission de l'accord, mensualité et durée maximale du prêt mobilier/ménager, dépôt via Mon Compte ou courrier. Vérifier séparément les plafonds et modalités du formulaire informatique, sans transposer les règles du mobilier. Préserver les plafonds globaux, quotient familial, secours, exceptions, délais de renouvellement, devis, surendettement, paiement fournisseur, facture et images existantes. Ne pas anticiper des règles 2027 non publiées.

## Sources de départ
- https://caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite
- https://caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique
- https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Logement/2026_AFI_EQUIP_1NECESSITE_formulaire_1.pdf (annexe et remboursement, vérifier la version liée actuellement)

## Affiliation
Aucune : démarche sociale, fournisseurs encadrés par la Caf.

## Continuations internes
Aucun nouveau contenu nécessaire. Ne pas redévelopper l'aide au maintien du lien parents-enfants, déjà traitée séparément.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/index.md

---
title: "Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur"
subtitle: Deux dispositifs locaux, des plafonds différents et des démarches à faire avant tout achat
summary: "Réfrigérateur, lit ou ordinateur: découvrez les aides de la Caf de Charente-Maritime, leurs conditions, les montants possibles et comment déposer une demande."
slug: aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur
status: published
publishedAt: 2026-11-22T06:03:42+01:00
updatedAt: null
category: vie-pratique
readingTime: 5
location:
  city: ""
  department: Charente-Maritime
  region: Nouvelle-Aquitaine
topic:
  key: vie-pratique|charente-maritime|aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur|2026
  keywords:
    - aide équipement Caf Charente-Maritime
    - aide électroménager mobilier Caf 17
    - aide ordinateur Caf Charente-Maritime
image:
  src: "/images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur.webp"
  alt: "Entrée du Vieux-Port de La Rochelle et ses deux tours, en Charente-Maritime"
sources:
  - title: "Caf de Charente-Maritime: aide à l'équipement ménager ou mobilier de première nécessité"
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite
  - title: "Caf de Charente-Maritime: aide à l'équipement informatique"
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique
---

Remplacer un réfrigérateur en panne, acheter un lit ou équiper un enfant pour ses devoirs peut coûter cher. En Charente-Maritime, la Caf propose deux aides locales distinctes, l'une pour les équipements ménagers et le mobilier essentiel, l'autre pour l'informatique.

**Le point à retenir avant de comparer les montants: il faut demander l'accord de la Caf avant d'acheter.** Ces aides ne sont pas automatiques et ne constituent pas nécessairement des subventions: elles prennent souvent la forme de prêts à rembourser.

## Réfrigérateur, lit, bureau: l'aide ménagère et mobilière

<!-- article-image-body:01 -->

![Réfrigérateur domestique dans une cuisine, exemple d'équipement ménager](/images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur-body-01.webp)

*Photo: [Infrogmation of New Orleans](https://commons.wikimedia.org/wiki/File:US_Domestic_Refrigerator_-_Frigidaire.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'[aide à l'équipement ménager ou mobilier de première nécessité](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite) concerne les familles qui doivent acquérir, remplacer ou réparer des équipements essentiels de leur logement.

Le **quotient familial doit être inférieur ou égal à 800 €** à la réception de la demande. L'aide peut atteindre **1 000 €**, sous forme de prêt remboursable, avec une éventuelle part de secours non remboursable limitée à **600 €**.

Le plafond global peut monter à **2 000 €** dans quatre situations: première installation dans un logement autonome, séparation entraînant le partage des équipements, départ d'un logement meublé ou sortie d'un hébergement temporaire. Ce plafond exceptionnel ne signifie pas que toute la somme sera accordée.

Pour le mobilier, la Caf fixe des prix maximums par article. Quelques exemples:
- Bureau: 100 €.
- Lit bébé: 100 €.
- Matelas de 90 cm: 200 €.
- Table: 350 €.
- Meubles de rangement: 400 € pour un ensemble.

Une participation à la livraison est prévue jusqu'à 50 €. Certains équipements ont des conditions particulières: les lits superposés et mezzanines sont réservés aux enfants de plus de 6 ans dans le cadre de cette aide. La liste complète des objets et plafonds figure sur la page de la Caf.

### Où acheter après l'accord ?

Pour **l'électroménager**, la Caf travaille avec **Envie 17**. Aucun devis préalable n'est demandé: il faut d'abord déposer le dossier, puis suivre les indications de la notification d'accord. Les tarifs préférentiels du partenariat ne sont pas ceux affichés en magasin.

Pour **le mobilier**, la famille doit joindre des devis établis auprès d'une enseigne, hors promotion, et respecter les plafonds. La Caf exclut les achats entre particuliers et les achats sur Internet. L'aide est versée directement au fournisseur après les formalités prévues, et non à la famille pour rembourser un achat déjà réalisé.

Une aide ne peut être accordée qu'une fois par famille et par article sur une période de **cinq ans**. En présence d'un dossier de surendettement déposé ou en cours, aucun prêt n'est accordé; un secours non remboursable d'au plus 600 € peut néanmoins être étudié.

## Ordinateur, tablette, imprimante: une autre aide

<!-- article-image-body:02 -->

![Trois ordinateurs, un ordinateur fixe et deux portables, posés sur une table](/images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur-body-02.webp)

*Photo: [Gzen92](https://commons.wikimedia.org/wiki/File:Ordinateurs.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

L'[aide à l'équipement informatique](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique) vise l'achat ou la réparation d'un ordinateur, d'une tablette ou d'une imprimante, notamment pour les démarches administratives en ligne ou l'accès d'un enfant scolarisé aux ressources numériques.

Le quotient familial maximal est également de **800 €**, mais le montant et les règles diffèrent: **jusqu'à 500 € sous forme de prêt sans intérêt**, remboursé par retenues sur les prestations.

Un **secours non remboursable** peut être envisagé dans certaines situations, notamment pour des familles accompagnées par une travailleuse sociale de la Caf, des bénéficiaires de la prime d'activité ayant au moins un enfant de plus de 6 ans à charge, ou des personnes en situation de surendettement reconnue par la Banque de France. La Caf examine chaque situation; ce n'est pas une attribution automatique.

Cette aide est limitée à **une par famille tous les trois ans**. Il faut fournir un devis et respecter les prix plafonds détaillés dans le formulaire. Après accord, la Caf paie directement le magasin mentionné sur le devis. La facture doit lui parvenir dans le mois suivant le versement.

## Qui peut déposer une demande ?

Les dispositifs s'adressent aux familles résidant en **Charente-Maritime** et remplissant les conditions locales. Ils concernent notamment les allocataires percevant une prestation familiale liée à un enfant au foyer, ainsi que les parents accueillant leurs enfants en garde alternée ou ponctuelle.

Une famille non allocataire peut aussi présenter une demande sous conditions, avec des justificatifs supplémentaires. Pour l'aide informatique, la Caf précise notamment la présence d'un enfant à charge de moins de 18 ans. Il ne faut donc pas considérer l'absence d'un dossier Caf actif comme un refus automatique.

Le quotient familial peut être consulté dans l'espace **Mon Compte** sur [caf.fr](https://www.caf.fr/). Le seuil de 800 € concerne le quotient familial, pas le salaire mensuel.

## Comment constituer le dossier sans se tromper ?

1. **Choisir le bon dispositif** selon le besoin: meuble ou électroménager d'un côté, informatique de l'autre.
2. **Vérifier son quotient familial** et télécharger le formulaire correspondant depuis la page officielle de la Caf.
3. **Préparer les pièces demandées** dans le formulaire, notamment les devis lorsqu'ils sont nécessaires. Les non-allocataires peuvent devoir joindre une déclaration de situation, un RIB et leur dernier avis d'imposition.
4. **Envoyer le dossier complet avant tout achat** et attendre la décision écrite.
5. **Suivre les consignes de paiement et d'achat** figurant dans l'accord, puis transmettre la facture à la Caf dans le délai d'un mois suivant le versement.

Les deux aides relèvent du budget d'action sociale de la Caf: elles sont **facultatives, examinées individuellement et accordées dans la limite des crédits disponibles**. La décision de la commission est notifiée par courrier. Les règles et formulaires peuvent évoluer: consultez la page officielle de l'aide concernée avant toute démarche.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/parents-separes-en-charente-maritime-une-aide-caf-pour-les-visites-a-distance/ | Parents séparés en Charente-Maritime: une aide Caf pour les visites à distance | parentalite | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/corderie-royale-de-rochefort-en-famille-visite-tarifs-et-ateliers/ | Corderie Royale de Rochefort en famille: visite, tarifs et ateliers | activites | Rochefort, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/chateau-des-enigmes-de-pons-en-famille-preparer-la-visite-en-2026/ | Château des Énigmes de Pons en famille: préparer la visite en 2026 | sorties | Pons, Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/tours-la-rochelle-activites-famille-ete-2026/ | Tours de La Rochelle en famille: que reste-t-il à faire fin août 2026 ? | sorties | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/festival-du-cerf-volant-2027-a-chatelaillon-plage-le-guide-des-familles/ | Festival du cerf-volant 2027 à Châtelaillon-Plage: le guide des familles | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/maison-de-vacances-sur-l-ile-d-oleron-en-famille-les-criteres-qui-changent-vraiment-le-sejour/ | Maison de vacances sur l'île d'Oléron en famille: les critères qui changent vraiment le séjour | maison | Saint-Pierre-d'Oléron, Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/aides-aux-loisirs-dans-les-yvelines-caf-et-pass-yvelines-en-2026-2027/ | Aides aux loisirs dans les Yvelines: Caf et Pass Yvelines + en 2026-2027 | vie-pratique | Yvelines, Île-de-France
- /articles/voyages/tours-de-la-rochelle-en-famille-de-la-chaine-a-la-lanterne/ | Tours de La Rochelle en famille: de la Chaîne à la Lanterne | voyages | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/planet-exotica-a-royan-en-famille-reptiles-dinosaures-et-jardins/ | Planet Exotica à Royan en famille: reptiles, dinosaures et jardins | sorties | Royan, Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/ | Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur | vie-pratique | Charente-Maritime, Nouvelle-Aquitaine
- /articles/activites/ateliers-a-musees-a-la-rochelle-en-decembre-2026-quelle-seance-choisir-en-famille/ | Ateliers A'musées à La Rochelle: tissage et mosaïque en décembre 2026 | activites | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/voyages/paleosite-de-saint-cesaire-en-famille-combien-de-temps-prevoir-en-2026/ | Paléosite de Saint-Césaire en famille: combien de temps prévoir en 2026? | voyages | Saint-Césaire, Charente-Maritime, Nouvelle-Aquitaine
- /articles/bons-plans/la-rochelle-ocean-pass-avec-des-enfants-quand-est-il-vraiment-rentable/ | La Rochelle Océan Pass avec des enfants: quand est-il vraiment rentable ? | bons-plans | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/cuisine/fort-royer-quelle-visite-ostreicole-choisir-avec-des-enfants/ | Fort-Royer: quelle visite ostréicole choisir avec des enfants? | cuisine | Saint-Pierre-d'Oléron, Charente-Maritime, Nouvelle-Aquitaine
- /articles/sorties/fort-boyard-en-famille-depuis-la-rochelle-quelle-croisiere-choisir/ | Fort Boyard en famille depuis La Rochelle: quelle croisière choisir | sorties | La Rochelle, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/festival-les-martinelles-2026-en-famille/ | Les Martinelles à Saint-Martin-de-Ré: deux journées gratuites pour les enfants | evenements | Saint-Martin-de-Ré, Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/lieux-d-accueil-enfants-parents-laep-dans-l-yonne-ou-aller-avec-un-enfant-de-moins-de-6-ans/ | Lieux d’accueil enfants-parents (LAEP) dans l'Yonne: où aller avec un enfant de moins de 6 ans? | vie-pratique | Yonne, Bourgogne-Franche-Comté
- /articles/vie-pratique/ludotheques-de-la-nievre-ou-emprunter-des-jeux-en-famille/ | Ludothèques de la Nièvre: où emprunter des jeux en famille | vie-pratique | Nièvre, Bourgogne-Franche-Comté
- /articles/vie-pratique/arriver-a-lyon-en-train-avec-des-enfants-part-dieu-perrache-et-transports/ | Arriver à Lyon en train avec des enfants: Part-Dieu, Perrache et transports | vie-pratique | Lyon, Rhône, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transport-scolaire-dans-le-puy-de-dome-voyager-aussi-pendant-les-vacances-avec-scolaire/ | Transport scolaire dans le Puy-de-Dôme: voyager aussi pendant les vacances avec Scolaire+ | vie-pratique | Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/vie-pratique/mediatheques-de-l-oise-livres-films-et-activites-numeriques-a-la-maison/ | Médiathèques de l'Oise: livres, films et activités numériques à la maison | vie-pratique | Oise, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/activites/ateliers-a-musees-a-la-rochelle-en-decembre-2026-quelle-seance-choisir-en-famille/ | 2026-10-31T00:36:57.118Z
- refresh | /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | 2026-12-15T15:53:25.279Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
