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
title: "Musée Maurice Denis en famille: jeux gratuits, ateliers et tarifs"
subtitle: Livrets-jeux dès 4 ans, enquête dans le jardin et exposition des Nabis jusqu'au 31 janvier 2027
summary: Quels jeux choisir selon l'âge, combien coûte une visite en famille et faut-il réserver un atelier? Le guide pratique du musée Maurice Denis à Saint-Germain-en-Laye.
slug: musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye
status: published
publishedAt: 2026-11-17T20:57:01+01:00
updatedAt: null
eventEndsAt: 2027-01-31
category: evenements
readingTime: 5
location:
  city: Saint-Germain-en-Laye
  department: Yvelines
  region: Île-de-France
topic:
  key: evenements|saint-germain-en-laye|musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye|2026
  keywords:
    - musée Maurice Denis en famille
    - exposition Maurice Denis collectionneur
    - Saint-Germain-en-Laye enfants
image:
  src: /images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye.webp
  alt: Bâtiment du musée départemental Maurice Denis, Le Prieuré, à Saint-Germain-en-Laye
sources:
  - title: "Conseil départemental des Yvelines: Maurice Denis collectionneur"
    url: https://www.yvelines.fr/actualites/sports-culture/maurice-denis-collectionneur-une-immersion-inedite-au-musee-departemental/
  - title: "Conseil départemental des Yvelines: présentation de l'exposition"
    url: https://www.yvelines.fr/kit-communication/maurice-denis-collectionneur-bonnard-gauguin-serusier/
  - title: Dossier de presse officiel de l'exposition
    url: https://www.yvelines.fr/wp-content/uploads/2026/DossierpresseExpositionMauriceDenisCollectionneur.pdf
  - title: "Destination Yvelines: exposition et informations pratiques"
    url: https://www.destination-yvelines.fr/evenement/exposition-maurice-denis-collectionneur-bonnard-gauguin-serusier/
  - title: "Musée Maurice Denis: jeux de découverte en famille"
    url: https://www.musee-mauricedenis.fr/maurice-denis/le-musee/le-musee/infos-pratiques/infos-pratiques/activites-agenda/activites-agenda/activites/archives-49/
  - title: "Musée Maurice Denis: tarifs d'entrée et des ateliers"
    url: https://www.musee-mauricedenis.fr/infos-pratiques/article/tarifs
  - title: "Musée Maurice Denis: réservation des ateliers"
    url: https://billetterie-boutique.musee-mauricedenis.fr/billetterie/ateliers
  - title: "Musée Maurice Denis: jeu EVA, Les Tisseurs du temps"
    url: https://www.musee-mauricedenis.fr/activites-agenda/activites/archives-49/article/le-musee-sort-de-ses-murs
  - title: "Musée Maurice Denis: informations pratiques et accessibilité"
    url: https://www.musee-mauricedenis.fr/maurice-denis/le-musee/activites-agenda/activites-agenda/maurice-denis/infos-pratiques/infos-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Germain-en-Laye
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/index.md
  targetSha: 9a14c3eed2acc98de7a58332065711714a084751
  targetUrl: /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/
  decision: Choisir une vraie découverte adaptée à l'âge des enfants au musée Maurice Denis, entre visite libre avec livret-jeu gratuit, atelier artistique à réserver ou jeu dans le jardin, puis estimer le budget familial.
  affiliationPotential: Conserver les deux hébergements existants à Saint-Germain-en-Laye (Appart'City Collection et Cazaudehore via Booking.com), sous réserve de revérifier leurs caractéristiques, capacités et disponibilités; pas de billetterie du musée chez un partenaire affilié vérifiée.
  gsc:
    retrievedAt: 2026-12-05T07:31:59.238Z
    dataThrough: 2026-12-03
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-20
    peakEnd: 2026-11-26
    recentStart: 2026-11-27
    recentEnd: 2026-12-03
    peakImpressions: 209
    recentImpressions: 134
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - musée Maurice Denis en famille
      - exposition Maurice Denis collectionneur
      - Saint-Germain-en-Laye enfants
---

<!-- article-image-credit -->
*Photo: [Lionel Allorge](https://commons.wikimedia.org/wiki/File:Saint-Germain-en-Laye_Mus%C3%A9e_Maurice_Denis_2011_1.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Au musée départemental Maurice Denis de **Saint-Germain-en-Laye**, les enfants peuvent découvrir les œuvres en jouant plutôt qu'en enchaînant les salles. Livre de jeux à l'accueil, atelier de création ou enquête numérique dans le jardin: le bon choix dépend surtout de leur âge et du temps disponible.

L'exposition « Maurice Denis collectionneur: Bonnard, Gauguin, Sérusier… » se tient **jusqu'au 31 janvier 2027**. Près de 150 œuvres, peintures, sculptures et estampes, racontent les goûts et les amitiés du peintre dans son ancienne maison-atelier. Voici comment organiser la visite sans confondre **entrée gratuite pour les enfants**, supports de visite offerts et **ateliers payants**.

## Quel jeu choisir selon l'âge des enfants?

Le musée propose trois **supports officiels gratuits**, à demander à l'accueil, selon la [présentation des activités familiales](https://www.musee-mauricedenis.fr/maurice-denis/le-musee/le-musee/infos-pratiques/infos-pratiques/activites-agenda/activites-agenda/activites/archives-49/):

- **De 4 à 6 ans:** un livret-jeux pour observer les œuvres à travers de petites énigmes.
- **De 7 à 11 ans:** un second livret-jeux, avec des énigmes plus élaborées dans le musée.
- **De 7 à 12 ans:** une enquête dans les jardins, entre plantes et sculptures, pour découvrir l'extérieur.

Ces livrets permettent une visite libre, à son rythme: **pas besoin de réserver un atelier pour en profiter**. Demandez à l'accueil quels supports sont disponibles le jour de votre venue, notamment si les jardins ne sont pas praticables.

Avec un enfant plus jeune, quelques œuvres choisies suffisent souvent. Devant une peinture, demandez-lui de repérer une couleur, un animal ou un visage. C'est une idée d'observation à improviser en famille, **distincte des jeux fournis par le musée**.

## Ateliers artistiques: tarifs et réservation

Pour les enfants qui préfèrent créer plutôt que seulement regarder, le musée organise également des ateliers de pratique artistique. La [grille tarifaire officielle](https://www.musee-mauricedenis.fr/infos-pratiques/article/tarifs) distingue:

- **3 à 6 ans:** 6 € par enfant pour un atelier « tout-petits ».
- **7 à 17 ans:** 10 € par enfant pour un atelier.

Ces prix ne signifient **pas qu'un atelier est proposé chaque jour**. Les thèmes, les tranches d'âge réellement admises et les places dépendent de chaque séance. Avant de promettre l'activité aux enfants, consultez la [billetterie des ateliers du musée](https://billetterie-boutique.musee-mauricedenis.fr/billetterie/ateliers), qui présente notamment des propositions pour les vacances de Noël. Vérifiez le créneau et les conditions du billet, y compris si l'entrée à l'exposition doit être prise séparément.

Si aucune séance ne correspond à vos dates, les livrets gratuits restent une vraie alternative pour une sortie familiale spontanée.

## Dans le jardin, une enquête sur smartphone

Le musée propose aussi **« Désordres au Prieuré »**, un jeu géolocalisé de l'application gratuite **EVA, Les Tisseurs du temps**. L'histoire transporte les joueurs en 1921 pour retrouver Maurice Denis à travers une enquête dans le jardin. La [présentation officielle du jeu EVA](https://www.musee-mauricedenis.fr/activites-agenda/activites/archives-49/article/le-musee-sort-de-ses-murs) précise qu'il faut télécharger l'application sur un smartphone.

C'est une activité différente du livret papier consacré aux jardins: elle suppose un téléphone compatible et un accès possible au jardin. Vérifiez les conditions d'accès et la météo avant de compter dessus; ne supposez pas que le jardin reste ouvert après la fermeture du musée.

## Que vont découvrir les enfants dans l'exposition?

<!-- article-image-body:01 -->

![Atelier de Maurice Denis dans le Prieuré à Saint-Germain-en-Laye](/images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye-body-01.webp)

*Photo: [Marie-Lan Nguyen](https://commons.wikimedia.org/wiki/File:Workshop_Mus%C3%A9e_Maurice_Denis.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Maurice Denis (1870-1943) collectionnait les œuvres d'artistes qu'il admirait, achetait ou recevait en échange. On y croise notamment **Paul Gauguin, Vincent van Gogh, Pierre Bonnard, Paul Sérusier, Édouard Vuillard et Aristide Maillol**. Le [Conseil départemental des Yvelines](https://www.yvelines.fr/kit-communication/maurice-denis-collectionneur-bonnard-gauguin-serusier/) explique comment cette collection éclaire l'univers personnel du peintre.

Denis appartenait au groupe des **Nabis**, des artistes qui expérimentaient des couleurs marquées, des formes simplifiées et une nouvelle manière de composer les images. Pour les plus grands, une question rend la visite plus vivante: « Pourquoi Denis a-t-il voulu garder cette œuvre d'un autre artiste? »

<!-- article-image-body:02 -->

![Intérieur de la chapelle du musée départemental Maurice Denis au Prieuré](/images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye-body-02.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%C3%A9partemental_Maurice_Denis_Le_Prieur%C3%A9_-_Chapelle_06.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Entre estampes, sculptures et peintures, comparez les lignes, les gestes et les textures plutôt que de vouloir tout voir. L'ancienne maison-atelier et sa chapelle participent elles aussi à la découverte d'un lieu de vie et de création.

## Combien coûte la visite en famille?

Pour l'entrée au musée et à l'exposition, les tarifs affichés sont de **10 € par adulte au plein tarif**, **8 € au tarif réduit** et **gratuit pour les moins de 18 ans**. Les bénéficiaires des minima sociaux font aussi partie des publics admis gratuitement, sous conditions et justificatifs.

**Exemple:** deux adultes au plein tarif accompagnés de deux enfants mineurs paient **20 € d'entrées** au total, sans atelier. Si les enfants participent à des ateliers, ajoutez leurs tarifs spécifiques en vérifiant les conditions de réservation. Les familles nombreuses figurent parmi les bénéficiaires du tarif réduit.

## Horaires, accès et poussettes

Le musée se trouve au **2 bis, rue Maurice Denis, 78100 Saint-Germain-en-Laye**. L'exposition est programmée du **7 mai 2026 au 31 janvier 2027**.

- **Ouverture:** du mardi au dimanche, de 10 h 30 à 12 h 30 puis de 14 h à 17 h 30. Évacuation des salles dès 12 h et 17 h.
- **Fermetures:** tous les lundis, y compris fériés, ainsi que les 25 décembre, 1er janvier et 1er mai.
- **Transports:** gare de Saint-Germain-en-Laye (RER A et correspondances T13), puis trajet à pied; bus R1 ou R2 Sud, arrêt Diderot.
- **Stationnement:** pas de parking visiteurs habituel. Un accès au parking du personnel est possible pour les personnes à mobilité réduite, à organiser avec le musée.
- **Accessibilité:** accès partiel au bâtiment, ascenseur, toilettes adaptées et fauteuil roulant à disposition. Avec une poussette ou un besoin spécifique, renseignez-vous avant de venir.

Le **numéro officiel du musée est le 01 39 07 87 87**. Il permet de confirmer les accès, la disponibilité des livrets ou les éventuelles adaptations de programme. Les [informations pratiques du musée](https://www.musee-mauricedenis.fr/maurice-denis/le-musee/activites-agenda/activites-agenda/maurice-denis/infos-pratiques/infos-pratiques/) font foi en cas de changement.

## Prolonger la sortie dans les Yvelines

Pour une famille qui reste une nuit à Saint-Germain-en-Laye, l'[Appart'City Collection Saint Germain en Laye](https://www.booking.com/hotel/fr/appart-city-confort-saint-germain-en-laye.fr.html) dispose de studios et appartements avec kitchenette, intéressants pour préparer un repas d'enfant. Choisissez bien un logement adapté au **nombre réel de voyageurs**; un lit bébé peut être demandé sur réservation.

Le [Cazaudehore](https://www.booking.com/hotel/fr/cazaudehore-la-forestiere.fr.html), en lisière de forêt, propose notamment des chambres familiales communicantes et des équipements pour les bébés. Vérifiez les configurations, tarifs et disponibilités aux dates envisagées.

Pour une autre découverte à proximité, le [musée du Jouet de Poissy en famille](/articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/) constitue une idée de seconde sortie, avec ses propres conditions de visite.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/index.md

---
title: "Musée Maurice Denis en famille: découvrir les Nabis à Saint-Germain-en-Laye"
subtitle: Près de 150 œuvres dans l'ancienne maison-atelier du peintre, jusqu'au 31 janvier 2027
summary: À Saint-Germain-en-Laye, découvrez en famille la collection personnelle de Maurice Denis, les artistes nabis et les informations pratiques pour préparer la visite.
slug: musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye
status: published
publishedAt: 2026-11-17T20:57:01+01:00
updatedAt: null
eventEndsAt: 2027-01-31
category: evenements
readingTime: 3
location:
  city: Saint-Germain-en-Laye
  department: Yvelines
  region: Île-de-France
topic:
  key: evenements|saint-germain-en-laye|musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye|2026
  keywords:
    - musée Maurice Denis en famille
    - exposition Maurice Denis collectionneur
    - Saint-Germain-en-Laye enfants
image:
  src: "/images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye.webp"
  alt: "Bâtiment du musée départemental Maurice Denis, Le Prieuré, à Saint-Germain-en-Laye"
sources:
  - title: "Conseil départemental des Yvelines: Maurice Denis collectionneur"
    url: https://www.yvelines.fr/actualites/sports-culture/maurice-denis-collectionneur-une-immersion-inedite-au-musee-departemental/
  - title: "Conseil départemental des Yvelines: présentation de l'exposition"
    url: https://www.yvelines.fr/kit-communication/maurice-denis-collectionneur-bonnard-gauguin-serusier/
  - title: Dossier de presse officiel de l'exposition
    url: https://www.yvelines.fr/wp-content/uploads/2026/DossierpresseExpositionMauriceDenisCollectionneur.pdf
  - title: "Destination Yvelines: exposition et informations pratiques"
    url: https://www.destination-yvelines.fr/evenement/exposition-maurice-denis-collectionneur-bonnard-gauguin-serusier/
affiliate:
  enabled: true
  type: travel
  destination: Saint-Germain-en-Laye
---
<!-- article-image-credit -->
*Photo: [Lionel Allorge](https://commons.wikimedia.org/wiki/File:Saint-Germain-en-Laye_Mus%C3%A9e_Maurice_Denis_2011_1.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Saint-Germain-en-Laye, le musée départemental Maurice Denis accueille jusqu'au **31 janvier 2027** l'exposition « Maurice Denis collectionneur: Bonnard, Gauguin, Sérusier… ». Près de 150 œuvres, des peintures aux sculptures, révèlent les artistes que Maurice Denis admirait et fréquentait. Une sortie pour découvrir l'art en famille, dans l'ancienne maison-atelier du peintre.

## Maurice Denis, peintre et collectionneur

<!-- article-image-body:01 -->

![Atelier de Maurice Denis dans le Prieuré à Saint-Germain-en-Laye](/images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye-body-01.webp)

*Photo: [Marie-Lan Nguyen](https://commons.wikimedia.org/wiki/File:Workshop_Mus%C3%A9e_Maurice_Denis.jpg) - [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Maurice Denis (1870-1943) ne collectionnait pas seulement des objets d'art: il conservait des œuvres achetées, offertes ou échangées avec d'autres artistes. L'exposition fait découvrir notamment Paul Gauguin, Vincent van Gogh, Pierre Bonnard, Paul Sérusier, Édouard Vuillard et Aristide Maillol.

Pour éveiller la curiosité des enfants, une question suffit parfois: « Cette œuvre a-t-elle été créée par Maurice Denis ou par quelqu'un qu'il aimait ? » La [présentation du Conseil départemental des Yvelines](https://www.yvelines.fr/kit-communication/maurice-denis-collectionneur-bonnard-gauguin-serusier/) montre comment cette collection raconte aussi les goûts et les amitiés du peintre.

## Que regarder avec les enfants ?

<!-- article-image-body:02 -->

![Intérieur de la chapelle du musée départemental Maurice Denis au Prieuré](/images/articles/2026/11/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye-body-02.webp)

*Photo: [Chatsam](https://commons.wikimedia.org/wiki/File:Mus%C3%A9e_d%C3%A9partemental_Maurice_Denis_Le_Prieur%C3%A9_-_Chapelle_06.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Maurice Denis appartenait aux **Nabis**, un groupe d'artistes de la fin du XIXe siècle qui explorait notamment les couleurs, les formes simplifiées et les surfaces peintes. Devant une toile, proposez à votre enfant de choisir la couleur qui l'attire le plus ou de retrouver un détail insolite.

Les estampes invitent à observer les lignes et les cadrages; les sculptures, à regarder les volumes et les gestes. Les plus grands peuvent comparer deux artistes ou imaginer pourquoi Denis a souhaité garder telle œuvre. Le [dossier de presse officiel](https://www.yvelines.fr/wp-content/uploads/2026/DossierpresseExpositionMauriceDenisCollectionneur.pdf) présente la diversité des pièces exposées.

Le cadre participe à la découverte: l'ancienne maison-atelier permet d'imaginer un artiste vivant et travaillant entouré de ses œuvres. Avec de jeunes enfants, choisissez quelques pièces plutôt que de vouloir parcourir toute l'exposition. Ces suggestions sont des idées de visite libre, **pas un jeu de piste officiel**.

## Préparer la visite

Le musée se situe au **2 bis, rue Maurice Denis, 78100 Saint-Germain-en-Laye**. L'exposition est programmée du **7 mai 2026 au 31 janvier 2027**.

- **Horaires:** du mardi au dimanche, de 10 h 30 à 12 h 30 et de 14 h à 17 h 30. L'évacuation des salles commence respectivement à 12 h et à 17 h. Fermeture les 25 décembre et 1er janvier.
- **Tarifs:** 10 € plein tarif, 8 € tarif réduit. Entrée gratuite pour les moins de 18 ans et les bénéficiaires des minima sociaux, selon les conditions en vigueur.
- **Accès:** tram T13 jusqu'à Saint-Germain-en-Laye, puis environ dix minutes à pied; bus R1 ou R2 Sud, arrêt Diderot. Aucun parking réservé aux visiteurs.

Ces indications sont détaillées dans la [fiche de Destination Yvelines](https://www.destination-yvelines.fr/evenement/exposition-maurice-denis-collectionneur-bonnard-gauguin-serusier/) et le dossier officiel. Avant le déplacement, confirmez les éventuels changements d'horaires, les conditions d'accès avec une poussette et la programmation des ateliers. Le musée est joignable au **01 30 09 39 89**.

Attention à ne pas confondre cette exposition avec la précédente, consacrée à Henri-Gabriel Ibels, qui proposait un livret aventure spécifique et s'est achevée en mars 2026.

## Dormir à Saint-Germain-en-Laye

Pour prolonger la sortie en séjour familial, l'[Appart'City Collection Saint Germain en Laye](https://www.booking.com/hotel/fr/appart-city-confort-saint-germain-en-laye.fr.html) propose des hébergements avec kitchenette, utiles pour préparer les repas des enfants. Le [Cazaudehore](https://www.booking.com/hotel/fr/cazaudehore-la-forestiere.fr.html), près de la forêt, constitue une autre option pour les familles souhaitant un cadre verdoyant. Vérifiez les capacités d'accueil et les conditions de réservation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/musee-de-la-chalosse-en-famille-visite-jeux-et-ateliers/ | Musée de la Chalosse en famille: visite, jeux et ateliers | activites | Montfort-en-Chalosse, Landes, Nouvelle-Aquitaine
- /articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/ | Musée du Jouet de Poissy en famille: visite, tarifs et exposition sur le précinéma | voyages | Poissy, Yvelines, Île-de-France
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/activites/musee-de-la-biere-a-stenay-en-famille-parcours-enfants-et-exposition-2026/ | Musée de la Bière à Stenay en famille: parcours enfants et exposition 2026 | activites | Stenay, Meuse, Grand Est
- /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | Noël d’autrefois 2026 à Villeneuve-d’Ascq: dates, ateliers et accès en famille | evenements | Villeneuve-d'Ascq, Nord, Hauts-de-France
- /articles/activites/musee-de-la-ceramique-de-desvres-en-famille-visite-ateliers-et-tarifs/ | Musée de la Céramique de Desvres en famille: visite, ateliers et tarifs | activites | Desvres, Pas-de-Calais, Hauts-de-France
- /articles/bons-plans/musee-fermat-en-famille-jeux-tarifs-et-visite-avec-des-enfants/ | Musée Fermat en famille: jeux, tarifs et visite avec des enfants | bons-plans | Beaumont-de-Lomagne, Tarn-et-Garonne, Occitanie
- /articles/activites/musee-de-pont-aven-en-famille-visites-ludiques-et-ateliers-pour-enfants/ | Musée de Pont-Aven en famille: visites ludiques et ateliers pour enfants | activites | Pont-Aven, Finistère, Bretagne
- /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | Musée Maurice Denis en famille: découvrir les Nabis à Saint-Germain-en-Laye | evenements | Saint-Germain-en-Laye, Yvelines, Île-de-France
- /articles/activites/petits-architectes-a-la-villa-savoye-de-poissy-une-visite-en-famille/ | Petits architectes à la villa Savoye de Poissy: une visite en famille | activites | Poissy, Yvelines, Île-de-France
- /articles/voyages/chateau-de-versailles-depuis-paris-avec-des-enfants-rer-c-train-n-ou-l/ | Château de Versailles depuis Paris avec des enfants: RER C, train N ou L ? | voyages | Versailles, Yvelines, Île-de-France
- /articles/voyages/rambouillet-en-famille-sans-voiture-un-week-end-entre-ferme-chateau-et-trains-miniatures/ | Rambouillet en famille sans voiture: un week-end entre ferme, château et trains miniatures | voyages | Rambouillet, Yvelines, Île-de-France
- /articles/sorties/chateau-de-breteuil-en-famille-contes-de-perrault-jardins-et-visite-du-chateau/ | Château de Breteuil en famille: contes de Perrault, jardins et visite du château | sorties | Choisel, Yvelines, Île-de-France
- /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | Thoiry Lumières Sauvages 2026-2027: dates, billets et visite en famille | evenements | Thoiry, Yvelines, Île-de-France
- /articles/evenements/vacances-royales-2026-a-versailles-animations-napoleon-dates-et-billets-en-famille/ | Vacances royales 2026 à Versailles: animations Napoléon, dates et billets | evenements | Versailles, Yvelines, Île-de-France
- /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | Halloween 2026 à France Miniature avec des enfants: billets et visite | sorties | Élancourt, Yvelines, Île-de-France
- /articles/bons-plans/pass-destination-yvelines-hauts-de-seine-en-famille-comment-profiter-d-au-moins-15-de-reduction/ | Pass Destination Yvelines-Hauts-de-Seine en famille: comment profiter d'au moins 15% de réduction? | bons-plans | Versailles, Yvelines, Île-de-France
- /articles/parentalite/visiter-le-chateau-de-versailles-avec-un-bebe-poussette-billets-et-parcours/ | Visiter le château de Versailles avec un bébé: poussette, billets et parcours | parentalite | Versailles, Yvelines, Île-de-France
- /articles/evenements/noel-2026-a-loches-en-famille-la-belle-et-la-bete-au-logis-royal/ | Noël 2026 à Loches en famille: La Belle et la Bête au Logis royal | evenements | Loches, Indre-et-Loire, Centre-Val de Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France

### Historique Radar lié

- opportunity | /articles/voyages/chateau-de-versailles-depuis-paris-avec-des-enfants-rer-c-train-n-ou-l/ | 2026-10-31T07:32:47.278Z
- opportunity | /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | 2026-10-08T18:25:52.752Z
- opportunity | /articles/evenements/noel-d-autrefois-2026-au-musee-de-plein-air-quel-jour-venir-en-famille/ | 2026-10-29T17:29:29.382Z
- opportunity | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-10-24T19:30:32.700Z
- refresh | /articles/evenements/thoiry-lumieres-sauvages-2026-2027-billet-soiree-ou-journee-en-famille/ | 2026-11-13T16:33:40.259Z
- opportunity | /articles/evenements/vacances-royales-2026-a-versailles-animations-napoleon-dates-et-billets-en-famille/ | 2026-10-14T18:43:15.620Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
