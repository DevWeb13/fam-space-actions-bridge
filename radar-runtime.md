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
title: "Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel"
subtitle: Char à voile dès 8 ans, tarifs et escapade à Dol-de-Bretagne
summary: Préparez une initiation au char à voile à Cherrueix dès 8 ans, estimez votre budget et découvrez la baie du Mont-Saint-Michel en famille.
slug: cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel
status: published
publishedAt: 2026-11-23T22:02:40+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Cherrueix
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|cherrueix|cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel|2026
  keywords:
    - Cherrueix en famille
    - char à voile baie du Mont-Saint-Michel
    - Dol-de-Bretagne avec enfants
image:
  src: /images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel.webp
  alt: Pré salé de la baie du Mont-Saint-Michel photographié depuis le GR34 à Cherrueix
sources:
  - title: Char en Baie - Séances de char à voile
    url: https://www.charenbaie.fr/activites/char-%C3%A0-voile
  - title: Office de tourisme Saint-Malo Baie du Mont-Saint-Michel - Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/
  - title: Office de tourisme - Formules Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3708155/
  - title: Office de tourisme - Plage de la Grève à Hirel
    url: https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/
  - title: Office de tourisme - Dol La Mystérieuse, circuit adapté
    url: https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/
  - title: Office de tourisme - Cathédrale Saint-Samson
    url: https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/
affiliate:
  enabled: true
  type: travel
  destination: Cherrueix
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/index.md
  targetSha: e45ff2c30fcb575819749018aaed588463eb16c2
  targetUrl: /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/
  decision: Savoir dès quel âge les enfants peuvent faire du char à voile à Cherrueix, combien coûte une séance selon la taille du groupe, et comment réserver sans confondre conditions de roulage et dangers d'une promenade libre sur la grève.
  affiliationPotential: Conserver les deux hébergements existants à Cherrueix, une maison familiale sur Abritel vérifiée et Chez Maria sur Booking.com dont la fiche est accessible sous réserve de vérification des disponibilités; aucune billetterie d'activité sur un partenaire affilié identifiée.
  gsc:
    retrievedAt: 2026-12-05T07:31:59.238Z
    dataThrough: 2026-12-03
    signal: uncertain
    basis: "Visibilité récente : 44 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-25
    peakEnd: 2026-11-27
    recentStart: 2026-12-01
    recentEnd: 2026-12-03
    peakImpressions: 44
    recentImpressions: 5
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.027
    focusQueries:
      - centre de char à voile char en baie
      - char en baie
      - char à voile cherrueix
      - char a voile cherrueix
      - char à voile mont saint michel
---

<!-- article-image-credit -->
*Photo: [Faustavigilia](https://commons.wikimedia.org/wiki/File:Paysage_de_la_baie_du_Mont_Saint_Michel_%C3%A0_partir_de_Cherrueix.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Cherrueix, sur la côte bretonne de la baie du Mont-Saint-Michel, les grandes étendues de sable offrent un cadre spectaculaire pour découvrir le char à voile. Assis dans un petit véhicule à trois roues propulsé par le vent, on apprend à manœuvrer sous la conduite d'un moniteur. Voici comment préparer cette sortie en famille et la prolonger sans prendre de risques sur l'estran.

## Découvrir le char à voile à Cherrueix

<!-- article-image-body:01 -->

![Exemple de pratique du char à voile sur la plage de Cabourg, en Normandie](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-01.webp)

*Photo: [Jmdigne](https://commons.wikimedia.org/wiki/File:Cabourg_-_Char_%C3%A0_Voile.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Au **1 rue de la Plage**, le centre [Char en Baie](https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/) propose des séances d'initiation et de perfectionnement. Les débutants découvrent comment orienter la voile, diriger le char et ralentir.

La [séance découverte de Char en Baie](https://www.charenbaie.fr/activites/char-%C3%A0-voile) comprend **1 h 30 de roulage**, avec un moniteur diplômé, le matériel, le casque et l'assurance responsabilité civile. Les tarifs affichés sont de 34 € par personne au tarif individuel, 32 € de 4 à 7 participants et 30 € au-delà de 8 participants. Pour quatre personnes, comptez ainsi 128 €. Pour exactement huit participants, demandez confirmation du tarif. L'office de tourisme mentionne également des formules de 2 h: vérifiez la durée et le prix de la prestation choisie.

Le centre propose des initiations toute l'année, généralement l'après-midi, sans fixer les séances en fonction des horaires de marée. Le vent et les conditions de pratique restent déterminants. Consultez les disponibilités en ligne et demandez les modalités de report ou d'annulation. Le règlement s'effectue sur place, notamment par carte ou chèques-vacances.

## Quel âge pour les enfants et quel équipement prévoir ?

L'initiation est accessible **dès 8 ans**, selon le centre. **Indiquez l'âge et la taille de chaque enfant avant de réserver** pour vérifier le matériel adapté et les conditions d'accompagnement. Le centre dispose notamment de chars monoplaces et biplaces, sans que cela garantisse automatiquement une formule adulte-enfant pour toutes les séances.

Des équipements et un accompagnement adaptés aux personnes en situation de handicap sont annoncés. Le centre indique que ses locaux sont accessibles et que la zone de pratique est accessible par une cale. Pour des besoins particuliers, faites confirmer les conditions exactes de la séance.

Prévoyez des chaussures fermées, un pantalon confortable et un coupe-vent: le sable peut être projeté et l'air reste frais même sous le soleil. Le casque figure parmi les équipements inclus dans le tarif indiqué.

## Admirer la baie en restant prudent

Les conditions d'une séance encadrée ne sont pas celles d'une promenade libre sur l'estran. Après la séance, profitez du front de mer de Cherrueix pour observer les paysages changeants de la baie. À marée basse, le sable semble s'étendre à perte de vue.

**Ne vous aventurez pas sur la grève sans guide qualifié.** La remontée de la mer, les chenaux et les zones de sol instable peuvent surprendre. Restez sur les promenades et chemins autorisés. À proximité, la [plage de la Grève à Hirel](https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/) est également signalée comme peu adaptée à la baignade en raison des fortes marées et du retrait important de la mer.

Avec de jeunes enfants, une courte promenade et un goûter face à la baie suffisent à prolonger agréablement l'activité.

## Une escapade à Dol-de-Bretagne

<!-- article-image-body:02 -->

![Vue extérieure de la cathédrale Saint-Samson de Dol-de-Bretagne](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-02.webp)

*Photo: [Chris06](https://commons.wikimedia.org/wiki/File:Cathedrale_Saint-Samson_de_Dol-de-Bretagne_(1).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

À l'intérieur des terres, Dol-de-Bretagne permet de varier les découvertes. Ses maisons anciennes et sa cathédrale offrent un contraste avec les grands espaces du littoral.

Le circuit [« Dol La Mystérieuse », en version adaptée](https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/) propose une balade de **1,4 km** dans le centre historique. Attention: malgré son intitulé, le parcours présente des pentes et des dévers qui peuvent compliquer le passage en fauteuil roulant.

La [cathédrale Saint-Samson](https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/) est une autre halte intéressante pour observer les vitraux et l'architecture. L'accès peut être limité pendant les offices.

## Organiser une journée ou un week-end

**En une journée**, réservez d'abord le char à voile, puis adaptez la suite à l'horaire confirmé. Une promenade sur le front de mer est facile à prévoir; Dol-de-Bretagne peut compléter le programme si le temps et l'énergie des enfants le permettent.

**Sur deux jours**, consacrez une journée à Cherrueix et une autre à Dol-de-Bretagne ou aux chemins aménagés du littoral. En cas d'annulation du char à voile, privilégiez le patrimoine de Dol plutôt qu'une exploration improvisée de l'estran.

### Dormir près de la baie

Pour prolonger le séjour, la [maison familiale à Cherrueix proposée sur Abritel](https://www.abritel.fr/location-vacances/p948780) constitue une piste pour un groupe souhaitant cuisiner sur place. Autre possibilité, [Chez Maria sur Booking.com](https://www.booking.com/hotel/fr/chez-maria-cherrueix.fr.html), une autre piste de location à Cherrueix, dont les équipements sont à confirmer sur la fiche. Vérifiez la capacité, les dates et les conditions de chaque hébergement au moment de réserver.

## Avant de partir

Si vous arrivez par le train à Dol-de-Bretagne, prévoyez le transfert jusqu'à Cherrueix: la gare n'est pas au pied du centre et une correspondance locale ne doit pas être supposée disponible à l'heure de la séance.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/index.md

---
title: "Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel"
subtitle: Une initiation sur la grève, une balade face à la baie et une escapade à Dol-de-Bretagne
summary: À Cherrueix, initiez-vous au char à voile en famille, découvrez les précautions à prendre dans la baie et prolongez la sortie à Dol-de-Bretagne.
slug: cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel
status: published
publishedAt: 2026-11-23T22:02:40+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Cherrueix
  department: Ille-et-Vilaine
  region: Bretagne
topic:
  key: voyages|cherrueix|cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel|2026
  keywords:
    - Cherrueix en famille
    - char à voile baie du Mont-Saint-Michel
    - Dol-de-Bretagne avec enfants
image:
  src: "/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel.webp"
  alt: "Pré salé de la baie du Mont-Saint-Michel photographié depuis le GR34 à Cherrueix"
sources:
  - title: Office de tourisme Saint-Malo Baie du Mont-Saint-Michel - Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/
  - title: Office de tourisme - Formules Char en Baie
    url: https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3708155/
  - title: Office de tourisme - Plage de la Grève à Hirel
    url: https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/
  - title: Office de tourisme - Dol La Mystérieuse, circuit adapté
    url: https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/
  - title: Office de tourisme - Cathédrale Saint-Samson
    url: https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/
affiliate:
  enabled: true
  type: travel
  destination: Cherrueix
---
<!-- article-image-credit -->
*Photo: [Faustavigilia](https://commons.wikimedia.org/wiki/File:Paysage_de_la_baie_du_Mont_Saint_Michel_%C3%A0_partir_de_Cherrueix.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Cherrueix, sur la côte bretonne de la baie du Mont-Saint-Michel, les grandes étendues de sable offrent un cadre spectaculaire pour découvrir le char à voile. Assis dans un petit véhicule à trois roues propulsé par le vent, on apprend à manœuvrer sous la conduite d'un moniteur. Voici comment préparer cette sortie en famille et la prolonger sans prendre de risques sur l'estran.

## Découvrir le char à voile à Cherrueix

<!-- article-image-body:01 -->

![Exemple de pratique du char à voile sur la plage de Cabourg, en Normandie](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-01.webp)

*Photo: [Jmdigne](https://commons.wikimedia.org/wiki/File:Cabourg_-_Char_%C3%A0_Voile.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Au **1 rue de la Plage**, le centre [Char en Baie](https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/) propose des séances d'initiation et de perfectionnement. Les débutants découvrent comment orienter la voile, diriger le char et ralentir.

Selon la [fiche touristique des formules](https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3708155/), les séances découvertes durent **1 h 30 ou 2 h**. Pour 1 h 30, le tarif affiché pour 2026 est de **30 à 34 €**, matériel, casque, encadrement et assurance responsabilité civile compris. Confirmez le prix de la formule choisie avant de réserver.

Le centre annonce une activité toute l'année, mais les séances dépendent du vent, de l'état de la plage et des marées. Un accueil ouvert ne garantit donc pas un départ à l'heure souhaitée. Demandez les modalités de report ou d'annulation.

## Quel âge pour les enfants et quel équipement prévoir ?

La fiche de Char en Baie ne précise pas d'âge minimum unique. **Indiquez l'âge et la taille de chaque enfant avant de réserver** pour vérifier le matériel adapté et les conditions d'accompagnement. Le centre dispose notamment de chars monoplaces et biplaces, sans que cela garantisse automatiquement une formule adulte-enfant pour toutes les séances.

Des équipements et un accompagnement adaptés aux personnes en situation de handicap sont annoncés. Le centre indique que ses locaux sont accessibles et que la zone de pratique est accessible par une cale. Pour des besoins particuliers, faites confirmer les conditions exactes de la séance.

Prévoyez des chaussures fermées, un pantalon confortable et un coupe-vent: le sable peut être projeté et l'air reste frais même sous le soleil. Le casque figure parmi les équipements inclus dans le tarif indiqué.

## Admirer la baie en restant prudent

Après la séance, profitez du front de mer de Cherrueix pour observer les paysages changeants de la baie. À marée basse, le sable semble s'étendre à perte de vue.

**Ne vous aventurez pas sur la grève sans guide qualifié.** La remontée de la mer, les chenaux et les zones de sol instable peuvent surprendre. Restez sur les promenades et chemins autorisés. À proximité, la [plage de la Grève à Hirel](https://www.saint-malo-tourisme.com/offres/plage-de-la-greve-hirel-fr-3645957/) est également signalée comme peu adaptée à la baignade en raison des fortes marées et du retrait important de la mer.

Avec de jeunes enfants, une courte promenade et un goûter face à la baie suffisent à prolonger agréablement l'activité.

## Une escapade à Dol-de-Bretagne

<!-- article-image-body:02 -->

![Vue extérieure de la cathédrale Saint-Samson de Dol-de-Bretagne](/images/articles/2026/11/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel-body-02.webp)

*Photo: [Chris06](https://commons.wikimedia.org/wiki/File:Cathedrale_Saint-Samson_de_Dol-de-Bretagne_(1).jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

À l'intérieur des terres, Dol-de-Bretagne permet de varier les découvertes. Ses maisons anciennes et sa cathédrale offrent un contraste avec les grands espaces du littoral.

Le circuit [« Dol La Mystérieuse », en version adaptée](https://www.saint-malo-tourisme.com/offres/circuit-adapte-dol-la-mysterieuse-dol-de-bretagne-fr-3645483/) propose une balade de **1,4 km** dans le centre historique. Attention: malgré son intitulé, le parcours présente des pentes et des dévers qui peuvent compliquer le passage en fauteuil roulant.

La [cathédrale Saint-Samson](https://www.saint-malo-tourisme.com/offres/cathedrale-saint-samson-dol-de-bretagne-fr-3646261/) est une autre halte intéressante pour observer les vitraux et l'architecture. L'accès peut être limité pendant les offices.

## Organiser une journée ou un week-end

**En une journée**, réservez d'abord le char à voile, puis adaptez la suite à l'horaire confirmé. Une promenade sur le front de mer est facile à prévoir; Dol-de-Bretagne peut compléter le programme si le temps et l'énergie des enfants le permettent.

**Sur deux jours**, consacrez une journée à Cherrueix et une autre à Dol-de-Bretagne ou aux chemins aménagés du littoral. En cas d'annulation du char à voile, privilégiez le patrimoine de Dol plutôt qu'une exploration improvisée de l'estran.

### Dormir près de la baie

Pour prolonger le séjour, la [maison familiale à Cherrueix proposée sur Abritel](https://www.abritel.fr/location-vacances/p948780) constitue une piste pour un groupe souhaitant cuisiner sur place. Autre possibilité, [Chez Maria sur Booking.com](https://www.booking.com/hotel/fr/chez-maria-cherrueix.fr.html), une maison de vacances en bord de baie avec deux chambres, cuisine et parking. Vérifiez la capacité, les dates et les conditions de chaque hébergement au moment de réserver.

## Avant de partir

Confirmez auprès de [Char en Baie](https://www.saint-malo-tourisme.com/offres/centre-de-char-a-voile-char-en-baie-cherrueix-fr-3645877/) le créneau, les conditions météo, le tarif, l'âge accepté pour chaque enfant et les possibilités de report.

Si vous arrivez par le train à Dol-de-Bretagne, prévoyez le transfert jusqu'à Cherrueix: la gare n'est pas au pied du centre et une correspondance locale ne doit pas être supposée disponible à l'heure de la séance.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/bons-plans/le-mont-saint-michel-en-famille-a-petit-prix-en-automne-et-en-hiver/ | Le Mont-Saint-Michel en famille à petit prix en automne et en hiver | bons-plans | Le Mont-Saint-Michel, Manche, Normandie
- /articles/evenements/terra-aletia-saint-malo-famille-2026/ | Terra Aletia 2026 à Saint-Malo: un voyage immersif dans l’univers des corsaires | evenements | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/mont-saint-michel-en-famille-en-2026-une-journee-ou-un-week-end-ou-dormir-et-quel-budget-prevoir/ | Mont-Saint-Michel en famille en 2026: une journée ou un week-end, où dormir et quel budget prévoir | voyages | Le Mont-Saint-Michel, Manche, Normandie
- /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | Bâtiment B à Saint-Denis: découvrir le street art en famille | evenements | Saint-Denis, La Réunion, La Réunion
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | Musée Maurice Denis en famille: découvrir les Nabis à Saint-Germain-en-Laye | evenements | Saint-Germain-en-Laye, Yvelines, Île-de-France
- /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | Près de Saint-Florent, découvrir la Corse en ULM avec un ado | voyages | Haute-Corse, Corse
- /articles/voyages/cherrueix-en-famille-decouvrir-le-char-a-voile-dans-la-baie-du-mont-saint-michel/ | Cherrueix en famille: découvrir le char à voile dans la baie du Mont-Saint-Michel | voyages | Cherrueix, Ille-et-Vilaine, Bretagne
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/sorties/espace-des-sciences-a-rennes-avec-des-enfants-expositions-experiences-et-planetarium/ | Espace des sciences à Rennes avec des enfants: expositions, expériences et planétarium | sorties | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | Luminéales du Thabor 2026 à Rennes: tarifs, horaires et visite en famille | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/bons-plans/fougeres-en-famille-a-petit-prix-chateau-coursive-et-balade-gratuite/ | Fougères en famille à petit prix: château, Coursive et balade gratuite | bons-plans | Fougères, Ille-et-Vilaine, Bretagne
- /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | LAEP à Rennes: où jouer gratuitement avec son enfant? | parentalite | Rennes, Ille-et-Vilaine, Bretagne
- /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | Parc en Folie 2026 à Rennes: tarifs, espace 0-3 ans et infos pratiques en famille | sorties | Bruz, Ille-et-Vilaine, Bretagne
- /articles/cuisine/ferme-marine-de-cancale-avec-des-enfants-quelle-visite-choisir-a-la-toussaint-2026/ | Ferme Marine de Cancale avec des enfants: quelle visite choisir à la Toussaint 2026? | cuisine | Cancale, Ille-et-Vilaine, Bretagne
- /articles/maison/ecotravo-a-rennes-metropole-qui-peut-obtenir-jusqu-a-15-000-pour-renover-sa-maison/ | écoTravo à Rennes Métropole: qui peut obtenir jusqu'à 15 000 € pour rénover sa maison? | maison | Rennes, Ille-et-Vilaine, Bretagne
- /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | Rennes avec des enfants: transports gratuits avant 12 ans, comment ça marche? | vie-pratique | Rennes, Ille-et-Vilaine, Bretagne
- /articles/voyages/le-hameau-duboeuf-en-famille-collections-cinemas-et-spectacle-de-la-gare/ | Le Hameau Dubœuf en famille: collections, cinémas et spectacle de la Gare | voyages | Romanèche-Thorins, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/voyages/chateau-de-montsoreau-en-famille-entre-loire-et-art-contemporain/ | Château de Montsoreau en famille: entre Loire et art contemporain | voyages | Montsoreau, Maine-et-Loire, Pays de la Loire
- /articles/voyages/ilet-chancel-en-famille-kayak-iguanes-et-vestiges/ | Îlet Chancel en famille: kayak, iguanes et vestiges | voyages | Le Robert, Martinique, Martinique
- /articles/voyages/iles-du-salut-depuis-kourou-visiter-l-ile-royale-en-famille/ | Îles du Salut depuis Kourou: visiter l'île Royale en famille | voyages | Guyane, Guyane

### Historique Radar lié

- refresh | /articles/evenements/batiment-b-a-saint-denis-decouvrir-le-street-art-en-famille/ | 2026-11-16T22:34:32.585Z
- refresh | /articles/parentalite/laep-a-rennes-ou-jouer-gratuitement-avec-son-enfant/ | 2026-11-09T04:33:48.646Z
- opportunity | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-10-31T19:33:18.323Z
- refresh | /articles/evenements/les-lumineales-du-thabor-2026-a-rennes-tarifs-et-visite-en-famille/ | 2026-11-16T15:57:24.274Z
- opportunity | /articles/sorties/parc-en-folie-2026-a-rennes-billet-en-ligne-ou-sur-place-quelle-formule-choisir-en-famille/ | 2026-10-07T09:18:46.414Z
- refresh | /articles/voyages/pres-de-saint-florent-decouvrir-la-corse-en-ulm-avec-un-ado/ | 2026-12-03T13:33:13.984Z
- refresh | /articles/vie-pratique/rennes-avec-des-enfants-les-transports-sont-gratuits-avant-12-ans-mais-pas-sans-carte/ | 2026-11-19T15:28:48.214Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
