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

## Candidat validé de la phase précédente

---
title: "Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite"
subtitle: "Nouveaux espaces 2-6 et 5-10 ans: billets, gratuités et réservation sans erreur"
summary: "Cité des sciences à Paris: espaces 2-6 et 5-10 ans, tarifs réduits, billet combiné, gratuités et conseils de réservation en famille."
slug: cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T10:46:58+02:00
updatedAt: 2026-10-07T15:14:00+02:00
category: sorties
readingTime: 6
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: sorties|paris|cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite|2026
  keywords:
    - Cité des sciences en famille
    - Cité des enfants Paris
image:
  src: /images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite.webp
  alt: La Cité des sciences et de l'industrie à la Villette à Paris
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(08)/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/index.md
  targetSha: 83ca33b8580fc3d46abc624c7e9d90aa05a9e64b
  targetUrl: /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/
  decision: Choisir selon l'âge l'espace 2-6 ou 5-10 ans, puis le billet réellement adapté et ses gratuités, sans confondre Cité des enfants et expositions.
  affiliationPotential: Conserver l'offre GetYourGuide Expositions vérifiée, qui n'inclut pas la Cité des enfants; pour les familles en séjour, examiner l'Adagio Access Paris La Villette référencé sur Booking.com.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-09
    peakEnd: 2026-11-15
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 484
    recentImpressions: 393
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.692
    focusQueries:
      - cité des enfants
      - cité des enfants tarifs
      - billets cite des sciences
      - cite des sciences paris tarifs
      - cité des enfant
sources:
  - title: Cité des sciences - Nouvel espace Cité des enfants 2-6 ans
    url: https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-2-6-ans
  - title: Cité des sciences - Espace Cité des enfants 5-10 ans
    url: https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-5-10-ans
  - title: Cité des sciences - Tarifs, réductions et gratuités
    url: https://www.cite-sciences.fr/fr/infos-pratiques/nos-tarifs
  - title: Cité des sciences - Foire aux questions billetterie
    url: https://www.cite-sciences.fr/fr/infos-pratiques/nos-tarifs/foire-aux-questions-billetterie-en-ligne
  - title: Cité des sciences - Horaires et fermetures
    url: https://www.cite-sciences.fr/fr/infos-pratiques/horaires/
  - title: Cité des sciences - Cité des bébés
    url: https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-bebes
  - title: Cité des sciences - Parking
    url: https://www.cite-sciences.fr/fr/infos-pratiques/services/parking/
  - title: Cité des sciences - Billetterie
    url: https://billetterie.cite-sciences.fr/
  - title: Adagio Access Paris La Villette - Hébergement
    url: https://www.adagio-city.com/fr/hotel-8368-aparthotel-adagio-access-paris-la-villette/index.shtml
---

<!-- article-image-credit -->
*Photo: [Anai171](https://commons.wikimedia.org/wiki/File:Cit%C3%A9_des_Sciences_et_de_l%27Industrie,_La_Villette,_Paris_-_France.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Paris, la [Cité des sciences et de l'industrie](https://www.cite-sciences.fr/) réunit des expositions, un planétarium, le sous-marin Argonaute et deux espaces de jeux scientifiques pour les enfants. Le parcours des **2-6 ans a été entièrement rénové**. Pour une visite en famille, le choix décisif est de réserver le bon espace selon l'âge, puis un billet qui couvre vraiment les activités prévues: les expositions et la Cité des enfants ne sont pas incluses dans le même billet simple.

## Quel billet choisir et combien payer?

**Le billet Expositions** coûte **15 € en plein tarif**, **4 € pour les 2-5 ans** et **12 € de 6 à 25 ans**, sur justificatif pour les réductions. Il couvre les expositions permanentes et temporaires; le planétarium et l'Argonaute sont inclus, avec réservation d'un créneau et sous réserve de disponibilité.

**Le billet Cité des enfants** coûte **15 € en plein tarif** et **12 € de 2 à 25 ans**. Il donne accès, pendant une séance réservée, à l'espace **2-6 ans ou 5-10 ans**, mais **pas aux expositions**. Les réductions pour famille nombreuse, professionnels de l'éducation ou mobilité durable peuvent aussi s'appliquer avec justificatif.

**La formule Cité des enfants + Expositions** coûte **19 € en plein tarif**, **14 € pour les 2-5 ans** et **16 € au tarif mobilité durable**, selon les conditions indiquées par le musée. Elle permet de combiner une séance pour enfants et les expositions dans la même journée, mais ne dispense pas de choisir le créneau de la Cité des enfants. Les tarifs réduits ne sont pas interchangeables d'une formule à l'autre.

**Avant de payer, vérifiez les gratuités.** Le musée annonce notamment l'entrée gratuite, sur justificatif, pour les **demandeurs d'emploi**, les **bénéficiaires de certaines allocations comme le RSA**, les **personnes en situation de handicap et leur accompagnateur**, ainsi que pour les détenteurs de certains pass. Les **moins de 2 ans** peuvent accompagner gratuitement un enfant de la tranche d'âge à la Cité des enfants, sans billet propre. Contrôlez l'éligibilité de chaque visiteur sur la [grille de tarifs du musée](https://www.cite-sciences.fr/fr/infos-pratiques/nos-tarifs) avant de valider le panier.

**Pour des expositions seules**, [GetYourGuide propose une entrée à la Cité des sciences](https://www.getyourguide.com/fr-fr/cite-des-sciences-et-de-l-industrie-l3402/paris-billet-d-entree-au-musee-de-la-cite-des-sciences-et-de-l-industrie-t351896/) avec planétarium et Argonaute selon disponibilité. L'offre annonce une **annulation gratuite jusqu'à 24 heures avant**. **Attention: la Cité des enfants n'est pas incluse** dans ce billet, qui ne constitue pas un substitut à la formule combinée. Vérifiez aussi l'offre par âge: GetYourGuide indique que les billets Expositions pour les 2-5 ans sont à prendre sur place.

Pour réserver **la Cité des enfants seule ou avec les expositions**, choisissez l'espace et l'horaire sur la [billetterie du musée](https://billetterie.cite-sciences.fr/). Les billets directs sont généralement **ni échangeables ni remboursables**; vérifiez bien la date et la formule. La réservation en ligne est fortement recommandée, surtout les week-ends et pendant les vacances.

## Cité des enfants: quel espace choisir à 2, 5 ou 10 ans?

**De 2 à 6 ans**, l'espace rénové propose cinq univers: **Dans la forêt** pour observer le vivant, **La Tribu élastique** pour bouger et explorer les sens, **L'atelier des Brikabrak** pour inventer et fabriquer, **Tous au chantier !** pour construire ensemble et **Entre air et eau** pour expérimenter avec des pompes, barrages et souffleries. Un coin calme et un petit théâtre complètent la visite. Des éclaboussures sont possibles dans l'espace eau: prévoyez un vêtement de rechange. Retrouvez les détails sur la [page de l'espace 2-6 ans](https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-2-6-ans).

**De 5 à 10 ans**, l'autre espace privilégie les manipulations et les défis dans **Dessus dessous** (biodiversité), **Jeux d'eau** (phénomènes physiques), **Fête foraine** (logique et coopération), **Atelier débrouille** (mécanique et essais) et **Maison Bizarre** (observation et imagination). Des activités de médiation scientifique complètent le parcours. La [présentation des 5-10 ans](https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-5-10-ans) aide à comparer les expériences.

**À 5 ans**, les deux espaces sont possibles. Un enfant qui aime les jeux sensoriels et les parcours moteurs appréciera souvent les 2-6 ans; un enfant prêt pour des manipulations plus complexes pourra préférer les 5-10 ans. Choisissez un seul créneau adapté plutôt que de présumer que les deux visites sont comprises dans le même billet.

Chaque séance dure **1 h 30**, avec sortie à l'horaire prévu. **Arrivez 15 minutes en avance**: les enfants et les adultes accompagnateurs doivent avoir chacun leur billet, sauf le bébé de moins de 2 ans accompagnant un enfant de la tranche d'âge. Un frère ou une sœur hors de cette tranche peut entrer en accompagnement, avec son propre billet. Les adultes sans enfant ne peuvent pas accéder seuls à la Cité des enfants. Les séances ne commencent pas toujours à la même heure dans les espaces 2-6 et 5-10 ans: consultez les [horaires de la Cité](https://www.cite-sciences.fr/fr/infos-pratiques/horaires/) avant de choisir.

## Combien de temps prévoir sur place?

<!-- article-image-body:01 -->

![Le sous-marin Argonaute exposé à la Cité des sciences à Paris](/images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite-body-01.webp)

*Photo: [ludovic from Guissény. (Bretagne, Finistère), France](https://commons.wikimedia.org/wiki/File:Argonaute_S636,_9_March_2011.jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour une famille qui combine une séance à la Cité des enfants et les expositions, prévoyez au minimum une demi-journée confortable. Une journée complète devient pertinente si vous ajoutez le planétarium, une pause déjeuner et plusieurs espaces d'exposition.

Le planétarium est compris dans le billet Expositions, mais il est conseillé de réserver une séance lorsque la réservation est ouverte. Les enfants de moins de 2 ans n'y sont pas admis.

L'Argonaute est également proposé sans supplément avec le billet Expositions, sur réservation et dans la limite des places disponibles. La visite du sous-marin dure environ 15 minutes; elle est interdite aux moins de 2 ans et inaccessible aux personnes à mobilité réduite. **Attention aux fermetures saisonnières:** le musée annonce une fermeture de l'Argonaute **en janvier et en septembre**. Vérifiez les créneaux avant de construire la journée autour de cette visite.

## Poussette, bébé et pause déjeuner

La Cité recommande de déposer les poussettes au vestiaire pour éviter d'encombrer les espaces. Des parkings à poussettes sont aussi disponibles dans les niveaux d'exposition.

Si votre sortie concerne surtout un bébé, **la Cité des bébés est un espace distinct** des deux Cités des enfants. Elle accueille les enfants de la naissance à **23 mois**, ou jusqu'à **36 mois en situation de handicap**. L'enfant entre gratuitement; le premier accompagnateur paie **4,50 €** et le second **2 €**, avec deux adultes maximum par bébé. La Cité annonce des créneaux de **9 h 30 à 12 h** et de **14 h 30 à 17 h 30** du mardi au dimanche. Les matinées se réservent en ligne à partir de sept jours avant la séance; l'après-midi se fait sans réservation préalable, avec achat sur place à partir de 14 h, sous réserve de capacité. Vérifiez les modalités sur la [page de la Cité des bébés](https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-bebes).

Pour déjeuner, la Cité dispose d'un espace pique-nique couvert et de solutions de restauration sur place. C'est pratique pour une journée longue: vous pouvez prévoir votre propre repas sans devoir organiser une sortie du bâtiment au milieu du programme.

## Venir à la Cité des sciences

La Cité se trouve au **30 avenue Corentin-Cariou, 75019 Paris**. Elle ouvre de **9 h 15 à 18 h du mardi au samedi** et jusqu'à **19 h le dimanche**, avec fermeture les **lundis, 1er janvier, 1er mai et 25 décembre**. Les expositions ouvrent normalement à **10 h**, tandis que les séances de la Cité des enfants ont leurs propres horaires.

Le moyen le plus simple en transports en commun est la ligne 7 du métro, station Porte de la Villette. Le tram T3b et plusieurs lignes de bus desservent également le secteur. Depuis le tram et les arrêts de bus de Porte de la Villette, une rampe d'accès permet de rejoindre directement la Cité.

Si la Cité des sciences s'inscrit dans un séjour de plusieurs jours, notre guide [Transports à Paris avec des enfants: quel titre choisir pour payer juste?](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/) aide à comparer tickets à l'unité, Navigo Jour, Navigo Semaine et Paris Visite selon votre programme.

Si vous venez en voiture, le parking payant de la Cité compte **1 400 places** et est accessible par le quai de la Charente et le boulevard Macdonald. Les tarifs affichés sont de **4,80 € pour 1 h**, **14,40 € pour 3 h** et **22,40 € pour 5 h**. Pour les visiteurs à vélo ou à trottinette, le musée propose un **tarif d'entrée réduit « mobilité durable »** sous conditions, notamment le dépôt d'un casque au vestiaire.

## Organiser la journée selon l'âge

Avec des enfants de 2 à 10 ans, commencez par **réserver la séance de la Cité des enfants**, puis ajoutez les expositions avant ou après selon le créneau. Le planétarium et l'Argonaute demandent aussi une réservation: ne comptez pas pouvoir les enchaîner librement, surtout avec une pause déjeuner. Pour la Cité des enfants plus une sélection d'expositions, prévoyez au moins une demi-journée; avec plusieurs espaces, une journée est plus confortable.

Pour les enfants plus grands, **le billet Expositions seul** peut suffire: choisissez les expositions interactives, une séance de planétarium adaptée à leur âge et l'Argonaute s'il est ouvert. Inutile de payer une formule Cité des enfants si personne ne souhaite la visiter.

## Dormir près du musée pour un séjour en famille

Si votre visite s'inscrit dans un séjour à Paris, [l'Aparthotel Adagio Access Paris La Villette sur Booking.com](https://www.booking.com/hotel/fr/citea-la-villette.fr.html) se situe **28 bis avenue Corentin-Cariou**, à proximité de la Cité des sciences. L'établissement annonce des studios pour deux ou trois personnes et des appartements pour quatre, avec cuisine équipée. Vérifiez la **catégorie de logement réellement disponible**, les couchages et le prix total aux dates choisies avant de réserver. **L'établissement indique ne pas être adapté aux personnes à mobilité réduite**: si l'accessibilité est indispensable, choisissez une autre option adaptée.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(08)/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/index.md

---
title: "Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite"
subtitle: Comment choisir le bon billet, réserver les espaces enfants et organiser une journée à la Villette
summary: "Cité des sciences à Paris en famille: quel billet choisir pour les expositions ou la Cité des enfants 2-6 ans et 5-10 ans? Tarifs, réservation et visite."
slug: cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T10:46:58+02:00
updatedAt: 2026-10-07T15:14:00+02:00
category: sorties
readingTime: 6
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: sorties|paris|cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite|2026
  keywords:
    - Cité des sciences en famille
    - Cité des enfants Paris
image:
  src: "/images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite.webp"
  alt: "La Cité des sciences et de l'industrie à la Villette à Paris"
affiliate:
  enabled: true
  type: travel
  destination: Paris
---
<!-- article-image-credit -->
*Photo: [Anai171](https://commons.wikimedia.org/wiki/File:Cit%C3%A9_des_Sciences_et_de_l%27Industrie,_La_Villette,_Paris_-_France.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

La [Cité des sciences et de l'industrie](https://www.cite-sciences.fr/) est une valeur sûre pour une sortie en famille à Paris, surtout lorsqu'il faut occuper des enfants plusieurs heures sans dépendre de la météo. Entre les expositions, le planétarium, le sous-marin Argonaute et les deux espaces de la Cité des enfants, la vraie difficulté n'est pas de trouver quoi faire, mais de choisir le bon billet et le bon rythme pour l'âge des enfants.

## Quel billet choisir avec des enfants?

Le billet Expositions coûte 15 € en plein tarif. Il donne accès aux expositions permanentes et temporaires et permet aussi de réserver, dans la limite des places disponibles, une séance de planétarium et une visite de l'Argonaute. Pour ce billet, le tarif est de 4 € pour les enfants de 2 à 5 ans et de 12 € de 6 à 25 ans, sur présentation du justificatif demandé.

Pour les enfants de 2 à 6 ans ou de 5 à 10 ans, le billet Cité des enfants coûte également 15 € en plein tarif. Le tarif réduit est de 12 € pour les 2-25 ans, les détenteurs d'une carte familles nombreuses, certains professionnels de l'éducation et les visiteurs utilisant la mobilité durable selon les conditions du musée.

Si vous voulez combiner la Cité des enfants et les expositions dans la même journée, la formule complète coûte 19 € en plein tarif. Pour une première visite avec un enfant dans la tranche d'âge concernée, c'est souvent le choix le plus cohérent: vous réservez un créneau de 1h30 à la Cité des enfants puis vous gardez du temps pour les expositions.

Pour le billet Expositions, [GetYourGuide propose une entrée à la Cité des sciences](https://www.getyourguide.com/fr-fr/cite-des-sciences-et-de-l-industrie-l3402/paris-billet-d-entree-au-musee-de-la-cite-des-sciences-et-de-l-industrie-t351896/) donnant accès aux expositions permanentes et temporaires, au planétarium et à l'Argonaute selon les disponibilités. Cette offre annonce une annulation gratuite jusqu'à 24 heures avant. La Cité des enfants n'est pas incluse dans ce billet.

Si votre priorité est précisément la Cité des enfants, passez par la [billetterie officielle de la Cité des sciences](https://billetterie.cite-sciences.fr/), qui permet de choisir l'espace 2-6 ans ou 5-10 ans et le créneau correspondant.

## Cité des enfants 2-6 ans ou 5-10 ans: comment ça fonctionne?

Les deux espaces fonctionnent par séances de 1h30 et la réservation en ligne est fortement recommandée. Les horaires et le nombre de séances varient selon la date: vérifiez l'agenda de la Cité au moment de réserver plutôt que de réutiliser un ancien planning.

Avec un enfant de 4 ou 5 ans, regardez surtout quel univers correspond le mieux à sa maturité. Les tranches se chevauchent volontairement autour de 5 ans, ce qui permet de choisir l'espace le plus adapté plutôt que de suivre uniquement l'âge administratif.

Pour les vacances du 17 octobre au 1er novembre, la Cité propose aussi une programmation spécifique. Notre guide [Vacances de la Toussaint 2026 à la Cité des sciences: quels ateliers choisir selon l'âge?](/articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/) regroupe notamment les ateliers numériques gratuits et les âges à vérifier avant de vous déplacer.

## Combien de temps prévoir sur place?

<!-- article-image-body:01 -->

![Le sous-marin Argonaute exposé à la Cité des sciences à Paris](/images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite-body-01.webp)

*Photo: [ludovic from Guissény. (Bretagne, Finistère), France](https://commons.wikimedia.org/wiki/File:Argonaute_S636,_9_March_2011.jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour une famille qui combine une séance à la Cité des enfants et les expositions, prévoyez au minimum une demi-journée confortable. Une journée complète devient pertinente si vous ajoutez le planétarium, une pause déjeuner et plusieurs espaces d'exposition.

Le planétarium est compris dans le billet Expositions, mais il est conseillé de réserver une séance lorsque la réservation est ouverte. Les enfants de moins de 2 ans n'y sont pas admis.

L'Argonaute est également proposé sans supplément avec certains billets, sur réservation et dans la limite des places disponibles. La visite du sous-marin dure environ 15 minutes. Il est interdit aux enfants de moins de 2 ans et n'est pas accessible aux personnes à mobilité réduite.

## Poussette, bébé et pause déjeuner

La Cité recommande de déposer les poussettes au vestiaire pour éviter d'encombrer les espaces. Des parkings à poussettes sont aussi disponibles dans les niveaux d'exposition.

Avec un bébé, la Cité des bébés accueille les enfants de la naissance à 23 mois, ou jusqu'à 36 mois pour les enfants en situation de handicap. L'enfant entre gratuitement; le premier accompagnateur paie 4,50 € et le second 2 €, avec deux accompagnateurs maximum par enfant. La page dédiée affiche actuellement deux créneaux du mardi au dimanche, de 9h30 à 12h et de 14h30 à 17h30. Les séances du matin sont proposées à la réservation en ligne sept jours avant, tandis que l'après-midi se fait sans réservation préalable avec achat sur place à partir de 14h.

Pour déjeuner, la Cité dispose d'un espace pique-nique couvert et de solutions de restauration sur place. C'est pratique pour une journée longue: vous pouvez prévoir votre propre repas sans devoir organiser une sortie du bâtiment au milieu du programme.

## Venir à la Cité des sciences

La Cité se trouve au 30 avenue Corentin-Cariou, dans le 19e arrondissement de Paris. Elle est ouverte de 9h15 à 18h du mardi au samedi et jusqu'à 19h le dimanche, avec fermeture le lundi.

Le moyen le plus simple en transports en commun est la ligne 7 du métro, station Porte de la Villette. Le tram T3b et plusieurs lignes de bus desservent également le secteur. Depuis le tram et les arrêts de bus de Porte de la Villette, une rampe d'accès permet de rejoindre directement la Cité.

Si la Cité des sciences s'inscrit dans un séjour de plusieurs jours, notre guide [Transports à Paris avec des enfants: quel titre choisir pour payer juste?](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/) aide à comparer tickets à l'unité, Navigo Jour, Navigo Semaine et Paris Visite selon votre programme.

Si vous venez en voiture, le parking payant de la Cité compte 1 400 places et est accessible par le quai de la Charente et le boulevard Macdonald. Les tarifs actuellement affichés sont de 4,80 € pour 1 heure, 14,40 € pour 3 heures et 22,40 € pour 5 heures. Le musée applique aussi un tarif réduit lié à la mobilité durable pour certains visiteurs venant à vélo ou en trottinette, sur présentation du justificatif demandé.

## Une organisation simple selon l'âge

Avec un enfant de 2 à 6 ans, réservez d'abord votre séance à la Cité des enfants puis placez les expositions avant ou après selon l'horaire obtenu. Avec un enfant de 5 à 10 ans, la logique est la même, mais vous pouvez plus facilement ajouter le planétarium si le programme du jour correspond à son âge.

Avec des enfants plus grands, le billet Expositions seul peut suffire. Le planétarium, les expositions interactives et l'Argonaute permettent alors de construire une visite sans passer par la Cité des enfants.

## À retenir avant de réserver

- La Cité est ouverte du mardi au dimanche et fermée le lundi.
- Le billet Expositions coûte 15 € en plein tarif, 4 € de 2 à 5 ans et 12 € de 6 à 25 ans.
- Le billet Cité des enfants coûte 15 € en plein tarif.
- La formule Expositions + Cité des enfants coûte 19 € en plein tarif.
- Les espaces 2-6 ans et 5-10 ans fonctionnent par séances de 1h30.
- Les horaires des séances de la Cité des enfants doivent être vérifiés pour la date choisie.
- La réservation de la Cité des enfants est fortement recommandée.
- Le planétarium est interdit aux moins de 2 ans.
- L'Argonaute est interdit aux moins de 2 ans.
- Les poussettes peuvent être déposées au vestiaire ou dans les parkings prévus dans les espaces.
- Adresse: 30 avenue Corentin-Cariou, 75019 Paris.

Pour une famille, le meilleur réflexe est de choisir d'abord le créneau de la Cité des enfants lorsqu'il est nécessaire, puis de construire le reste de la journée autour de cette réservation plutôt que l'inverse.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/stages-de-science-a-la-cite-des-sciences-pendant-la-toussaint-2026-lequel-choisir-selon-l-age/ | Stages de science à la Cité des sciences à la Toussaint 2026: durées, âges et tarifs | activites | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | Rencontres du ciel et de l’espace 2026 à Paris: ateliers, âges et billets en famille | evenements | Paris, Paris, Île-de-France
- /articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/ | Vacances de la Toussaint 2026 à la Cité des sciences: les ateliers numériques gratuits avec des enfants | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | Soirée jeux gratuite à Paris le 21 novembre 2026: jeux vidéo et jeux de société en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | Atelier Calder à Paris le 14 novembre 2026: fabriquer un mobile dès 5 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique

### Historique Radar lié

- opportunity | /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | 2026-11-05T16:36:05.180Z
- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | 2026-11-04T05:34:42.508Z
- opportunity | /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | 2026-11-05T19:28:08.723Z
- opportunity | /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | 2026-11-06T06:35:41.183Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
