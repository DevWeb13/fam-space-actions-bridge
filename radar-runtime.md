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
title: "Séraphine Louis à Metz: découvrir l’exposition avec les enfants"
subtitle: Des peintures végétales fantastiques, un livret jeune public et trois idées pour regarder les tableaux en famille.
summary: Au Centre Pompidou-Metz, les peintures de Séraphine Louis invitent à observer et imaginer. Livret, billets et repères pratiques pour venir avec les enfants.
slug: seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants
status: published
publishedAt: 2026-11-23T20:35:05+01:00
updatedAt: null
eventEndsAt: 2027-04-12
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Metz
  department: Moselle
  region: Grand Est
topic:
  key: evenements|metz|seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants|2026
  keywords:
    - Séraphine Louis à Metz
    - exposition avec les enfants
    - Centre Pompidou-Metz en famille
image:
  src: /images/articles/2026/11/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants.webp
  alt: Peinture Bouquet de fruits réalisée par Séraphine Louis en 1920, avec des motifs végétaux colorés
sources:
  - title: Séraphine Louis. De Senlis et sans rivale
    url: https://www.centrepompidou-metz.fr/fr/programmation/expositions/seraphine-louis
  - title: Guide officiel de l’exposition Séraphine Louis
    url: https://api.centrepompidou-metz.fr/files/970ba3f0/guide_expo_fr_seraphinelouisweb.pdf
  - title: Livret jeune public de l’exposition Séraphine Louis
    url: https://api.centrepompidou-metz.fr/files/f40aa2ed/guide_jp_seraphinelouis_web_1.pdf
  - title: Les offres du Centre Pompidou-Metz en famille
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/vous-etes/en-famille
  - title: Billetterie officielle des expositions
    url: https://billetterie.centrepompidou-metz.fr/selection/timeslotpass?productId=10229596831659
  - title: Tarifs, gratuités et offres
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/tarifs-offres
  - title: Horaires, accès et services
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/horaires-acces
  - title: "Residhome Metz Lorraine: présentation de la résidence"
    url: https://www.residhome.com/residence-hoteliere-aparthotel-metz-154.html
affiliate:
  enabled: true
  type: travel
  destination: Metz
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/index.md
  targetSha: 8d1efeedc6f55b1237136aadacdde95ddcdb8eef
  targetUrl: /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/
  decision: Choisir entre visite libre avec livret, médiation incluse et animation jeune public adaptée à l'âge; savoir ce qui est compris dans le billet et prévoir le budget familial sans payer une option inutile.
  affiliationPotential: Conserver le billet d'entrée Tiqets vérifié pour toutes les expositions en cours, dont Séraphine Louis jusqu'au 12 avril 2027, sans y attribuer les ateliers ni les tarifs réduits du musée; conserver l'appartement quatre personnes du Residhome Metz Lorraine sur Expedia, sans annoncer de disponibilité ou de prix non vérifiés.
  gsc:
    retrievedAt: 2026-12-10T06:11:22.881Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Visibilité récente : 29 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-26
    peakEnd: 2026-11-28
    recentStart: 2026-12-05
    recentEnd: 2026-12-07
    peakImpressions: 29
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - exposition seraphine metz
      - expo seraphine metz
      - séraphine de senlis
---

À Metz, en Moselle, les feuilles deviennent plumes et les fleurs semblent ouvrir des yeux. **Du 31 octobre 2026 au 12 avril 2027**, le Centre Pompidou-Metz présente « Séraphine Louis. De Senlis et sans rivale »: plus de 90 œuvres réunies en Galerie 2, dans un univers végétal qui se prête aux jeux d’observation avec les enfants.

Pas besoin de connaître l’histoire de l’art pour commencer la visite. Une forme familière, une couleur éclatante ou un détail étrange suffisent à entrer dans ces peintures, puis à comparer ce que chacun y voit.

## Trois façons d’explorer les tableaux en famille

<!-- article-image-body:01 -->

![L’Arbre de vie de Séraphine Louis, peint en 1928, avec ses nombreux motifs de feuilles](/images/articles/2026/11/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants-body-01.webp)

*Photo: [Jean-Pierre Dalbéra from Paris, France](https://commons.wikimedia.org/wiki/File:S%C3%A9raphine_de_Senlis_au_Mus%C3%A9e_Maillol_(2954856361).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Séraphine Louis (1864-1942), aussi appelée Séraphine de Senlis, a travaillé comme domestique et commencé à peindre vers 47 ans. Sans formation académique, elle a inventé une peinture où les plantes se transforment, occupent toute la toile et semblent animées d’une vie propre.

Voici trois propositions Fam Space à essayer devant les œuvres qui vous attirent:

- **Changer de distance.** Devant une grande toile, regardez d’abord l’ensemble, puis rapprochez-vous en respectant la distance de sécurité. Chacun choisit un détail qu’il n’avait pas remarqué de loin et aide les autres à le retrouver.
- **Chercher une forme à double identité.** Une feuille évoque-t-elle une plume, une fleur ressemble-t-elle à un œil? Demandez à l’enfant ce qui lui donne cette impression. Deux réponses différentes peuvent nourrir la discussion.
- **Suivre un motif et une couleur.** Repérez une forme répétée, puis cherchez ce qui varie. La couleur qui attire votre regard apparaît-elle toujours sur le même fond? Un adolescent pourra comparer cet effet dans deux tableaux.

Pour organiser une première découverte, nous suggérons de prévoir **40 minutes à une heure pour cette exposition**. Avec un jeune enfant, quelques œuvres peuvent suffire; si la curiosité s’installe, prolongez.

## Visite libre, visite guidée ou animation selon l’âge

Le Centre propose un [livret jeune public consacré à Séraphine Louis, à télécharger en PDF](https://api.centrepompidou-metz.fr/files/f40aa2ed/guide_jp_seraphinelouis_web_1.pdf). Les livrets jeune public sont également annoncés comme disponibles en galerie. Ils accompagnent la visite libre avec un adulte, sans inscription à un atelier.

Le billet d’entrée comprend aussi quatre visites guidées par jour, à **11 h, 14 h, 15 h et 16 h**. Demandez quel sujet est proposé avant de choisir votre créneau: ces visites peuvent porter sur une autre exposition ou sur l’architecture du musée.

Pour une médiation spécialement adaptée aux enfants, le [programme familial du Centre](https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/vous-etes/en-famille) propose plusieurs formules:

- **De 18 mois à 3 ans:** les visites Doudou durent 45 minutes et coûtent 5 € par participant, en complément de l’entrée. Parent et enfant doivent chacun avoir un billet pour l’animation; les places sont limitées. Vérifiez le thème et les séances proposées: cette formule n’est pas nécessairement consacrée à Séraphine.
- **De 5 à 9 ans:** les visites en famille à 5 € par participant permettent de découvrir les œuvres avec un médiateur.
- **De 5 à 10 ans:** les ateliers à 7 € par participant privilégient la création.

Ces animations se réservent séparément. Si votre priorité est de découvrir les peintures de Séraphine ensemble, la visite libre avec le livret reste le choix le plus souple.

## Quel billet prendre en famille?

Le plein tarif est de **7 €, 10 € ou 14 € selon les espaces ouverts**, avec accès à toutes les expositions présentées le jour choisi. **Les moins de 26 ans entrent gratuitement**, sur présentation d’un justificatif.

Avant de payer les entrées adultes, deux offres du musée méritent d’être regardées:

- Le **tarif Tribu** prévoit une réduction sur deux billets adultes pour les visiteurs accompagnés de leurs enfants, neveux ou filleuls.
- Le **week-end**, l’entrée revient à **7 € sur présentation d’un titre TER du jour**, pour un trajet au départ d’une gare du Grand Est.

Pour deux adultes et deux enfants de moins de 26 ans, comptez donc entre 14 et 28 € pour les entrées seules, avant réductions et animations supplémentaires.

Pour les adultes qui ne bénéficient pas d’une gratuité ou d’une réduction, vous pouvez [réserver l’entrée au Centre Pompidou-Metz sur Tiqets](https://www.tiqets.com/fr/activites-attractions-metz-c66814/billets-pour-centre-pompidou-metz-p975368/). L’offre donne accès à toutes les expositions en cours, dont Séraphine Louis pendant ses dates de présentation. Les ateliers et événements restent séparés. Vérifiez le prix final et la date avant de payer: le billet présenté n’est ni remboursable ni reprogrammable.

## Venir et choisir son horaire

Le Centre se trouve **1, parvis des Droits de l’Homme**. En train, choisissez la gare **Metz-Ville**: Lorraine TGV est située à 29 kilomètres de Metz. Les lignes **METTIS A et B** desservent la station Centre Pompidou-Metz. En voiture, un parking souterrain est accessible par l’avenue François-Mitterrand.

Le musée est **fermé le mardi**. Ses horaires habituels sont les suivants:

- **Du 1er novembre au 31 mars**, de 10 h à 18 h les jours d’ouverture.
- **Du 1er avril au 31 octobre**, de 10 h à 18 h le lundi, mercredi et jeudi, et de 10 h à 19 h du vendredi au dimanche.

La dernière entrée dans les expositions se fait **30 minutes avant la fermeture**.

Avec un tout-petit, retenez deux informations pratiques: des **tables à langer** sont disponibles dans les toilettes du Forum, et les **porte-bébés dorsaux doivent être déposés au vestiaire**.

## Dormir près de la gare pour prolonger la sortie

Si vous venez passer le week-end à Metz, le [Residhome Metz Lorraine sur Expedia](https://www.expedia.fr/Metz-Hotel-Residhome-Metz-Lorraine.h1690610.Description-Hotel) propose notamment un appartement pour quatre personnes avec cuisine équipée, près de la gare. C’est une option pour préparer un repas et faire une pause entre deux sorties. Choisissez bien l’appartement, plutôt que le studio prévu pour deux, et vérifiez les disponibilités ainsi que les conditions d’annulation à vos dates.

Pendant les fêtes, vous pouvez associer la visite à une promenade dans les marchés et au Sentier des Lanternes grâce à notre [guide de Noël à Metz en famille](/articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/).

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/index.md

---
title: "Séraphine Louis à Metz: découvrir l’exposition avec les enfants"
subtitle: Des peintures végétales fantastiques, un livret jeune public et trois idées pour regarder les tableaux en famille.
summary: Au Centre Pompidou-Metz, les peintures de Séraphine Louis invitent à observer et imaginer. Livret, billets et repères pratiques pour venir avec les enfants.
slug: seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants
status: published
publishedAt: 2026-11-23T20:35:05+01:00
updatedAt: null
eventEndsAt: 2027-04-12
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: Metz
  department: Moselle
  region: Grand Est
topic:
  key: evenements|metz|seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants|2026
  keywords:
    - Séraphine Louis à Metz
    - exposition avec les enfants
    - Centre Pompidou-Metz en famille
image:
  src: "/images/articles/2026/11/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants.webp"
  alt: "Peinture Bouquet de fruits réalisée par Séraphine Louis en 1920, avec des motifs végétaux colorés"
sources:
  - title: Séraphine Louis. De Senlis et sans rivale
    url: https://www.centrepompidou-metz.fr/fr/programmation/expositions/seraphine-louis
  - title: Guide officiel de l’exposition Séraphine Louis
    url: https://api.centrepompidou-metz.fr/files/970ba3f0/guide_expo_fr_seraphinelouisweb.pdf
  - title: Livret jeune public de l’exposition Séraphine Louis
    url: https://api.centrepompidou-metz.fr/files/f40aa2ed/guide_jp_seraphinelouis_web_1.pdf
  - title: Les offres du Centre Pompidou-Metz en famille
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/vous-etes/en-famille
  - title: Billetterie officielle des expositions
    url: https://billetterie.centrepompidou-metz.fr/selection/timeslotpass?productId=10229596831659
  - title: Tarifs, gratuités et offres
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/tarifs-offres
  - title: Horaires, accès et services
    url: https://www.centrepompidou-metz.fr/fr/preparer-ma-visite/horaires-acces
  - title: "Residhome Metz Lorraine: présentation de la résidence"
    url: https://www.residhome.com/residence-hoteliere-aparthotel-metz-154.html
affiliate:
  enabled: true
  type: travel
  destination: Metz
---

À Metz, en Moselle, les feuilles deviennent plumes et les fleurs semblent ouvrir des yeux. **Du 31 octobre 2026 au 12 avril 2027**, le Centre Pompidou-Metz présente « Séraphine Louis. De Senlis et sans rivale »: plus de 90 œuvres réunies en Galerie 2, dans un univers végétal qui se prête aux jeux d’observation avec les enfants.

Pas besoin de connaître l’histoire de l’art pour commencer la visite. Une forme familière, une couleur éclatante ou un détail étrange suffisent à entrer dans ces peintures, puis à comparer ce que chacun y voit.

## Trois façons d’explorer les tableaux en famille

<!-- article-image-body:01 -->

![L’Arbre de vie de Séraphine Louis, peint en 1928, avec ses nombreux motifs de feuilles](/images/articles/2026/11/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants-body-01.webp)

*Photo: [Jean-Pierre Dalbéra from Paris, France](https://commons.wikimedia.org/wiki/File:S%C3%A9raphine_de_Senlis_au_Mus%C3%A9e_Maillol_(2954856361).jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Séraphine Louis (1864-1942), aussi appelée Séraphine de Senlis, a travaillé comme domestique et commencé à peindre vers 47 ans. Sans formation académique, elle a inventé une peinture où les plantes se transforment, occupent toute la toile et semblent animées d’une vie propre.

Voici trois propositions Fam Space à essayer devant les œuvres qui vous attirent:

- **Changer de distance.** Devant une grande toile, regardez d’abord l’ensemble, puis rapprochez-vous en respectant la distance de sécurité. Chacun choisit un détail qu’il n’avait pas remarqué de loin et aide les autres à le retrouver.
- **Chercher une forme à double identité.** Une feuille évoque-t-elle une plume, une fleur ressemble-t-elle à un œil? Demandez à l’enfant ce qui lui donne cette impression. Deux réponses différentes peuvent nourrir la discussion.
- **Suivre un motif et une couleur.** Repérez une forme répétée, puis cherchez ce qui varie. La couleur qui attire votre regard apparaît-elle toujours sur le même fond? Un adolescent pourra comparer cet effet dans deux tableaux.

Pour organiser une première découverte, nous suggérons de prévoir **40 minutes à une heure pour cette exposition**. Avec un jeune enfant, quelques œuvres peuvent suffire; si la curiosité s’installe, prolongez.

## Un livret pour visiter à votre rythme

Le Centre propose un [livret jeune public consacré à Séraphine Louis, à télécharger en PDF](https://api.centrepompidou-metz.fr/files/f40aa2ed/guide_jp_seraphinelouis_web_1.pdf). Les livrets jeune public sont également annoncés comme disponibles en galerie. Ils accompagnent la visite libre avec un adulte, sans inscription à un atelier.

Si vous préférez une activité avec un médiateur, le programme familial comprend notamment des **ateliers pour les 5-10 ans à 7 € par participant** et des **visites en famille à 5 € par participant**. Consultez le sujet, l’âge requis et les places pour votre date: ces offres générales ne garantissent pas une séance sur Séraphine Louis. Elles ont leur propre tarif et se réservent séparément de l’entrée aux expositions.

## Quel billet prendre en famille?

Le plein tarif est actuellement affiché à **14 €**, avec accès à toutes les expositions ouvertes le jour choisi. Il peut varier selon les espaces accessibles. **Les moins de 26 ans entrent gratuitement**, sur présentation d’un justificatif.

Avant de payer les entrées adultes, deux offres du musée méritent d’être regardées:

- Le **tarif Tribu** prévoit une réduction sur deux billets adultes pour les visiteurs accompagnés de leurs enfants, neveux ou filleuls.
- Le **week-end**, l’entrée revient à **7 € sur présentation d’un titre TER du jour**, pour un trajet au départ d’une gare du Grand Est.

Pour les adultes qui ne bénéficient pas d’une gratuité ou d’une réduction, vous pouvez [réserver l’entrée au Centre Pompidou-Metz sur Tiqets](https://www.tiqets.com/fr/activites-attractions-metz-c66814/billets-pour-centre-pompidou-metz-p975368/). L’offre donne accès à toutes les expositions en cours, dont Séraphine Louis pendant ses dates de présentation. Les ateliers et événements restent séparés. Vérifiez le prix final et la date avant de payer: le billet présenté n’est ni remboursable ni reprogrammable.

## Venir et choisir son horaire

Le Centre se trouve **1, parvis des Droits de l’Homme**. En train, choisissez la gare **Metz-Ville**: Lorraine TGV est située à 29 kilomètres de Metz. Les lignes **METTIS A et B** desservent la station Centre Pompidou-Metz. En voiture, un parking souterrain est accessible par l’avenue François-Mitterrand.

Le musée est **fermé le mardi**. Ses horaires habituels sont les suivants:

- **Du 1er novembre au 31 mars**, de 10 h à 18 h les jours d’ouverture.
- **Du 1er avril au 31 octobre**, de 10 h à 18 h le lundi, mercredi et jeudi, et de 10 h à 19 h du vendredi au dimanche.

La dernière entrée dans les expositions se fait **30 minutes avant la fermeture**.

Avec un tout-petit, retenez deux informations pratiques: des **tables à langer** sont disponibles dans les toilettes du Forum, et les **porte-bébés dorsaux doivent être déposés au vestiaire**.

## Dormir près de la gare pour prolonger la sortie

Si vous venez passer le week-end à Metz, le [Residhome Metz Lorraine sur Expedia](https://www.expedia.fr/Metz-Hotel-Residhome-Metz-Lorraine.h1690610.Description-Hotel) propose notamment un appartement pour quatre personnes avec cuisine équipée, près de la gare. C’est une option pour préparer un repas et faire une pause entre deux sorties. Choisissez bien l’appartement, plutôt que le studio prévu pour deux, et vérifiez les disponibilités ainsi que les conditions d’annulation à vos dates.

Pendant les fêtes, vous pouvez associer la visite à une promenade dans les marchés et au Sentier des Lanternes grâce à notre [guide de Noël à Metz en famille](/articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/dinosaures-de-provence-a-marseille-les-fossiles-a-decouvrir-en-famille/ | Dinosaures de Provence à Marseille: les fossiles à découvrir en famille | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/lascaux-iv-en-famille-decouvrir-les-peintures-et-choisir-sa-visite/ | Lascaux IV en famille: découvrir les peintures et choisir sa visite | sorties | Montignac-Lascaux, Dordogne, Nouvelle-Aquitaine
- /articles/voyages/chaumont-photo-sur-loire-2026-2027-decouvrir-la-photographie-en-famille/ | Chaumont-Photo-sur-Loire 2026-2027: découvrir la photographie en famille | voyages | Chaumont-sur-Loire, Loir-et-Cher, Centre-Val de Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/la-folle-journee-de-nantes-2027-en-famille-decouvrir-beethoven-avec-les-enfants/ | La Folle Journée de Nantes 2027 en famille: découvrir Beethoven avec les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/sorties/grottes-de-gargas-en-famille-voir-les-mains-prehistoriques-et-decouvrir-nestploria/ | Grottes de Gargas en famille: voir les mains préhistoriques et découvrir Nestploria | sorties | Aventignan, Hautes-Pyrénées, Occitanie
- /articles/voyages/alligator-bay-en-famille-decouvrir-les-reptiles-et-preparer-sa-visite/ | Alligator Bay en famille: découvrir les reptiles et préparer sa visite | voyages | Beauvoir, Manche, Normandie
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | Fontaines dansantes d'hiver à Metz 2026-2027: dates, horaires et conseils en famille | evenements | Metz, Moselle, Grand Est
- /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | Traîneau flottant de Noël à Metz 2026: dates, horaires et embarquement | evenements | Metz, Moselle, Grand Est
- /articles/evenements/noel-a-metz-2026-en-famille-marches-et-sentier-des-lanternes/ | Noël à Metz 2026 en famille: marchés et Sentier des Lanternes | evenements | Metz, Moselle, Grand Est
- /articles/activites/animation-estivale-metz-2026-enfants/ | Animation estivale Metz 2026: inscription et activités gratuites | activites | Metz, Moselle, Grand Est
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | Luminescences 2026-2027 au zoo d'Amnéville: billets, pass annuel et horaires | evenements | Amnéville, Moselle, Grand Est
- /articles/voyages/dormir-au-parc-sainte-croix-avec-des-enfants-lodge-repas-et-acces-au-parc/ | Dormir au Parc Sainte-Croix avec des enfants: lodge, repas et accès au parc | voyages | Rhodes, Moselle, Grand Est
- /articles/sorties/chateau-de-sierck-en-famille-tarifs-2026-jeux-et-conseils-de-visite/ | Château de Sierck en famille: tarifs 2026, jeux et conseils de visite | sorties | Sierck-les-Bains, Moselle, Grand Est
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-03T06:32:33.600Z
- refresh | /articles/evenements/fontaines-dansantes-d-hiver-a-metz-2026-2027-quand-voir-le-spectacle-avec-les-enfants/ | 2026-11-27T12:46:19.830Z
- opportunity | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-10-22T09:37:18.560Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-13T10:29:37.013Z
- refresh | /articles/evenements/luminescences-2026-2027-a-amneville-en-famille-soiree-seule-ou-zoo-et-lanternes/ | 2026-11-29T13:36:14.323Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z
- opportunity | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-03T03:34:06.534Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-11-16T08:38:53.929Z
- refresh | /articles/evenements/traineau-flottant-du-pere-noel-a-metz-2026-quand-embarquer-en-famille/ | 2026-12-02T01:36:38.894Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
