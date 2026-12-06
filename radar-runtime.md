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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Aucun H1, tableau Markdown ou section Sources.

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


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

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
affiliate:
  enabled: true
  type: travel
  destination: Saint-Germain-en-Laye
radar:
  schemaVersion: 1
  phase: 1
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

## Mission retenue
Refresh du guide existant du musée Maurice Denis à Saint-Germain-en-Laye, centré sur les véritables activités familiales proposées par l'établissement pendant l'exposition « Maurice Denis collectionneur », programmée jusqu'au 31 janvier 2027.

## Pourquoi cette mission
Après l'examen des articles « rapidDrop », les principaux sujets déjà rafraîchis (Cherrueix, Le PAL, Transaltitude, Crozant) n'appellent pas un nouveau refresh immédiat; pour le festival Contes et Rencontres 2027, le programme général permettant de conseiller des séances aux familles n'est pas encore confirmé. Le musée Maurice Denis présente un signal GSC « needs_query_check » (209 impressions sur la période haute contre 134 sur la période récente), sans preuve de dégradation de classement. Surtout, son article manque une offre familiale concrète et indépendante de ce signal: les livrets-jeux officiels par âge, des ateliers à tarif connu et un jeu géolocalisé.

## Décision du lecteur
Pouvoir préparer une visite réellement plaisante et adaptée aux enfants de différents âges et distinguer ce qui est gratuit dans le cadre de la visite de ce qui nécessite une réservation et un supplément.

## Faits à traiter
- La page officielle « Découvrir en s'amusant » annonce des **supports gratuits à demander à l'accueil**: livret-jeux **4 à 6 ans**, livret-jeux **7 à 11 ans**, enquête dans les jardins **7 à 12 ans**. Il s'agit de dispositifs **officiels**; compléter les jeux d'observation inventés dans le texte sans les confondre avec ces supports. Vérifier la disponibilité au moment de la visite.
- La grille officielle indique **atelier 3 à 6 ans: 6 €**, **atelier 7 à 17 ans: 10 €**; les ateliers pour adultes ont d'autres tarifs. Le calendrier des vacances scolaires et les activités de décembre doivent être vérifiés via la billetterie pour les dates effectivement ouvertes; ne pas laisser croire qu'un atelier a lieu chaque jour. La boutique présente un atelier de Noël « Estampes » à partir de 10 € sans que des créneaux ni tranches d'âge puissent être garantis ici.
- Le musée présente aussi l'application gratuite **EVA, Les Tisseurs du temps**, avec une enquête géolocalisée « Désordres au Prieuré » dans son jardin. Ne pas promettre que le jeu est faisable sans smartphone, ni que le jardin est accessible hors horaires du musée; vérifier au besoin les conditions exactes.
- Conserver les informations exactes déjà publiées sur l'exposition jusqu'au 31 janvier 2027, les artistes Nabis, les horaires de visite, la fermeture du lundi et les 25 décembre/1er janvier, les **10 € / 8 €** d'entrée adulte, la gratuité moins de 18 ans, l'accès en transport, les photographies et leurs crédits. Bien distinguer entrée gratuite des enfants et ateliers payants.
- Ne pas réintroduire le livret-aventure de l'ancienne exposition Henri-Gabriel Ibels, terminée en mars 2026, comme s'il appartenait à l'exposition courante.

## Sources de départ
- Musée Maurice Denis, activités enfants « Découvrir en s'amusant »: https://www.musee-mauricedenis.fr/maurice-denis/le-musee/le-musee/infos-pratiques/infos-pratiques/activites-agenda/activites-agenda/activites/archives-49/
- Musée Maurice Denis, tarifs et gratuités: https://www.musee-mauricedenis.fr/infos-pratiques/article/tarifs
- Musée Maurice Denis, billetterie des ateliers: https://billetterie-boutique.musee-mauricedenis.fr/billetterie/ateliers
- Musée Maurice Denis, EVA « Les Tisseurs du temps »: https://www.musee-mauricedenis.fr/le-musee/maurice-denis/infos-pratiques/activites-agenda/activites-agenda/activites/archives-49/activites-agenda/activites/archives-49/article/le-musee-sort-de-ses-murs
- Musée Maurice Denis, exposition en cours et programme: https://www.musee-mauricedenis.fr/activites-agenda/activites/article/infos-pratiques/activites-agenda/infos-pratiques/

## Affiliation
Conserver les deux pistes d'hébergement déjà présentes pour un séjour à Saint-Germain-en-Laye, Appart'City Collection et Cazaudehore (Booking.com), avec confirmation des caractéristiques et disponibilités avant formulation précise. Aucun billet du musée vendu par une plateforme d'affiliation vérifiée; ne pas substituer un lien marchand non pertinent.

## Continuations internes
- Distinguer les livrets-jeux officiels gratuits des idées spontanées d'observation et du jeu numérique EVA, sans empiler les propositions.
- Éviter les horaires d'ateliers non sourcés: orienter vers le programme de réservation réellement disponible.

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

- /articles/voyages/musee-du-jouet-de-poissy-en-famille-visite-tarifs-et-exposition-sur-le-precinema/ | Musée du Jouet de Poissy en famille: visite, tarifs et exposition sur le précinéma | voyages | Poissy, Yvelines, Île-de-France
- /articles/activites/visiter-le-stade-de-france-en-famille-coulisses-musee-et-conseils-pratiques/ | Visiter le Stade de France en famille: coulisses, musée et conseils pratiques | activites | Saint-Denis, Seine-Saint-Denis, Île-de-France
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/parentalite/musee-de-la-corse-a-corte-decouvrir-l-ile-en-famille-par-les-objets-du-quotidien/ | Musée de la Corse à Corte: découvrir l’île en famille par les objets du quotidien | parentalite | Corte, Haute-Corse, Corse
- /articles/activites/musee-de-la-biere-a-stenay-en-famille-parcours-enfants-et-exposition-2026/ | Musée de la Bière à Stenay en famille: parcours enfants et exposition 2026 | activites | Stenay, Meuse, Grand Est
- /articles/bons-plans/abbaye-de-saint-savin-en-famille-tarifs-gratuites-et-visite-avec-les-enfants/ | Abbaye de Saint-Savin en famille: tarifs, gratuités et visite avec les enfants | bons-plans | Saint-Savin, Vienne, Nouvelle-Aquitaine
- /articles/evenements/niepce-et-apres-une-exposition-photo-a-decouvrir-en-famille-a-chalon-sur-saone/ | Niépce, et après ? Une exposition photo à découvrir en famille à Chalon-sur-Saône | evenements | Chalon-sur-Saône, Saône-et-Loire, Bourgogne-Franche-Comté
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

- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- opportunity | /articles/voyages/chateau-de-versailles-depuis-paris-avec-des-enfants-rer-c-train-n-ou-l/ | 2026-10-31T07:32:47.278Z
- opportunity | /articles/sorties/halloween-2026-a-france-miniature-en-famille/ | 2026-10-08T18:25:52.752Z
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
