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
title: "Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur"
subtitle: Prêts sans intérêt, forfaits Envie 17, mensualités et dossiers à déposer avant l'achat
summary: En Charente-Maritime, la Caf peut financer électroménager, mobilier ou informatique. Plafonds, forfaits selon le foyer, remboursements et démarches 2026.
slug: aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur
status: published
publishedAt: 2026-11-22T06:03:42+01:00
updatedAt: null
category: vie-pratique
readingTime: 7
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
  - title: Caf de Charente-Maritime - aide à l'équipement ménager ou mobilier
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite
    accessedAt: 2026-12-17
  - title: Caf de Charente-Maritime - demande ménager et mobilier 2026, annexes et forfaits
    url: https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Logement/2026_AFI_EQUIP_1NECESSITE_formulaire_1.pdf
    accessedAt: 2026-12-17
  - title: Caf de Charente-Maritime - aide à l'équipement informatique
    url: https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique
    accessedAt: 2026-12-17
  - title: Caf de Charente-Maritime - demande informatique 2026, prix plafonds et pièces
    url: https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Mat%C3%A9riel%20informatique/2026_AFI_EQUIP_INFORMATIQUE_formulaire_0.pdf
    accessedAt: 2026-12-17
radar:
  schemaVersion: 1
  phase: 2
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

Un réfrigérateur à remplacer, un lit à acheter ou un ordinateur nécessaire pour les démarches et la scolarité : la **Caf de la Charente-Maritime** propose deux aides locales distinctes. Elles peuvent financer une partie des équipements essentiels, mais **il faut déposer sa demande et obtenir l'accord avant d'acheter**. Ce ne sont pas des chèques automatiques : la prise en charge dépend de la situation familiale et prend généralement la forme d'un prêt sans intérêt à rembourser.

## Électroménager et mobilier : jusqu'à 1 000 € d'aide, parfois 2 000 €

<!-- article-image-body:01 -->

![Réfrigérateur domestique dans une cuisine, exemple d'équipement ménager](/images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur-body-01.webp)

*Photo: [Infrogmation of New Orleans](https://commons.wikimedia.org/wiki/File:US_Domestic_Refrigerator_-_Frigidaire.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

L'[aide à l'équipement ménager ou mobilier de première nécessité](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite) concerne l'acquisition, le remplacement ou la réparation d'équipements essentiels du logement. Elle s'adresse aux familles dont le **quotient familial est inférieur ou égal à 800 €**, apprécié à la réception de la demande.

Le montant maximal est de **1 000 €**, sous forme de prêt remboursable, avec une éventuelle **part de secours non remboursable de 600 € au maximum**. L'enveloppe peut être portée à **2 000 €**, dont toujours au maximum 600 € de secours, dans quatre situations : première installation en logement autonome, séparation nécessitant de partager les équipements, départ d'un logement meublé ou sortie d'un hébergement temporaire. Ces plafonds ne garantissent pas le montant effectivement accordé.

### Chez Envie 17, quel forfait pour un appareil électroménager ?

Pour l'électroménager, la Caf a conclu un partenariat avec **Envie 17**, qui propose du matériel rénové à des prix forfaitaires. Les montants **dépendent du nombre de personnes dans la famille** : ils ne correspondent pas aux prix habituels affichés en magasin.

- **Réfrigérateur ou combiné : 219 €** pour **1 à 2 personnes**, **319 €** pour **3 à 4 personnes**, **409 €** pour **5 personnes ou plus**.
- **Lave-linge à hublot : 180 €, 245 € ou 279 €**, selon les mêmes tranches.
- **Lave-vaisselle : 209 €, 289 € ou 319 €**.
- **Four à micro-ondes : 45 €, 79 € ou 94 €**.

Ce sont des **forfaits d'équipement prévus par le dispositif**, pas une somme remise directement à la famille. Les tarifs des autres appareils (congélateur, cuisinière, aspirateur, etc.) se trouvent dans [l'annexe du formulaire 2026, page 4](https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Logement/2026_AFI_EQUIP_1NECESSITE_formulaire_1.pdf).

**Aucun devis n'est demandé pour l'électroménager.** Il faut d'abord envoyer le dossier à la Caf. Après accord, la notification indique comment contacter Envie 17 pour la livraison. Le formulaire précise que l'on peut **choisir parmi les modèles disponibles**, mais pas exiger une référence précise ; il demande également de **consentir à la transmission de la notification d'accord à Envie 17**, indispensable au traitement de cette partie de la demande.

### Pour les meubles, des plafonds à respecter

Le mobilier suit une procédure différente : il faut fournir un **devis établi par une enseigne, hors promotion**, dans les limites prévues par la Caf. Exemples de prix plafonds :

- **Bureau : 100 € ; lit bébé : 100 € ; matelas de 90 cm : 200 €**.
- **Cadre ou sommier de 90 cm : 250 € ; table : 350 € ; ensemble de rangements : 400 €**.
- **Chaise : 70 € l'unité ; canapé : 500 €**.
- **Lit superposé : 300 € ; lit mezzanine : 350 €**, uniquement pour un enfant de **plus de 6 ans**.
- **Canapé convertible : 550 €** si la configuration du logement ne permet pas l'achat d'un lit.

Une participation aux frais de **livraison jusqu'à 50 €** est possible. La liste intégrale est fournie dans le [formulaire officiel ménager et mobilier](https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Logement/2026_AFI_EQUIP_1NECESSITE_formulaire_1.pdf).

**Les achats entre particuliers et sur Internet ne sont pas pris en compte** pour ce dispositif. Après accord, la Caf verse l'aide **directement au fournisseur** indiqué, une fois le contrat signé en cas de prêt, ou immédiatement en cas de secours. La famille ne peut pas faire un achat de son côté et réclamer ensuite le remboursement.

### Combien rembourser et sous combien de temps ?

Le formulaire 2026 demande de proposer une mensualité, avec **15 € minimum par mois et 48 mois maximum** pour le prêt ménager ou mobilier. Ce sont des limites de remboursement, et non une mensualité ou une durée identique pour tout le monde : elles dépendent notamment du montant réellement prêté et du contrat accepté.

L'aide est limitée à **une attribution par famille et par article sur cinq ans**. Si la famille a déposé un dossier de surendettement ou en a un en cours, **aucun prêt ménager ou mobilier** ne peut être accordé ; la Caf peut toutefois étudier un **secours non remboursable, dans la limite de 600 €**, sans garantie d'acceptation.

## Informatique : un dispositif différent, limité à 500 €

<!-- article-image-body:02 -->

![Trois ordinateurs, un ordinateur fixe et deux portables, posés sur une table](/images/articles/2026/11/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur-body-02.webp)

*Photo: [Gzen92](https://commons.wikimedia.org/wiki/File:Ordinateurs.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

L'[aide à l'équipement informatique](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique) permet de financer du matériel nécessaire aux démarches en ligne ou à la scolarité d'un enfant. Le **quotient familial maximal est également de 800 €**, mais elle obéit à ses propres règles.

L'aide peut atteindre **500 € au total, en principe sous forme de prêt sans intérêt**, récupéré sur les prestations Caf. Le [formulaire informatique 2026](https://www.caf.fr/sites/default/files/medias/171/Documents/Offre%20de%20service/Mat%C3%A9riel%20informatique/2026_AFI_EQUIP_INFORMATIQUE_formulaire_0.pdf) fixe aussi un plafond **par type de besoin** :

- **Ordinateur fixe ou portable : 500 € maximum**.
- **Tablette : 300 € maximum**.
- **Imprimante : 100 € maximum**.
- **Réparation de matériel : 250 € maximum**.

Ces plafonds par article ne s'ajoutent pas pour dépasser le plafond global de l'aide. Le formulaire demande un **devis**, la motivation de la demande et une proposition de remboursement : **mensualité minimale de 15 €, sur 48 mois maximum**. Il faut aussi confirmer que la famille n'a pas déjà obtenu cette aide informatique pendant les **trois années précédentes**.

Un **secours non remboursable** peut être étudié, notamment en cas d'accompagnement par une travailleuse sociale de la Caf, pour des bénéficiaires de la prime d'activité ayant à charge un enfant de **plus de 6 ans**, ou en cas de surendettement reconnu par la Banque de France. Il s'agit d'une possibilité examinée individuellement, pas d'un droit automatique.

Après acceptation, la Caf verse directement l'aide **au magasin figurant sur le devis** : au retour du contrat signé pour un prêt ou immédiatement en cas de secours. Une facture doit parvenir à la Caf **dans le mois suivant le versement**.

## Quelles familles peuvent demander ces aides ?

Les deux aides s'adressent aux familles **résidant en Charente-Maritime** et respectant les conditions locales, notamment le **quotient familial de 800 € maximum**. Elles concernent les allocataires ayant une prestation familiale liée à un enfant au foyer et les parents accueillant leurs enfants en **garde alternée ou ponctuelle**, selon les critères de la Caf.

Une famille **non allocataire** peut également déposer une demande, avec des documents complémentaires. Pour **l'informatique**, la Caf précise qu'un enfant à charge de **moins de 18 ans** est nécessaire dans cette situation. La famille doit alors joindre une **déclaration de situation remplie et signée, un RIB et le dernier avis d'imposition**. Ne pas avoir de dossier Caf actif n'exclut donc pas systématiquement une demande.

Le quotient familial se consulte dans l'espace **Mon Compte** de [caf.fr](https://www.caf.fr/). Il ne correspond pas au salaire mensuel : c'est un indicateur établi par la Caf pour examiner les droits.

## Comment envoyer le dossier et éviter un refus ?

1. **Choisir le formulaire adapté** sur la page officielle : [ménager ou mobilier](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/logement/l-aide-l-equipement-menager-ou-mobilier-de-1ere-necessite), ou [informatique](https://www.caf.fr/allocataires/caf-de-la-charente-maritime/offre-de-service/vie-personnelle/l-aide-l-equipement-informatique). Vérifier que la version proposée est bien celle actuellement applicable.
2. **Compléter le formulaire 2026** : composition familiale, ressources des **trois derniers mois** hors prestations Caf, charges, motif et montant demandé. Ajouter les devis pour le **mobilier et l'informatique**, mais **pas pour l'électroménager Envie 17**.
3. **Joindre les justificatifs particuliers** si concernés : dernière décision de la Banque de France ou inscription au fichier des incidents de paiement, accord du tuteur ou curateur, rapport du travailleur social, ou documents des non-allocataires. Un dossier incomplet est déclaré non recevable et doit être refait.
4. **Envoyer le dossier signé avant d'acheter**, soit depuis **Mon Compte** sur caf.fr ou l'application Caf, soit par courrier à **Caf de la Charente-Maritime, CS 90000, 17073 La Rochelle Cedex 9**.
5. **Attendre la notification écrite** et suivre ses indications pour le contrat de prêt, le fournisseur et la commande. Après le versement au magasin, **transmettre la facture dans le mois**.

Ces aides sont **facultatives**, accordées sur décision de la commission d'action sociale **dans la limite du budget disponible**. La décision est notifiée par courrier et ne peut normalement être réexaminée qu'en présence d'éléments nouveaux. Les montants détaillés ici sont ceux des **formulaires 2026 actuellement liés par la Caf de la Charente-Maritime** ; les modalités d'une éventuelle campagne 2027 ne sont pas présumées.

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
