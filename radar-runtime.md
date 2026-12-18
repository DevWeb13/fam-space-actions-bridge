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
title: "Carte Familles Nombreuses: réductions, conditions et demande en ligne"
subtitle: Qui peut demander la carte, quelles réductions utiliser dans le train et en Île-de-France, et quand comparer la Carte Avantage Adulte
summary: "Carte Familles Nombreuses: conditions dès trois enfants dont un mineur, réductions SNCF de 30 à 75 %, titres franciliens à moitié prix, demande à 19 € et comparaison des cartes."
slug: carte-familles-nombreuses-reductions-demarches
status: published
publishedAt: 2026-07-18T07:38:55+02:00
updatedAt: 2026-08-25T22:32:29+02:00
category: bons-plans
readingTime: 5
topic:
  key: bons-plans|france|carte-familles-nombreuses|2026
  keywords:
    - Carte Familles Nombreuses
    - réduction train famille
    - demande carte en ligne
    - famille trois enfants
    - tarif SNCF famille
image:
  src: /images/articles/2026/07/carte-familles-nombreuses-reductions-demarches.webp
  alt: Deux parents et leurs trois enfants avancent avec leurs bagages sur le quai d'une gare
sources:
  - title: "Carte Familles Nombreuses : FAQ officielle"
    url: https://www.carte-familles-nombreuses.gouv.fr/faq
    accessedAt: 2026-08-25
  - title: Portail officiel de demande de Carte Familles Nombreuses
    url: https://www.carte-familles-nombreuses.gouv.fr/services/what-is-large-family-card
    accessedAt: 2026-08-25
  - title: "Service-Public : Carte familles nombreuses"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F15292
    accessedAt: 2026-12-18
  - title: "SNCF Voyageurs : Familles nombreuses"
    url: https://www.sncf-voyageurs.com/fr/voyagez-avec-nous/en-france/tarifs-grandes-lignes/familles-nombreuses/
    accessedAt: 2026-12-18
  - title: "SNCF Connect : Les tarifs spéciaux SNCF"
    url: https://www.sncf-connect.com/aide/tarifs-speciaux-militaire-carte-famille-nombreuse-groupe-conge-annuel
    accessedAt: 2026-12-18
  - title: "Île-de-France Mobilités : Tarifs réduits familles nombreuses"
    url: https://www.iledefrance-mobilites.fr/tarifs-reduits-familles-nombreuses
    accessedAt: 2026-12-18
  - title: "SNCF Connect : Carte Avantage Adulte"
    url: https://www.sncf-connect.com/catalogue/description/carte-avantage-adulte
    accessedAt: 2026-12-18
  - title: "SNCF Connect : Ancienne Carte Avantage Famille et Carte Avantage Adulte"
    url: https://www.sncf-connect.com/fr-be/article/quelle-formule-choisir-pour-votre-famille-80780
    accessedAt: 2026-12-18
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(07)/carte-familles-nombreuses-reductions-demarches/index.md
  targetSha: 3a72f07a83db1182ab59d872b3d437c7090dc98b
  targetUrl: /articles/bons-plans/carte-familles-nombreuses-reductions-demarches/
  decision: Savoir si son foyer peut obtenir la Carte Familles Nombreuses, quelle réduction s'applique réellement à son trajet et quand comparer la Carte Avantage Adulte avant de réserver.
  affiliationPotential: "Aucune affiliation naturelle: démarche publique et tarifs ferroviaires, sans offre partenaire vérifiée pertinente."
  gsc:
    retrievedAt: 2026-12-18T09:05:00.000Z
    dataThrough: 2026-12-16
    signal: rank_loss
    basis: "Visibilité récente : 186 impressions sur trois jours, puis 56 sur les trois derniers jours consolidés; cause non établie. Recul moyen de 18.333 positions sur 1 requête(s) comparable(s)."
    peakStart: 2026-12-06
    peakEnd: 2026-12-08
    recentStart: 2026-12-14
    recentEnd: 2026-12-16
    peakImpressions: 186
    recentImpressions: 56
    commonQueries: 1
    positionDelta: 18.333
    impressionRatio: 0.213
    focusQueries:
      - carte avantage famille
reviewAt: 2027-03-18
---

La **Carte Familles Nombreuses** est un dispositif public destiné aux familles d'au moins trois enfants, dont un mineur, sans condition de ressources. Elle permet des réductions sur certains billets de train, les transports franciliens et auprès d'enseignes partenaires. **Ce n'est pas la Carte Avantage Adulte SNCF** : les conditions et le calcul des économies sont différents.

## Qui y a droit, même si des enfants sont déjà majeurs ?

Pour une demande familiale classique, il faut compter **au moins trois enfants à charge fiscalement, dont un mineur**. Les parents et les enfants mineurs éligibles disposent chacun de leur carte nominative. Les enfants devenus majeurs peuvent encore être pris en compte pour l'éligibilité lorsqu'ils sont à charge, mais ils ne reçoivent pas de carte.

Les familles recomposées peuvent également en bénéficier selon la garde des enfants et la composition du foyer. Des conditions de nationalité et de résidence ou d'activité régulière en France s'appliquent : consultez les cas prévus par [Service-Public](https://www.service-public.gouv.fr/particuliers/vosdroits/F15292), notamment si un parent est étranger.

Il existe un cas distinct pour les **parents ayant élevé au moins cinq enfants, désormais tous majeurs et plus à charge** : chaque parent éligible peut obtenir une carte valable six ans, donnant notamment droit à une réduction ferroviaire de 30 %.

## Train : quel taux de réduction pour votre famille ?

Sur les trains TGV INOUI, TER et INTERCITÉS concernés, les taux habituels pour les parents et enfants mineurs titulaires d'une carte sont les suivants :

- **3 enfants mineurs** : 30 % ;
- **4 enfants mineurs** : 40 % ;
- **5 enfants mineurs** : 50 % ;
- **6 enfants mineurs ou plus** : 75 %.

**Si la famille a toujours au moins trois enfants à charge, mais seulement un ou deux encore mineurs, le taux est de 30 %.** Il ne faut donc pas conclure automatiquement à la perte de tous les droits au 18e anniversaire du troisième enfant.

La réduction se calcule sur un **tarif ferroviaire de référence** (plein tarif Loisir ou base de seconde classe selon le train), et non nécessairement sur le billet promotionnel le moins cher. La carte peut être utilisée en première ou seconde classe, selon les conditions du transporteur. Avant de payer, comparez le montant final pour les mêmes voyageurs, le même train et la même date. Les règles sur les bagages et les poussettes sont détaillées dans notre guide pour [voyager en train avec des enfants](/articles/voyages/voyager-train-enfants-ete-2026-conseils/).

Pour renseigner la carte sur SNCF Connect, ouvrez **« Qui voyage ? »**, puis **« Cartes et abonnements »**, choisissez **« Famille »** et le taux indiqué sur votre carte, avant de valider le profil. Faites-le pour **chaque voyageur qui dispose de sa propre carte** ; [SNCF Connect détaille cette manipulation](https://www.sncf-connect.com/aide/tarifs-speciaux-militaire-carte-famille-nombreuse-groupe-conge-annuel).

## En Île-de-France : 50 % sur des titres éligibles

La Carte Familles Nombreuses peut également donner droit à des **tickets à moitié prix** sur les réseaux franciliens qui acceptent cette réduction, notamment certains titres Métro-Train-RER et Bus-Tram. Les **dessertes aéroportuaires sont exclues** de cette réduction, et tous les forfaits ne sont pas automatiquement concernés. Vérifiez le titre avant de l'acheter sur la page d'[Île-de-France Mobilités consacrée aux familles nombreuses](https://www.iledefrance-mobilites.fr/tarifs-reduits-familles-nombreuses).

Les réductions des enseignes partenaires sont distinctes : chaque enseigne fixe ses offres et ses conditions. Le taux ferroviaire de votre carte n'est donc pas le pourcentage accordé partout.

## Carte Avantage Famille, Carte Avantage Adulte : quelle différence ?

L'expression **« Carte Avantage Famille »** peut désigner une ancienne offre commerciale de la SNCF, évoquée dans ses [anciennes informations sur les voyages en famille](https://www.sncf-connect.com/fr-be/article/quelle-formule-choisir-pour-votre-famille-80780). Elle ne désigne pas la Carte Familles Nombreuses délivrée via le portail public. Pour les voyages actuels, SNCF Connect présente notamment la **Carte Avantage Adulte**.

La [Carte Avantage Adulte](https://www.sncf-connect.com/catalogue/description/carte-avantage-adulte) coûte **49 € pour un an hors promotion** et s'adresse aux 27-59 ans. Sur les trains éligibles, elle prévoit 30 % pour le titulaire et un accompagnant de plus de 12 ans, ainsi que 60 % pour **jusqu'à trois enfants accompagnants de 4 à 11 ans**, selon les conditions de voyage et de réservation. Les trajets en semaine sans enfant, les allers simples et les TER ne suivent pas tous les mêmes règles.

**Avec un ou deux enfants**, la Carte Familles Nombreuses n'est en principe pas accessible dans le régime familial classique : il faut comparer les billets ordinaires et les éventuelles offres commerciales. **Avec trois enfants ou plus**, n'additionnez pas les taux des deux cartes sur un même billet : calculez le prix total avec chaque formule séparément, en tenant compte des 49 € éventuels de la Carte Avantage Adulte. Notre guide [Carte Avantage Adulte SNCF en famille](/articles/bons-plans/carte-avantage-adulte-sncf-quand-est-elle-interessante-avec-des-enfants/) détaille ses conditions et sa rentabilité. Pour un aller-retour éligible, le [billet congé annuel SNCF](/articles/bons-plans/billet-conge-annuel-sncf-famille-reduction/) est une autre formule à comparer, sans cumul de réductions.

## Comment demander la carte pour 19 € ?

La démarche commence sur le [portail officiel de la Carte Familles Nombreuses](https://www.carte-familles-nombreuses.gouv.fr/home) : testez l'éligibilité avec « Commander vos cartes », créez votre espace et renseignez tous les bénéficiaires. **Les frais de dossier sont de 19 € TTC pour l'ensemble des cartes d'une même commande**, et non par personne.

Si vous êtes allocataire de la Caf ou de la MSA, la récupération sécurisée de vos données via FranceConnect peut éviter une partie des justificatifs ; les photographies d'identité restent nécessaires. Sinon, le portail demande les justificatifs d'identité et de situation familiale adaptés à votre dossier. Relisez soigneusement les noms, dates de naissance et la composition du foyer avant le paiement : certaines erreurs peuvent nécessiter d'annuler puis de recommencer la commande, avec de nouveaux frais.

## Réception, validité et remplacement : ce qu'il faut prévoir

**Après validation du dossier**, les cartes dématérialisées des commandes réalisées sur le portail actuel sont accessibles dans **« Mon compte » puis « Mes cartes »** et utilisables pour les trajets ferroviaires concernés. Les cartes physiques sont ensuite envoyées au domicile ; Service-Public indique un délai de réception pouvant aller jusqu'à **trois semaines après validation**. L'instruction du dossier elle-même peut durer plus longtemps si une pièce manque : ne comptez pas sur une date d'obtention garantie pour un départ imminent.

La carte familiale est normalement **valable trois ans**. Si un enfant déclaré atteint 18 ans pendant cette période, **les cartes de la commande expirent à cette date** : la situation doit être réexaminée et les cartes renouvelées si les droits subsistent. Le renouvellement est une nouvelle commande à **19 €**.

Chaque voyageur doit pouvoir présenter **sa propre carte valide** lors d'un contrôle avec un billet au tarif correspondant, sous peine de régularisation. Une carte dématérialisée peut être conservée accessible hors connexion, mais certains partenaires commerciaux demandent encore la carte physique.

En cas de perte ou de vol, les cartes dématérialisées restent récupérables depuis l'espace personnel. Pour faire remplacer des cartes physiques, signalez la situation via la rubrique « Contact » du compte et prévoyez une **nouvelle commande payante de 19 €**.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(07)/carte-familles-nombreuses-reductions-demarches/index.md

---
title: "Carte Familles Nombreuses: réductions, conditions et demande en ligne"
subtitle: "La FAQ officielle précise les taux ferroviaires, les frais de 19 €, la validité et l’usage des cartes physiques ou dématérialisées"
summary: "Conditions, réductions SNCF, frais, délais et remplacement: les règles actuelles de la Carte Familles Nombreuses."
slug: "carte-familles-nombreuses-reductions-demarches"
status: "published"
publishedAt: "2026-07-18T07:38:55+02:00"
updatedAt: "2026-08-25T22:32:29+02:00"
category: "bons-plans"
readingTime: 3

topic:
  key: "bons-plans|france|carte-familles-nombreuses|2026"
  keywords:
    - "Carte Familles Nombreuses"
    - "réduction train famille"
    - "demande carte en ligne"
    - "famille trois enfants"
    - "tarif SNCF famille"

image:
  src: "/images/articles/2026/07/carte-familles-nombreuses-reductions-demarches.webp"
  alt: "Deux parents et leurs trois enfants avancent avec leurs bagages sur le quai d'une gare"

sources:
  - title: "FAQ de la Carte Familles Nombreuses"
    url: "https://www.carte-familles-nombreuses.gouv.fr/faq"
    accessedAt: "2026-08-25"
  - title: "Demander la Carte Familles Nombreuses"
    url: "https://www.carte-familles-nombreuses.gouv.fr/services/what-is-large-family-card"
    accessedAt: "2026-08-25"
  - title: "Familles nombreuses"
    url: "https://www.sncf-voyageurs.com/fr/voyagez-avec-nous/en-france/tarifs-grandes-lignes/familles-nombreuses/"
    accessedAt: "2026-08-25"
---

La Carte Familles Nombreuses est un dispositif de l’État destiné aux familles ayant au moins trois enfants. Elle ouvre des réductions ferroviaires et des avantages chez des partenaires, sans condition de ressources. Chaque bénéficiaire possède sa propre carte: elle doit être valide et présentée lors d’un contrôle avec un billet au tarif correspondant.

## Qui peut obtenir une carte ?

La carte peut être demandée par les familles comptant au moins trois enfants, dont un mineur. Les parents et les enfants mineurs éligibles reçoivent une carte. Les enfants majeurs peuvent être pris en compte pour déterminer certains droits, mais ne reçoivent pas de carte.

Les familles recomposées peuvent être éligibles selon la garde des enfants et la composition du foyer. Les personnes étrangères résidant ou travaillant régulièrement en France peuvent également déposer une demande, avec les justificatifs prévus par la FAQ officielle.

Lorsque la famille a élevé au moins cinq enfants devenus majeurs, chaque parent peut conserver un droit à une réduction ferroviaire de 30 %. Dans cette situation, la carte est valable six ans.

## Réductions ferroviaires: de 30 à 75 %

Le taux dépend du nombre d’enfants mineurs:

- trois enfants: 30 % ;
- quatre enfants: 40 % ;
- cinq enfants: 50 % ;
- six enfants ou plus: 75 %.

SNCF Voyageurs indique que ces réductions s’appliquent sur le **plein tarif Loisir** des TGV INOUI, TER et INTERCITÉS, pour des déplacements personnels. Elles ne signifient donc pas nécessairement une baisse du même pourcentage par rapport au prix promotionnel affiché le moins cher. Il reste utile de comparer le tarif Familles Nombreuses avec les autres offres disponibles au moment de réserver.

Les règles d’âge, de bagages et de poussette dépendent par ailleurs du train emprunté. Notre guide pour [voyager en train avec des enfants](/articles/voyages/voyager-train-enfants-ete-2026-conseils/) les détaille sans les répéter ici.

Les partenaires commerciaux fixent leurs propres avantages. Vérifiez l’offre et les conditions auprès de l’enseigne avant l’achat: la présence du logo ne garantit pas un taux uniforme.

## Une commande à 19 € pour toute la famille

Les frais de dossier sont de **19 € TTC pour l’ensemble des cartes d’une même commande**. Ils couvrent l’instruction, la fabrication et l’expédition. Ils sont dus à chaque nouvelle commande, y compris pour un renouvellement ou le remplacement de cartes perdues ou volées, et ne sont pas remboursés en cas d’erreur du demandeur.

La demande se fait sur le portail officiel. L’utilisation des données Caf ou MSA peut réduire fortement les justificatifs à fournir: les photos des bénéficiaires restent demandées. Sans cette récupération, la plateforme précise les pièces d’identité et de composition familiale nécessaires.

Certaines données peuvent être corrigées pendant l’instruction. Une erreur qui modifie la composition familiale peut toutefois imposer d’annuler puis de recommencer la commande, avec un nouveau paiement. Relisez donc noms, dates de naissance et composition avant de régler.

## Quand les cartes sont-elles utilisables ?

Dès validation du dossier par IN Groupe, les cartes dématérialisées sont disponibles dans « Mon compte », puis « Mes cartes ». Les cartes physiques sont expédiées **dans les jours qui suivent cette validation**. La FAQ ne donne pas de délai garanti pour l’instruction elle-même, qui peut être prolongée si une pièce manque.

Le format dématérialisé n’existe que pour les cartes commandées sur le portail actuel. Il peut être utilisé immédiatement dans le train, mais certains partenaires commerciaux ne l’acceptent pas encore. Pour un billet SNCF au tarif Familles Nombreuses, voyager sans pouvoir présenter une carte valide expose à une régularisation.

## Validité, majorité d’un enfant et perte

La validité habituelle est de trois ans. Si un enfant devient majeur avant cette échéance, toutes les cartes de la commande expirent à la date de son 18e anniversaire. Il faut ensuite recalculer la situation et renouveler les cartes si la famille reste éligible.

En cas de perte ou de vol, les cartes dématérialisées restent téléchargeables depuis l’espace personnel. Pour recevoir de nouvelles cartes physiques, une nouvelle commande payante est nécessaire. Avant un voyage, contrôlez donc la date inscrite sur chaque carte et conservez une version dématérialisée accessible hors connexion.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/carte-avantage-adulte-sncf-quand-est-elle-interessante-avec-des-enfants/ | Carte Avantage Adulte SNCF: quand est-elle intéressante avec des enfants? | bons-plans
- /articles/bons-plans/billet-conge-annuel-sncf-famille-reduction/ | Billet congé annuel SNCF: comment obtenir 25 % de réduction pour un voyage en famille | bons-plans
- /articles/vie-pratique/train-mobigo-en-famille-quels-billets-choisir-et-comment-preparer-le-trajet/ | TRAIN Mobigo en famille: quels billets choisir et comment préparer le trajet | vie-pratique | Bourgogne-Franche-Comté
- /articles/bons-plans/les-terres-de-natae-les-reductions-famille-a-connaitre-avant-de-reserver/ | Les Terres de Nataé: les réductions famille à connaître avant de réserver | bons-plans | Pont-Scorff, Morbihan, Bretagne
- /articles/voyages/voyager-train-enfants-ete-2026-conseils/ | Voyager en train avec des enfants à l’été 2026: billets, poussette et organisation | voyages
- /articles/bons-plans/chamonix-en-famille-sans-voiture-train-gratuit-et-bus-a-prix-reduit-avec-la-carte-d-hote/ | Chamonix en famille sans voiture: train gratuit et bus à prix réduit avec la carte d’hôte | bons-plans | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/prime-demenagement-caf-2026-conditions-demarches/ | Prime de déménagement 2026: conditions Caf et MSA | bons-plans
- /articles/vie-pratique/sud-des-landes-sans-voiture-en-famille-quel-train-et-quel-bus-prendre/ | Sud des Landes sans voiture en famille: quel train et quel bus prendre ? | vie-pratique | Landes, Nouvelle-Aquitaine
- /articles/bons-plans/coutances-en-famille-a-petit-prix-jardin-des-plantes-cathedrale-et-balade-gratuite/ | Coutances en famille à petit prix: jardin des plantes, cathédrale et balade gratuite | bons-plans | Coutances, Manche, Normandie
- /articles/bons-plans/trois-musees-gratuits-a-avignon-en-famille-lequel-choisir-avec-les-enfants/ | Trois musées gratuits à Avignon en famille: lequel choisir avec les enfants? | bons-plans | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/mazamet-en-famille-passerelle-hautpoul-et-chasse-au-tresor-gratuite/ | Mazamet en famille: passerelle, Hautpoul et chasse au trésor gratuite | bons-plans | Mazamet, Tarn, Occitanie
- /articles/bons-plans/ludotheques-en-deux-sevres-ou-jouer-et-emprunter-des-jeux-en-famille/ | Ludothèques en Deux-Sèvres: où jouer et emprunter des jeux en famille ? | bons-plans | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire
- /articles/bons-plans/la-roche-sur-yon-en-famille-une-journee-gratuite-ou-a-petit-prix-meme-en-hiver/ | La Roche-sur-Yon en famille: une journée gratuite ou à petit prix, même en hiver | bons-plans | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/bons-plans/chateau-d-aubenas-en-famille-gratuites-forfait-et-pass-annuel/ | Château d'Aubenas en famille: gratuités, forfait et pass annuel | bons-plans | Aubenas, Ardèche, Auvergne-Rhône-Alpes
- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/bons-plans/musee-des-beaux-arts-de-draguignan-en-famille-gratuites-et-ateliers/ | Musée des Beaux-Arts de Draguignan en famille: gratuités et ateliers | bons-plans | Draguignan, Var, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/halle-de-la-machine-et-envol-des-pionniers-quels-billets-choisir-en-famille/ | Halle de la Machine et Envol des Pionniers: quels billets choisir en famille ? | bons-plans | Toulouse, Haute-Garonne, Occitanie

### Historique Radar lié

- refresh | /articles/bons-plans/carte-avantage-adulte-sncf-quand-est-elle-interessante-avec-des-enfants/ | 2026-11-28T15:27:45.250Z
- refresh | /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | 2026-12-11T14:06:49.468Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
