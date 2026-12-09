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
title: "Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ?"
subtitle: Billets gratuits, tarifs jumelés et créneaux à réserver selon l'âge des visiteurs
summary: Calculez le prix des deux monuments, réservez les gratuités même pour les bébés et préparez une demi-journée avec vos enfants sur l'île de la Cité.
slug: sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir
status: published
publishedAt: 2026-11-24T11:02:10+01:00
updatedAt: null
category: bons-plans
readingTime: 5
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: bons-plans|paris|sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir|2026
  keywords:
    - Sainte-Chapelle Conciergerie famille
    - billet jumelé Paris
    - monuments gratuits enfants Paris
image:
  src: /images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir.webp
  alt: La Conciergerie illuminée au bord de la Seine à Paris
sources:
  - title: "Sainte-Chapelle: informations pratiques"
    url: https://www.sainte-chapelle.fr/visiter/informations-pratiques
  - title: "Sainte-Chapelle: FAQ"
    url: https://www.sainte-chapelle.fr/visiter/faq
  - title: "Sainte-Chapelle: en famille"
    url: https://www.sainte-chapelle.fr/visiter/en-famille
  - title: "Conciergerie: informations pratiques"
    url: https://www.paris-conciergerie.fr/visiter/informations-pratiques
  - title: "Conciergerie: HistoPad"
    url: https://www.paris-conciergerie.fr/decouvrir/histopad
  - title: "Conciergerie: dossier de presse, offre de visite"
    url: https://www.paris-conciergerie.fr/content/download/9935950/file_fr/CP%20La%20naissance%20des%20vagues.pdf?inLanguage=fre-FR&version=2
  - title: "Conciergerie: en famille"
    url: https://www.paris-conciergerie.fr/es/visite/in-family
  - title: "Royal Saint Michel: chambres"
    url: https://www.hotelroyalsaintmichel.com/chambres
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(11)/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/index.md
  targetSha: 900a665a0307ab3c498eabab78f1800150cc7580
  targetUrl: /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/
  decision: Savoir qui entre gratuitement, quels billets et créneaux réserver pour chaque membre de la famille et combien coûte réellement la visite des deux monuments.
  affiliationPotential: Conserver le billet jumelé Tiqets pour les visiteurs payants et le Royal Saint Michel sur Booking pour un séjour; réserver les gratuités via le circuit officiel nécessaire.
  gsc:
    retrievedAt: 2026-12-09T08:49:49.706Z
    dataThrough: 2026-12-07
    signal: uncertain
    basis: "Visibilité récente : 88 impressions sur trois jours, puis 15 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-05
    recentEnd: 2026-12-07
    peakImpressions: 88
    recentImpressions: 15
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.292
    focusQueries:
      - sainte-chapelle billet gratuit
      - billet sainte chapelle
      - sainte chapelle billet gratuit
      - visite sainte chapelle et conciergerie
      - billet conciergerie et sainte chapelle
---

Sur l'île de la Cité, la Sainte-Chapelle et la Conciergerie racontent deux histoires complémentaires de l'ancien palais royal: les vitraux gothiques d'un côté, les salles médiévales et les prisons révolutionnaires de l'autre. Les enfants entrent gratuitement en visite libre, mais il faut prévoir leur billet, même pour un bébé.

## Qui doit payer et quel billet choisir ?

Les tarifs officiels vérifiés le 9 décembre 2026 distinguent deux catégories de visiteurs payants:

- Sainte-Chapelle seule: 16 € pour les ressortissants de l'Espace économique européen (EEE) et ses résidents réguliers depuis plus de quatre mois; 22 € pour les autres.
- Conciergerie seule: 13 €.
- Billet jumelé: 23 € au tarif EEE, 30 € sinon.

Pour deux adultes au tarif EEE et deux enfants mineurs, comptez **46 € au lieu de 58 €** avec des entrées séparées. Pour deux adultes hors EEE et deux mineurs, comptez **60 € au lieu de 70 €**.

Pour les visiteurs payants, comparez le prix final du [billet combiné Sainte-Chapelle et Conciergerie sur Tiqets](https://www.tiqets.com/fr/activites-attractions-paris-c66746/billets-pour-sainte-chapelle-conciergerie-billet-d-entree-p974486/) à ces tarifs de référence. Sélectionnez la catégorie correspondant à votre situation: un mauvais choix peut entraîner un supplément. Le billet Tiqets n'est ni remboursable ni modifiable.

La gratuité en visite libre concerne notamment les moins de 18 ans hors groupes, les 18-25 ans ressortissants de l'Union européenne ou résidents réguliers non européens en France, les personnes handicapées et leur accompagnateur, ainsi que les demandeurs d'emploi munis des justificatifs requis. Pour ces derniers, prévoyez une attestation valide et une pièce d'identité.

## Réserver les gratuités et les créneaux

Pour les enfants, y compris les tout-petits, sélectionnez le billet gratuit correspondant via la [FAQ et la billetterie officielle de la Sainte-Chapelle](https://www.sainte-chapelle.fr/visiter/faq). Réservez le même créneau que les adultes et apportez les justificatifs d'âge ou d'éligibilité. Les titulaires du Paris Museum Pass doivent également réserver leur horaire et présenter leur pass au contrôle.

Le créneau du billet jumelé concerne la Sainte-Chapelle uniquement. Avec Tiqets, la Conciergerie se visite le même jour, avant ou après. Présentez-vous à l'heure prévue, sans arriver en avance dans la file: la FAQ officielle prévoit une tolérance de 30 minutes après le créneau, mais les contrôles peuvent occasionner de l'attente.

## Dimanches gratuits, Navigo et billets de train

La Sainte-Chapelle est gratuite le premier dimanche de chaque mois de novembre à mars, sans réservation possible. La Conciergerie indique janvier, février, mars et novembre sur sa page pratique, sans mentionner décembre. Vérifiez son calendrier avant de compter sur la gratuité des deux monuments.

Avec un Pass Navigo éligible à l'offre Culture, le billet jumelé coûte 20 € au tarif EEE ou 26 € sinon. Sur présentation d'un billet TGV INOUI ou Intercités datant de moins de cinq jours, les entrées individuelles reviennent à 13 € ou 18 € pour la Sainte-Chapelle et à 11,50 € pour la Conciergerie. Comparez les totaux sans présumer que les réductions se cumulent.

Si votre réduction n'est pas proposée en ligne, la FAQ de la Sainte-Chapelle indique de réserver un créneau avec l'option « J'ai déjà un billet », puis de payer sur place.

## Que découvrir avec les enfants ?

<!-- article-image-body:02 -->

![Voûtes et colonnes de la salle des Gens d’Armes de la Conciergerie à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-02.webp)

*Photo: [Jean-Pierre Dalbéra from Paris, France](https://commons.wikimedia.org/wiki/File:La_salle_des_gens_d%27armes_de_la_Conciergerie,_Paris_2018.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Vitraux de la Sainte-Chapelle à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-01.webp)

*Photo: [GruntXIII](https://commons.wikimedia.org/wiki/File:La-Sainte-Chapelle-interior.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

À la Sainte-Chapelle, montez dans la chapelle haute pour observer les vitraux. Demandez à l'entrée le livret gratuit de Rémi, apprenti verrier, destiné aux 6-12 ans, et emportez un stylo.

À la Conciergerie, les salles médiévales et le parcours consacré à la Révolution et à Marie-Antoinette complètent la visite, notamment pour les enfants qui étudient cette période à l'école. Le [HistoPad](https://www.paris-conciergerie.fr/decouvrir/histopad), inclus dans le droit d'entrée ordinaire, permet de retrouver les décors disparus en 3D et de participer à une chasse au trésor virtuelle.

Les deux monuments proposent aussi des activités à certaines dates, notamment pendant les vacances scolaires: ateliers pour les 3-6 ans et les 6-12 ans, visites contées pour les 6-12 ans et visites thématiques dès 7 ans. Les pages familiales annoncent 14 € par adulte et 8 € par enfant. Vérifiez le prix et l'âge de chaque séance avant de réserver: la gratuité de la visite libre ne s'étend pas automatiquement aux ateliers. Consultez les programmes [de la Sainte-Chapelle](https://www.sainte-chapelle.fr/visiter/en-famille) et [de la Conciergerie](https://www.paris-conciergerie.fr/es/visite/in-family).

## Organiser les deux visites dans une demi-journée

Prévoyez environ trois heures, dont une heure à une heure et demie pour la Conciergerie, avec une marge pour les contrôles et une pause.

La Sainte-Chapelle ouvre de 9 h à 19 h d'avril à septembre et de 9 h à 17 h d'octobre à mars, avec dernière admission une demi-heure avant la fermeture. Elle ferme les 1er janvier, 1er mai et 25 décembre.

La Conciergerie ouvre de 9 h 30 à 18 h, sauf les 1er mai et 25 décembre. Sa page pratique indique une dernière entrée à 17 h 30, contre 17 h 15 dans la FAQ de la Sainte-Chapelle. Mieux vaut arriver avant 17 h, et suffisamment avant **16 h 15** si vous souhaitez obtenir le HistoPad, conformément à l'horaire le plus prudent publié par le monument. La salle des gardes reste signalée inaccessible depuis le 4 novembre en raison de fouilles.

## Poussettes, toilettes et accessibilité

Les deux monuments se trouvent dans le périmètre du palais de justice. Les contrôles sont obligatoires, même avec un billet réservé. Laissez les grosses valises, les objets coupants, les contenants en verre et les trottinettes à votre hébergement ou dans une consigne extérieure: la Sainte-Chapelle ne dispose pas de vestiaire pour ces objets.

À la Sainte-Chapelle, privilégiez le porte-bébé. Les poussettes pliables passent par l'entrée habituelle puis sont déposées auprès d'un agent. Pour une poussette non pliable, la page familiale indique de se présenter à la grille du 6 boulevard du Palais, sauf les dimanches et jours fériés où l'entrée habituelle s'applique. Les poussettes ne montent pas en chapelle haute. Des toilettes sont accessibles dans la cour du palais après le contrôle, avant d'entrer dans le monument.

À la Conciergerie, choisissez une petite poussette pliable compatible avec les contrôles. Il faudra la porter dans les escaliers et la déposer pour parcourir l'étage révolutionnaire. Des sièges et une table à langer sont disponibles; prévoyez le goûter à l'extérieur.

La Conciergerie n'est pas équipée d'un accès PMR. À la Sainte-Chapelle, les visiteurs ayant des difficultés à marcher peuvent demander aux agents l'accès à l'ascenseur pour éviter les 33 marches de la chapelle haute. En hiver, gardez vos manteaux: la chapelle n'est pas chauffée.

## Rejoindre l'île de la Cité et dormir à proximité

Descendez à Cité (métro 4) ou à Saint-Michel (RER B ou C). Pour choisir les titres de transport de chaque membre de la famille, consultez notre [guide du métro parisien avec des enfants](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/).

Pour un week-end, les [chambres familiales du Royal Saint Michel](https://www.booking.com/hotel/fr/royal-saint-michel.fr.html), à quelques minutes à pied, proposent des configurations pour quatre ou cinq personnes. Vérifiez les disponibilités, les tarifs et les conditions d'annulation pour vos dates.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(11)/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/index.md

---
title: "Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ?"
subtitle: Gratuités, réductions et idées pour découvrir deux monuments de l'île de la Cité
summary: Comparez les billets de la Sainte-Chapelle et de la Conciergerie, profitez des gratuités et préparez une demi-journée culturelle avec vos enfants.
slug: sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir
status: published
publishedAt: 2026-11-24T11:02:10+01:00
updatedAt: null
category: bons-plans
readingTime: 5
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: bons-plans|paris|sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir|2026
  keywords:
    - Sainte-Chapelle Conciergerie famille
    - billet jumelé Paris
    - monuments gratuits enfants Paris
image:
  src: "/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir.webp"
  alt: "La Conciergerie illuminée au bord de la Seine à Paris"
sources:
  - title: "Sainte-Chapelle: informations pratiques"
    url: https://www.sainte-chapelle.fr/visiter/informations-pratiques
  - title: "Sainte-Chapelle: FAQ"
    url: https://www.sainte-chapelle.fr/visiter/faq
  - title: "Sainte-Chapelle: en famille"
    url: https://www.sainte-chapelle.fr/visiter/en-famille
  - title: "Conciergerie: informations pratiques"
    url: https://www.paris-conciergerie.fr/visiter/informations-pratiques
  - title: "Conciergerie: HistoPad"
    url: https://www.paris-conciergerie.fr/en/discover/histopad
  - title: "Royal Saint Michel: chambres"
    url: https://www.hotelroyalsaintmichel.com/chambres
affiliate:
  enabled: true
  type: travel
  destination: Paris
---

Sur l'île de la Cité, au cœur de Paris, la Sainte-Chapelle et la Conciergerie racontent deux histoires complémentaires de l'ancien palais royal. La première émerveille par ses vitraux gothiques, tandis que la seconde permet de découvrir la vie médiévale et les prisons de la Révolution française. Les deux monuments sont voisins et les enfants peuvent y entrer gratuitement en visite libre.

## Quel billet acheter pour économiser ?

Les tarifs officiels de la Sainte-Chapelle et de la Conciergerie permettent de comparer trois possibilités. Voici les prix individuels relevés le 24 novembre 2026:

- Sainte-Chapelle seule: 16 € pour les ressortissants de l'Espace économique européen (EEE) ou les personnes qui y résident régulièrement depuis plus de quatre mois, 22 € pour les autres visiteurs.
- Conciergerie seule: 13 €.
- Billet pour les deux monuments: respectivement 23 € ou 30 €.

Pour deux adultes bénéficiant du tarif EEE et deux enfants mineurs, la visite des deux monuments revient donc à 46 € au lieu de 58 € avec des entrées séparées. Pour les adultes payants, comparez ce tarif au [billet combiné Sainte-Chapelle et Conciergerie sur Tiqets](https://www.tiqets.com/fr/activites-attractions-paris-c66746/billets-pour-sainte-chapelle-conciergerie-billet-d-entree-p974486/), qui comprend le HistoPad. Comparez le prix final avant de réserver, notamment si vous bénéficiez du tarif EEE de 23 €, proposé par la billetterie officielle de la Sainte-Chapelle. Les billets gratuits des enfants doivent être réservés auprès du monument.

Les mineurs bénéficient de la gratuité hors groupes. Celle-ci concerne également les jeunes de 18 à 25 ans ressortissants de l'Union européenne ou résidents réguliers non européens en France. D'autres exonérations existent, notamment pour les personnes handicapées et leur accompagnateur ainsi que les demandeurs d'emploi munis des justificatifs requis. Consultez les conditions officielles indiquées dans les sources avant de réserver.

## Dimanches gratuits, Navigo et billets de train

La Sainte-Chapelle ouvre gratuitement le premier dimanche de chaque mois de novembre à mars. Sa FAQ précise que ces journées fonctionnent sans réservation. La Conciergerie annonce également cette gratuité en novembre, janvier, février et mars, mais sa page pratique ne mentionne pas décembre. Vérifiez donc les deux calendriers avant de prévoir une sortie gratuite commune.

Avec un Pass Navigo éligible à l'offre Culture, le billet jumelé revient à 20 € au tarif EEE ou 26 € pour les autres visiteurs. Un voyage récent en TGV INOUI ou Intercités peut aussi donner droit à une réduction: sur présentation d'un billet de moins de cinq jours, la Sainte-Chapelle coûte respectivement 13 € ou 18 €, et la Conciergerie 11,50 €. Comparez ces réductions au billet jumelé plutôt que de supposer qu'elles sont cumulables.

Si une réduction partenaire n'est pas disponible en ligne, la FAQ de la Sainte-Chapelle indique comment réserver un créneau avant de régler sur place.

## Que découvrir avec les enfants ?

<!-- article-image-body:02 -->

![Voûtes et colonnes de la salle des Gens d’Armes de la Conciergerie à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-02.webp)

*Photo: [Jean-Pierre Dalbéra from Paris, France](https://commons.wikimedia.org/wiki/File:La_salle_des_gens_d%27armes_de_la_Conciergerie,_Paris_2018.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Vitraux de la Sainte-Chapelle à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-01.webp)

*Photo: [GruntXIII](https://commons.wikimedia.org/wiki/File:La-Sainte-Chapelle-interior.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

À la Sainte-Chapelle, prenez le temps de monter dans la chapelle haute et de regarder les vitraux. Avec les enfants de 6 à 12 ans, demandez le livret gratuit consacré à Rémi, un apprenti verrier, et apportez un stylo. Les activités familiales du monument comprennent aussi des ateliers et des visites racontées, sur certaines dates et avec une tarification distincte de la visite libre.

À la Conciergerie, les grandes salles médiévales offrent un contraste saisissant avec les espaces consacrés à la Révolution et à Marie-Antoinette. Le parcours peut être particulièrement intéressant pour les enfants qui commencent à étudier cette période à l'école. La tablette HistoPad reconstitue des décors disparus en trois dimensions et propose une recherche de trésors virtuelle. Demandez les modalités de mise à disposition à l'accueil.

## Organiser les deux visites dans une demi-journée

Hors dimanches gratuits, réservez d'abord l'horaire de la Sainte-Chapelle, y compris les billets gratuits des enfants, et emportez les justificatifs d'âge et de réduction. Le créneau du billet jumelé concerne uniquement ce monument. Vous pouvez donc découvrir la Conciergerie avant ou après, le même jour avec le billet Tiqets.

Pour une sortie avec des enfants, prévoyez environ trois heures, avec une marge pour les contrôles et une pause. Comptez une heure à une heure et demie pour la Conciergerie. Évitez de programmer cette dernière trop tard si vous souhaitez utiliser la tablette, distribuée jusqu'à 16 h 15.

La Sainte-Chapelle est ouverte de 9 h à 19 h d'avril à septembre et de 9 h à 17 h d'octobre à mars. Elle ferme les 1er janvier, 1er mai et 25 décembre. La Conciergerie ouvre de 9 h 30 à 18 h, sauf les 1er mai et 25 décembre. La dernière entrée à la Conciergerie est annoncée à 17 h 30 sur sa page pratique et à 17 h 15 dans la FAQ de la Sainte-Chapelle: prévoyez une arrivée avant 17 h, ou avant 16 h 15 pour le HistoPad. Depuis le 4 novembre, la salle des gardes est signalée fermée pour des fouilles archéologiques.

## Venir léger, surtout avec un bébé

Les deux sites se trouvent dans le périmètre du palais de justice. Même avec une réservation, il faut passer les contrôles de sécurité. Laissez les grosses valises, les objets tranchants, les contenants en verre et les trottinettes à votre hébergement ou dans une consigne extérieure.

Un porte-bébé est préférable à la Sainte-Chapelle, où les poussettes doivent être déposées avant de poursuivre la visite. La Conciergerie accepte les petites poussettes pliables mais ne dispose pas d'un accès adapté aux personnes à mobilité réduite selon sa page pratique. À la Sainte-Chapelle, les visiteurs ayant des difficultés à marcher peuvent demander l'assistance des agents pour accéder à la chapelle haute.

Pour rejoindre les monuments, descendez à Cité sur la ligne 4 du métro ou à Saint-Michel (RER B ou C). Si vous venez en hiver, gardez vos manteaux: la Sainte-Chapelle n'est pas chauffée.

Pour un week-end à Paris, comparez les tarifs des [chambres familiales du Royal Saint Michel](https://www.booking.com/hotel/fr/royal-saint-michel.fr.html), à quelques minutes à pied des monuments. L'établissement propose des configurations pour quatre ou cinq personnes.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/musee-grevin-a-paris-en-famille-que-voir-et-quel-billet-choisir/ | Musée Grévin à Paris en famille: que voir et quel billet choisir? | sorties | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | Jeux nature gratuits au Parc floral de Paris le 18 novembre 2026 | activites | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/cuisine/ateliers-cuisine-parent-enfant-a-paris-lesquels-choisir-selon-l-age-et-le-budget/ | Ateliers cuisine parent-enfant à Paris: lesquels choisir selon l’âge et le budget ? | cuisine | Paris, Paris, Île-de-France
- /articles/evenements/mon-premier-festival-2026-paris-film-age/ | Mon Premier Festival 2026 à Paris: quel film choisir selon l'âge? | evenements | Paris, Paris, Île-de-France
- /articles/evenements/contes-gratuits-a-paris-le-14-novembre-2026-quel-spectacle-choisir-selon-l-age/ | Contes gratuits à Paris le 14 novembre 2026: trois rendez-vous en famille | evenements | Paris, Paris, Île-de-France
- /articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/ | Vacances de la Toussaint 2026 à la Cité des sciences: les ateliers numériques gratuits avec des enfants | sorties | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | Soirée jeux gratuite à Paris le 21 novembre 2026: jeux vidéo et jeux de société en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | Atelier Calder à Paris le 14 novembre 2026: fabriquer un mobile dès 5 ans | activites | Paris, Paris, Île-de-France
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire
- /articles/bons-plans/la-roche-sur-yon-en-famille-une-journee-gratuite-ou-a-petit-prix-meme-en-hiver/ | La Roche-sur-Yon en famille: une journée gratuite ou à petit prix, même en hiver | bons-plans | La Roche-sur-Yon, Vendée, Pays de la Loire

### Historique Radar lié

- opportunity | /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | 2026-11-05T16:36:05.180Z
- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- opportunity | /articles/evenements/contes-gratuits-a-paris-le-14-novembre-2026-quel-spectacle-choisir-selon-l-age/ | 2026-11-05T13:27:24.356Z
- opportunity | /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | 2026-11-04T12:35:19.125Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-12-02T09:29:48.072Z
- opportunity | /articles/evenements/mon-premier-festival-2026-paris-film-age/ | 2026-10-03T06:21:55.257Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
