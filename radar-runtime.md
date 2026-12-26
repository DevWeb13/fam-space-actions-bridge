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
title: "Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges"
subtitle: "Au Peyrou jusqu'au 30 décembre: horaires des derniers jours, manèges à 3 € et animations restantes"
summary: "Marché de Noël de Montpellier 2026 au Peyrou jusqu'au 30 décembre à 18 h : horaires des derniers jours, manèges à 3 €, animations restantes, accès en tramway et informations pratiques avec bébé."
category: evenements
location:
  city: Montpellier
  department: Hérault
  region: Occitanie
image:
  src: /images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions.webp
  alt: Décoration lumineuse en forme d'arbre au marché de Noël de Montpellier, photographiée lors d'une édition précédente
sources:
  - title: Ville de Montpellier - Montpellier fête Noël, programme, horaires et animations du marché 2026
    url: https://www.montpellier.fr/campagnes/montpellier-fete-noel
    accessedAt: 2026-12-26
  - title: Office de tourisme de Montpellier - illuminations et marché de Noël 2026
    url: https://www.montpellier-tourisme.fr/decouvrir/festive/s-ambiancer-et-prendre-du-bon-temps/illuminations-et-marche-de-noel/
    accessedAt: 2026-12-26
  - title: Hérault Tourisme - Appart'City Confort Montpellier Saint-Roch
    url: https://www.herault-tourisme.com/fr/fiche/residences/appart-city-confort-montpellier-saint-roch-montpellier_TFORETOULAR034V50XLHV/
    accessedAt: 2026-12-26
eventEndsAt: 2026-12-30
reviewAt: 2026-11-20
topic:
  key: evenements|montpellier|marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions|2026
  keywords:
    - marché de Noël Montpellier 2026
    - marché de Noël Peyrou enfants
    - horaires marché Noël Montpellier
    - marché Noël Montpellier jours fermés
slug: marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions
status: published
publishedAt: 2026-10-29T08:29:37.657Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Montpellier
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/index.md
  targetSha: 89abba88d74d695e96276c0478104207b7f02001
  targetUrl: /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/
  decision: Choisir le bon jour restant, jusqu'au 30 décembre, pour visiter le marché de Noël de Montpellier en famille, avec les animations encore au programme et le budget des manèges
  affiliationPotential: Conserver l'hébergement Booking.com existant, Appart'City Confort Montpellier Saint-Roch, avec sa caution de 250 € à signaler ; aucun billet partenaire pour le marché, dont l'entrée est gratuite
  gsc:
    retrievedAt: 2026-12-26T02:22:54.388Z
    dataThrough: 2026-12-24
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-28
    peakEnd: 2026-12-04
    recentStart: 2026-12-18
    recentEnd: 2026-12-24
    peakImpressions: 93
    recentImpressions: 75
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - marché de Noël Montpellier 2026
      - marché de Noël Peyrou enfants
      - horaires marché Noël Montpellier
      - marché Noël Montpellier jours fermés
---

<!-- article-image-credit -->
*Photo: [Lucas Tabary-Maujean](https://commons.wikimedia.org/wiki/File:D%C3%A9coration_en_forme_darbre_au_march%C3%A9_de_No%C3%ABl_de_Montpellier_(PTX1008).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Le **marché de Noël de Montpellier 2026**, sur la place royale du Peyrou, reste ouvert **jusqu'au mercredi 30 décembre à 18 h**. L'entrée est gratuite et aucun billet n'est nécessaire. Pour les derniers jours, le point à retenir est simple: le marché est ouvert **tous les jours restants, lundi 28 décembre compris**, mais les rencontres avec le Père Noël et les ateliers enfants sont terminés.

## Horaires des derniers jours, du 26 au 30 décembre

<!-- article-image-body:01 -->

![Esplanade de la promenade du Peyrou à Montpellier hors marché de Noël](/images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions-body-01.webp)

*Photo: [VTP Photographie](https://commons.wikimedia.org/wiki/File:Promenade_du_Peyrou_%C3%A0_Montpellier.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Selon le [programme officiel de la Ville de Montpellier](https://www.montpellier.fr/campagnes/montpellier-fete-noel), le marché ouvre **tous les jours de 10 h 30 à 21 h 30**, et **jusqu'à 22 h 30 les vendredis et samedis**. Concrètement, pour la fin de l'édition:

- **Samedi 26 décembre:** 10 h 30 à 22 h 30.
- **Dimanche 27, lundi 28 et mardi 29 décembre:** 10 h 30 à 21 h 30.
- **Mercredi 30 décembre:** 10 h 30 à **18 h**, fermeture définitive.

Les fermetures des lundis 30 novembre, 7 et 14 décembre, du 25 décembre et la fermeture à 18 h du 24 décembre sont passées. Le lundi 28 décembre ne figure pas dans la liste des fermetures: c'est un jour d'ouverture normal, souvent plus calme qu'un week-end pour venir avec de jeunes enfants.

Si vous venez pour les illuminations, une visite en fin d'après-midi permet de profiter des décors sans devoir rester jusqu'à la fermeture. Les illuminations du centre-ville restent d'ailleurs allumées **jusqu'au dimanche 3 janvier 2027, de 17 h à 23 h**, et toute la nuit du 31 décembre: utile si vous passez à Montpellier après la fermeture du marché.

## Chalets, manèges à 3 € et animations restantes

Le marché compte **95 chalets**: 69 chalets marchands, 14 de restauration salée, 4 de restauration sucrée, un village occitan, les chalets de la CCI et de la Chambre de Métiers, et un chalet solidaire. Les achats et les attractions sont à prévoir séparément, l'entrée restant gratuite.

Pour les enfants, trois manèges sont en place: **chaises volantes, petit train et carrousel, à 3 € le ticket**. L'espace ludique **la Forêt de Noël** est gratuit. Prévoyez donc le budget manèges à l'avance: à 3 € le tour, une famille avec deux enfants qui font deux tours chacun arrive vite à 12 €.

Côté animations, voici ce qui reste au programme:

- **Jeux en bois** de 14 h à 17 h les samedi 26, dimanche 27 et mercredi 30 décembre, sur le parvis du Temple des eaux.
- **Samedi 26 décembre à 19 h 30:** soirée karaoké sous la tente La Pause Enchantée.
- **Dimanche 27 décembre à 11 h:** Morning Yoga, sur réservation à la Pause Enchantée.
- **Mardi 29 décembre à 20 h:** Cabaret Freakshow.
- **Mercredi 30 décembre de 11 h à 11 h 45:** chorale rétro Christmas Mademoiselles, sur le parvis du Temple des eaux.

En revanche, **les rencontres avec le Père Noël se sont terminées le 24 décembre et le dernier atelier enfants a eu lieu le 23 décembre**. Ne promettez donc plus de photo avec le Père Noël sur le marché: pour les enfants, ce sont les manèges, la Forêt de Noël et les jeux en bois qui font la visite des derniers jours.

Les chiens sont autorisés tenus en laisse, et les chiens catégorisés doivent être muselés. La circulation est interdite aux vélos, trottinettes et skates dans le marché.

## Accès au Peyrou, poussette et repas de bébé

<!-- article-image-body:02 -->

![Station de tramway Peyrou Arc de Triomphe à Montpellier en juillet 2021](/images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Station_Tramway_Montpellier_Peyrou_Arc_Triomphe_-_Montpellier_(FR34)_-_2021-07-12_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le marché se tient près de l'**Arc de Triomphe**, sur la promenade royale du Peyrou. En tramway, descendez à **Peyrou Arc de Triomphe, lignes 4 et 5**; en bus, les lignes **6, 7 et 10** s'arrêtent à **Doria**. Vérifiez les circulations le jour de votre visite, surtout le 30 décembre.

Le parcours est en extérieur. Avec une poussette, les passages entre chalets peuvent être moins fluides aux heures d'affluence; un porte-bébé peut être plus pratique dans la foule. Prévoyez une protection contre la pluie et le froid.

**Toilettes, table à langer, micro-ondes et espace pour donner un biberon ou allaiter:** les équipements disponibles précisément sur le marché ne sont pas confirmés. Les chalets de restauration ne garantissent ni chaise haute ni réchauffage des repas bébé. Emportez le nécessaire ou repérez une pause en intérieur.

Si la météo gâche la sortie, [Planet Ocean Montpellier](/articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/) peut servir de repli en intérieur pendant les vacances.

## Passer une nuit à Montpellier avec les enfants

Pour un séjour incluant le marché, [l'Appart'City Confort Montpellier Saint-Roch sur Booking.com](https://www.booking.com/hotel/fr/appart-city-montpellier.fr.html), 29 boulevard Berthelot, propose des appartements familiaux avec kitchenette et micro-ondes, desservis par ascenseur. L'Arc de Triomphe est indiqué à environ **20 minutes à pied**. Le lit bébé varie selon le type d'appartement: vérifiez-le au moment de réserver, ainsi que la capacité exacte du logement pour votre famille et le prix total de vos dates.

**À vérifier avant de réserver:** un **dépôt de garantie de 250 € à l'arrivée, par carte bancaire**, est indiqué, avec des restrictions sur certaines cartes.

Pour comparer les quartiers et les trajets sans voiture, notre guide [Montpellier ou Sète avec des enfants: où poser ses valises ?](/articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/) détaille les options.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/index.md

---
title: "Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges"
subtitle: "Au Peyrou du 27 novembre au 30 décembre: les fermetures à connaître et les attractions annoncées"
summary: Dates et horaires du marché de Noël de Montpellier 2026, quatre journées fermées, manèges et tarifs annoncés à confirmer, accès en tramway et informations pratiques avec bébé.
category: evenements
location:
  city: Montpellier
  department: Hérault
  region: Occitanie
image:
  src: "/images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions.webp"
  alt: "Décoration lumineuse en forme d'arbre au marché de Noël de Montpellier, photographiée lors d'une édition précédente"
sources:
  - title: Ville de Montpellier - dossier de candidature du marché de Noël 2026, dates et fermetures
    url: https://www.montpellier.fr/sites/default/files/2026-03/Dossier%20de%20candidature%20March%C3%A9%20de%20No%C3%ABl%20de%20Montpellier%202026%20-%20boissons.pdf
  - title: Ville de Montpellier - appel à candidatures pour trois attractions enfants en 2026
    url: https://medvallee.eolas-65.montpellier.fr/appels-a-projet/marche-de-noel-2026-attractions
  - title: Office de tourisme de Montpellier - Montpellier fête Noël 2026
    url: https://www.montpellier-tourisme.fr/decouvrir/festive/les-evenements-incontournables-a-montpellier/montpellier-fete-noel/
  - title: Office de tourisme de Montpellier - illuminations et marché de Noël 2026
    url: https://www.montpellier-tourisme.fr/decouvrir/festive/s-ambiancer-et-prendre-du-bon-temps/illuminations-et-marche-de-noel/
  - title: Hérault Tourisme - Appart'City Confort Montpellier Saint-Roch
    url: https://www.herault-tourisme.com/fr/fiche/residences/appart-city-confort-montpellier-saint-roch-montpellier_TFORETOULAR034V50XLHV/
eventEndsAt: 2026-12-30
reviewAt: 2026-11-20
topic:
  key: evenements|montpellier|marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions|2026
  keywords:
    - marché de Noël Montpellier 2026
    - marché de Noël Peyrou enfants
    - horaires marché Noël Montpellier
    - marché Noël Montpellier jours fermés
slug: marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions
status: published
publishedAt: 2026-10-29T08:29:37.657Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Montpellier
---
<!-- article-image-credit -->
*Photo: [Lucas Tabary-Maujean](https://commons.wikimedia.org/wiki/File:D%C3%A9coration_en_forme_darbre_au_march%C3%A9_de_No%C3%ABl_de_Montpellier_(PTX1008).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Le **marché de Noël de Montpellier 2026** doit se tenir sur la promenade royale du Peyrou **du vendredi 27 novembre à 10 h 30 au mercredi 30 décembre à 18 h**. L'entrée est gratuite. Pour une visite en famille, attention aux **quatre journées de fermeture** et aux manèges dont le programme définitif reste à confirmer.

## Dates et horaires: les jours où le marché est fermé

<!-- article-image-body:01 -->

![Esplanade de la promenade du Peyrou à Montpellier hors marché de Noël](/images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions-body-01.webp)

*Photo: [VTP Photographie](https://commons.wikimedia.org/wiki/File:Promenade_du_Peyrou_%C3%A0_Montpellier.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le dossier municipal de candidature pour 2026 annonce:

- **Du dimanche au jeudi:** 10 h 30 à 21 h 30.
- **Vendredi et samedi:** 10 h 30 à 22 h 30.
- **Fermeture complète:** les lundis **30 novembre, 7 décembre et 14 décembre**, ainsi que le **vendredi 25 décembre**.
- **Jeudi 24 décembre:** fermeture à **18 h**.
- **Mercredi 30 décembre:** dernier jour, fermeture à **18 h**.

La Ville précise que les dates et horaires peuvent encore évoluer à la marge. Si vous venez pour les illuminations, une visite en fin d'après-midi permet de profiter des décors sans devoir rester jusqu'à la fermeture.

## Manèges, Père Noël: que sait-on du programme 2026 ?

Le marché est prévu avec des chalets de cadeaux, d'artisanat et de restauration. **Aucun billet n'est nécessaire pour entrer.** Les achats et les attractions sont à prévoir séparément.

L'office de tourisme présente pour 2026 **un carrousel, un petit train et des chaises volantes à 3 € le ticket**, ainsi qu'un espace ludique gratuit, **la Forêt de Noël**. La Ville a cependant publié un appel à candidatures pour exploiter trois attractions: la sélection finale, les prix effectivement pratiqués et les éventuelles limites d'âge ou de taille ne sont pas encore confirmés dans un programme définitif. **Ne considérez donc pas les 3 € comme un tarif garanti pour votre date.**

L'office de tourisme évoque aussi des ateliers créatifs, une boîte aux lettres et des photos avec le Père Noël, mais les dates et créneaux précis du programme 2026 restent à vérifier avant de promettre une rencontre aux enfants.

## Accès au Peyrou, poussette et repas de bébé

<!-- article-image-body:02 -->

![Station de tramway Peyrou Arc de Triomphe à Montpellier en juillet 2021](/images/articles/2026/10/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Station_Tramway_Montpellier_Peyrou_Arc_Triomphe_-_Montpellier_(FR34)_-_2021-07-12_-_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Le marché se tient près de l'**Arc de Triomphe**, sur la promenade royale du Peyrou. L'arrêt de tramway indiqué par l'office de tourisme est **Peyrou - Arc de Triomphe, lignes 4 et 5**. Vérifiez les circulations le jour de votre visite.

Le parcours est en extérieur. Avec une poussette, les passages entre chalets peuvent être moins fluides aux heures d'affluence; un porte-bébé peut être plus pratique dans la foule. Prévoyez une protection contre la pluie et le froid.

**Toilettes, table à langer, micro-ondes et espace pour donner un biberon ou allaiter:** les équipements disponibles précisément sur le marché ne sont pas confirmés pour 2026. Les chalets de restauration annoncés ne garantissent ni chaise haute ni réchauffage des repas bébé. Emportez le nécessaire ou repérez une pause en intérieur.

## Passer une nuit à Montpellier avec les enfants

Pour un séjour incluant le marché, [l'Appart'City Confort Montpellier Saint-Roch sur Booking.com](https://www.booking.com/hotel/fr/appart-city-montpellier.fr.html) propose des appartements familiaux avec kitchenette et micro-ondes, desservis par ascenseur. L'Arc de Triomphe est indiqué à environ **20 minutes à pied**. Un lit bébé est proposé sur demande, sous réserve de disponibilité.

**À vérifier avant de réserver:** Booking.com indique un **dépôt de garantie de 250 € à l'arrivée, par carte bancaire**, avec des restrictions sur certaines cartes. Contrôlez aussi le prix total et la capacité exacte du logement pour votre famille.

Pour comparer les quartiers et les trajets sans voiture, notre guide [Montpellier ou Sète avec des enfants: où poser ses valises ?](/articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/) détaille les options.

Autre rendez-vous à ne pas confondre avec le marché: **Cœur de Ville en Lumières**, prévu du **12 au 14 novembre 2026**. Notre [guide de ces soirées de projections avec des enfants](/articles/evenements/coeur-de-ville-en-lumieres-2026-avec-des-enfants-comment-preparer-la-soiree-sans-voiture/) traite de cet événement distinct.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | Marché de Noël d’Orléans 2026 en famille: horaires, lieux et manèges | evenements | Orléans, Loiret, Centre-Val de Loire
- /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | Marché de Noël de Grenoble 2026 en famille: horaires et Père Noël | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/voyages/montpellier-ou-sete-sans-voiture-avec-des-enfants-ou-poser-ses-valises/ | Montpellier ou Sète sans voiture avec des enfants: où poser ses valises ? | voyages | Montpellier, Hérault, Occitanie
- /articles/bons-plans/city-card-montpellier-en-famille-quand-est-elle-vraiment-rentable/ | City Card Montpellier en famille: quand est-elle vraiment rentable? | bons-plans | Montpellier, Hérault, Occitanie
- /articles/evenements/coeur-de-ville-en-lumieres-2026-avec-des-enfants-comment-preparer-la-soiree-sans-voiture/ | Cœur de Ville en Lumières 2026 avec des enfants: comment préparer la soirée sans voiture? | evenements | Montpellier, Hérault, Occitanie
- /articles/sorties/planet-ocean-montpellier-en-famille-des-requins-aux-etoiles-en-une-visite/ | Planet Ocean Montpellier en famille: des requins aux étoiles en une visite | sorties | Montpellier, Hérault, Occitanie
- /articles/cuisine/ateliers-de-cuisine-pour-enfants-a-montpellier-ou-aller-selon-leur-age/ | Ateliers de cuisine pour enfants à Montpellier: où aller selon leur âge? | cuisine | Montpellier, Hérault, Occitanie
- /articles/evenements/abracada-bouh-2026-a-montpellier-animations-et-billets-en-famille/ | Abracada BOUH 2026 à Montpellier: programme et tarifs au château de Flaugergues | evenements | Montpellier, Hérault, Occitanie
- /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | Marché de Noël de Montpellier 2026 en famille: horaires, jours fermés et manèges | evenements | Montpellier, Hérault, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/parentalite/maisons-des-1000-jours-dans-l-herault-ou-trouver-un-accompagnement-gratuit/ | Maisons des 1000 jours dans l'Hérault: où trouver un accompagnement gratuit | parentalite | Montpellier, Hérault, Occitanie
- /articles/bons-plans/cantine-au-college-dans-l-herault-jusqu-a-3-60-d-aide-par-repas/ | Cantine au collège dans l'Hérault: jusqu'à 3,60 € d'aide par repas | bons-plans | Montpellier, Hérault, Occitanie
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie
- /articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/ | Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation | maison | Hérault, Occitanie
- /articles/parentalite/laep-dans-l-herault-jouer-avec-son-enfant-et-rencontrer-d-autres-parents/ | LAEP dans l'Hérault: jouer avec son enfant et rencontrer d'autres parents | parentalite | Hérault, Occitanie
- /articles/cuisine/moulin-du-mont-ramus-a-bessan-choisir-son-huile-d-olive-en-famille/ | Moulin du Mont Ramus à Bessan: choisir son huile d’olive en famille | cuisine | Bessan, Hérault, Occitanie
- /articles/evenements/grands-zyeux-p-tites-zoreilles-2026-quelles-seances-gratuites-avec-les-tout-petits/ | Grands Zyeux P'tites Zoreilles 2026: spectacles gratuits avec les tout-petits autour de Béziers | evenements | Béziers, Hérault, Occitanie
- /articles/evenements/chateau-des-ducs-de-bretagne-en-famille-a-nantes-remparts-gratuits-et-musee-gratuit-pour-les-enfants/ | Château des ducs de Bretagne en famille à Nantes: remparts gratuits et musée gratuit pour les enfants | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/a-dembeni-courir-marcher-et-faire-la-fete-en-famille-a-la-plage-d-iloni/ | À Dembéni, courir, marcher et faire la fête en famille à la plage d'Iloni | evenements | Dembéni, Mayotte, Mayotte
- /articles/evenements/oceanman-martinique-2027-en-famille-la-course-enfants-de-500-m-et-les-formats-pour-les-parents/ | OCEANMAN Martinique 2027 en famille: la course enfants de 500 m et les formats pour les parents | evenements | Martinique
- /articles/evenements/cayana-recuperata-a-remire-montjoly-raconter-aux-enfants-la-guyane-de-1676/ | Cayana Recuperata à Rémire-Montjoly: raconter aux enfants la Guyane de 1676 | evenements | Rémire-Montjoly, Guyane, Guyane

### Historique Radar lié

- refresh | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-11-17T19:34:24.194Z
- refresh | /articles/cuisine/moulin-du-mont-ramus-a-bessan-choisir-son-huile-d-olive-en-famille/ | 2026-11-09T23:32:58.789Z
- opportunity | /articles/evenements/marche-de-noel-de-montpellier-2026-en-famille-dates-fermetures-et-attractions/ | 2026-10-29T08:29:37.767Z
- opportunity | /articles/evenements/marche-de-noel-de-grenoble-2026-en-famille-quand-voir-le-pere-noel/ | 2026-10-29T00:28:19.695Z
- opportunity | /articles/evenements/noel-a-orleans-2026-en-famille-marches-horaires-et-maneges-apres-noel/ | 2026-10-25T07:29:47.050Z
- opportunity | /articles/evenements/grands-zyeux-p-tites-zoreilles-2026-quelles-seances-gratuites-avec-les-tout-petits/ | 2026-10-14T07:31:28.976Z
- opportunity | /articles/evenements/abracada-bouh-2026-a-montpellier-animations-et-billets-en-famille/ | 2026-10-13T20:41:25.500Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
