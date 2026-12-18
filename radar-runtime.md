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
title: "Carte Familles Nombreuses: réductions, conditions et demande en ligne"
subtitle: La FAQ officielle précise les taux ferroviaires, les frais de 19 €, la validité et l’usage des cartes physiques ou dématérialisées
summary: "Conditions, réductions SNCF, frais, délais et remplacement: les règles actuelles de la Carte Familles Nombreuses."
slug: carte-familles-nombreuses-reductions-demarches
status: published
publishedAt: 2026-07-18T07:38:55+02:00
updatedAt: 2026-08-25T22:32:29+02:00
category: bons-plans
readingTime: 3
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
  - title: FAQ de la Carte Familles Nombreuses
    url: https://www.carte-familles-nombreuses.gouv.fr/faq
    accessedAt: 2026-08-25
  - title: Demander la Carte Familles Nombreuses
    url: https://www.carte-familles-nombreuses.gouv.fr/services/what-is-large-family-card
    accessedAt: 2026-08-25
  - title: Familles nombreuses
    url: https://www.sncf-voyageurs.com/fr/voyagez-avec-nous/en-france/tarifs-grandes-lignes/familles-nombreuses/
    accessedAt: 2026-08-25
radar:
  schemaVersion: 1
  phase: 1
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
---

## Mission retenue
Améliorer l'article existant sur la Carte Familles Nombreuses pour lever la confusion entre ce dispositif public, l'ancienne appellation « Carte Avantage Famille » et la Carte Avantage Adulte SNCF actuellement commercialisée. Conserver son rôle de guide pratique pour demander et utiliser la carte.

## Pourquoi cette mission
Refresh prioritaire signalé en perte de classement sur une recherche ambiguë concernant les avantages familiaux. La cause de la baisse de visibilité n'est pas prouvée, mais l'article ne répond pas directement à la question « quelle carte pour ma famille ? ». Il manque aussi deux précisions utiles indépendamment du SEO: le taux lorsqu'il ne reste qu'un ou deux enfants mineurs et la réduction francilienne sous conditions.

## Décision du lecteur
Comprendre son éligibilité selon la composition actuelle du foyer, choisir le bon tarif pour un trajet concret, estimer l'intérêt réel face aux autres billets et accéder à la démarche officielle sans confondre les cartes.

## Faits à traiter
- Clarifier trois enfants au minimum dont au moins un mineur; distinguer trois, quatre, cinq ou six enfants mineurs (30/40/50/75 %), le maintien à 30 % avec un ou deux mineurs parmi au moins trois enfants, et le cas des parents ayant élevé au moins cinq enfants désormais majeurs.
- Expliquer brièvement que les taux SNCF portent sur un tarif de référence, pas nécessairement sur le billet le moins cher. Vérifier la réduction de 50 % sur le réseau francilien/RATP et ses conditions; indiquer comment sélectionner le tarif « Famille » lors de la réservation.
- Distinguer l'ancienne « Carte Avantage Famille » de la Carte Avantage Adulte (27-59 ans, 49 € hors promotions, avantages des enfants accompagnants de 4 à 11 ans sous conditions); comparer le prix total des mêmes trains sans prétendre au cumul de réductions. Renvoyer au guide Avantage existant pour le détail.
- Préserver les données utiles déjà présentes: 19 € par commande familiale, justificatifs et photos, cartes individuelles, formats physique/dématérialisé, contrôle, délai non garanti, validité et expiration à la majorité d'un enfant, renouvellement et perte. Rendre visible l'accès au portail officiel sans inventer de délai ni de tarif promotionnel.

## Sources de départ
- Service-Public, Carte familles nombreuses: https://www.service-public.gouv.fr/particuliers/vosdroits/F15292
- Portail officiel, FAQ et demande: https://www.carte-familles-nombreuses.gouv.fr/faq
- SNCF Voyageurs, Familles nombreuses: https://www.sncf-voyageurs.com/fr/voyagez-avec-nous/en-france/tarifs-grandes-lignes/familles-nombreuses/
- SNCF Connect, Carte Avantage Adulte: https://www.sncf-connect.com/catalogue/description/carte-avantage-adulte

## Affiliation
Aucune offre partenaire naturelle vérifiée pour cette démarche ou le choix du tarif ferroviaire; ne pas ajouter d'hébergement ni de lien commercial artificiel.

## Continuations internes
- Lier le guide existant « Carte Avantage Adulte SNCF » pour le calcul de rentabilité, les voyageurs accompagnants et les conditions de trajet, sans reproduire tout son contenu.
- Conserver le renvoi au guide « Billet congé annuel SNCF » comme option distincte pour un aller-retour éligible.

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
