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
title: "Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ?"
subtitle: Travaux à la Conciergerie dès janvier 2027, billets gratuits et tarifs jumelés selon l'âge des visiteurs
summary: Calculez le prix des deux monuments, réservez les gratuités même pour les bébés et sachez ce qui restera visitable à la Conciergerie pendant les grands travaux de 2027.
slug: sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir
status: published
publishedAt: 2026-11-24T11:02:10+01:00
updatedAt: 2026-12-09T11:29:15.657Z
category: bons-plans
readingTime: 6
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
    accessedAt: 2026-12-24
  - title: "Sainte-Chapelle: FAQ"
    url: https://www.sainte-chapelle.fr/visiter/faq
    accessedAt: 2026-12-24
  - title: "Sainte-Chapelle: en famille"
    url: https://www.sainte-chapelle.fr/visiter/en-famille
    accessedAt: 2026-12-24
  - title: "Conciergerie: informations pratiques"
    url: https://www.paris-conciergerie.fr/visiter/informations-pratiques
    accessedAt: 2026-12-24
  - title: "Conciergerie: grands travaux à partir du 1er janvier 2027"
    url: https://www.paris-conciergerie.fr/visiter/groupes-du-champ-social
    accessedAt: 2026-12-24
  - title: "Conciergerie: HistoPad"
    url: https://www.paris-conciergerie.fr/decouvrir/histopad
    accessedAt: 2026-12-24
  - title: "Conciergerie: visites et activités en famille"
    url: https://www.paris-conciergerie.fr/es/visit/visitas-y-actividades
    accessedAt: 2026-12-24
  - title: "Royal Saint Michel: chambres"
    url: https://www.hotelroyalsaintmichel.com/chambres
    accessedAt: 2026-12-24
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(11)/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/index.md
  targetSha: c991d0995452cd977909845ae0f84fab94bba3fa
  targetUrl: /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/
  decision: Choisir entre billet jumelé et entrées séparées en sachant ce qui reste visitable à la Conciergerie dès le 1er janvier 2027 et ce que la famille paiera réellement selon sa catégorie
  affiliationPotential: Conserver le billet combiné Tiqets et l'hébergement Royal Saint Michel déjà présents, en revérifiant que l'offre Tiqets correspond toujours à la visite possible pendant les travaux
  gsc:
    retrievedAt: 2026-12-24T02:24:17.893Z
    dataThrough: 2026-12-22
    signal: uncertain
    basis: "Visibilité récente : 88 impressions sur trois jours, puis 0 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-20
    recentEnd: 2026-12-22
    peakImpressions: 88
    recentImpressions: 0
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - sainte-chapelle billet gratuit
      - billet sainte chapelle
      - sainte chapelle billet gratuit
      - visite sainte chapelle et conciergerie
      - billet conciergerie et sainte chapelle
reviewAt: 2027-02-01
---

Sur l'île de la Cité, la Sainte-Chapelle et la Conciergerie racontent deux histoires complémentaires de l'ancien palais royal: les vitraux gothiques d'un côté, les prisons révolutionnaires de l'autre. Deux changements arrivent le 1er janvier 2027: la Conciergerie entre en grands travaux et le tarif Sainte-Chapelle hors EEE augmente. Les enfants entrent toujours gratuitement en visite libre, mais il faut prévoir leur billet, même pour un bébé.

## Ce qui change à la Conciergerie dès le 1er janvier 2027

À partir du 1er janvier 2027, les espaces médiévaux de la Conciergerie ne seront plus accessibles. Le parcours Révolutionnaire reste ouvert pendant toute la durée des travaux, avec de nouveaux espaces enrichis. Le monument n'annonce pas de date de réouverture des salles médiévales.

Concrètement, vos enfants ne verront plus les grandes salles médiévales comme la salle des Gens d'Armes. La visite se concentrera sur la Révolution et Marie-Antoinette, ce qui parle surtout aux enfants qui étudient cette période à l'école. Si les salles médiévales comptent pour vous, visitez avant la fin décembre 2026. En attendant, la salle des gardes est déjà inaccessible depuis le 4 novembre en raison de fouilles archéologiques.

## Qui doit payer et quel billet choisir ?

Les tarifs officiels vérifiés le 24 décembre 2026 distinguent deux catégories de visiteurs payants:

- Sainte-Chapelle seule: 16 € pour les ressortissants de l'Espace économique européen (EEE) et ses résidents réguliers depuis plus de quatre mois; 22 € pour les autres, puis **23 € à partir du 1er janvier 2027**.
- Conciergerie seule: 13 €.
- Billet jumelé: 23 € au tarif EEE, 30 € sinon, sans changement annoncé au 1er janvier 2027.

Pour deux adultes au tarif EEE et deux enfants mineurs, comptez **46 € au lieu de 58 €** avec des entrées séparées. Pour deux adultes hors EEE et deux mineurs, comptez **60 € au lieu de 70 €** jusqu'au 31 décembre 2026, puis **60 € au lieu de 72 €** à partir du 1er janvier 2027. Le billet jumelé reste donc le choix le plus simple si vous visitez les deux monuments le même jour, même pendant les travaux.

Pour les visiteurs payants, comparez le prix final du [billet combiné Sainte-Chapelle et Conciergerie sur Tiqets](https://tp.media/r?campaign_id=89&marker=728434&p=2074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.tiqets.com%2Ffr%2Factivites-attractions-paris-c66746%2Fbillets-pour-sainte-chapelle-conciergerie-billet-d-entree-p974486%2F) à ces tarifs de référence. Sélectionnez la catégorie correspondant à votre situation: un mauvais choix peut entraîner un supplément sur place. Le billet Tiqets n'est ni remboursable ni modifiable.

La gratuité en visite libre concerne notamment les moins de 18 ans hors groupes, les 18-25 ans ressortissants de l'Union européenne ou résidents réguliers non européens en France, les personnes handicapées et leur accompagnateur, ainsi que les demandeurs d'emploi munis des justificatifs requis. Pour ces derniers, prévoyez une attestation de moins de six mois ou en cours de validité selon les conditions du monument, et une pièce d'identité avec photo.

## Réserver les gratuités et les créneaux

Pour les enfants, y compris les tout-petits, sélectionnez le billet gratuit correspondant auprès de la billetterie du monument. Réservez le même créneau que les adultes et apportez les justificatifs d'âge ou d'éligibilité. Les titulaires du Paris Museum Pass doivent également réserver leur horaire et présenter leur pass au contrôle.

Le créneau du billet jumelé concerne la Sainte-Chapelle uniquement. Avec Tiqets, la Conciergerie se visite le même jour, avant ou après. Présentez-vous à l'heure prévue, sans arriver en avance dans la file: la FAQ officielle prévoit une tolérance de 30 minutes après le créneau, mais les contrôles peuvent occasionner de l'attente.

## Dimanches gratuits, Navigo et billets de train

La Sainte-Chapelle est gratuite le premier dimanche des mois de janvier, février, mars, novembre et décembre, sans réservation possible. La Conciergerie indique janvier, février, mars et novembre sur sa page pratique, sans mentionner décembre. Vérifiez son calendrier avant de compter sur la gratuité des deux monuments un dimanche de décembre.

Avec un Pass Navigo éligible à l'offre Culture, le billet jumelé coûte 20 € au tarif EEE ou 26 € sinon. Sur présentation d'un billet TGV INOUI ou Intercités datant de moins de cinq jours, les entrées individuelles reviennent à 13 € ou 18 € pour la Sainte-Chapelle et à 11,50 € pour la Conciergerie. Comparez les totaux sans présumer que les réductions se cumulent.

Si votre réduction n'est pas proposée en ligne, la FAQ de la Sainte-Chapelle indique de réserver un créneau avec l'option « J'ai déjà un billet », puis de payer sur place.

## Que découvrir avec les enfants ?

<!-- article-image-body:02 -->

![Voûtes et colonnes de la salle des Gens d'Armes de la Conciergerie à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-02.webp)

*Photo: [Jean-Pierre Dalbéra from Paris, France](https://commons.wikimedia.org/wiki/File:La_salle_des_gens_d%27armes_de_la_Conciergerie,_Paris_2018.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Vitraux de la Sainte-Chapelle à Paris](/images/articles/2026/11/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir-body-01.webp)

*Photo: [GruntXIII](https://commons.wikimedia.org/wiki/File:La-Sainte-Chapelle-interior.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

À la Sainte-Chapelle, montez dans la chapelle haute pour observer les vitraux. Demandez à l'entrée le livret gratuit de Rémi, apprenti verrier, destiné aux 6-12 ans, et emportez un stylo.

À la Conciergerie, le parcours consacré à la Révolution et à Marie-Antoinette reste le cœur de la visite pendant les travaux. Le HistoPad, inclus dans le droit d'entrée ordinaire, permet de retrouver les décors disparus en 3D et de participer à une chasse au trésor virtuelle. Le monument n'a pas encore précisé comment la tablette s'adaptera à la fermeture des espaces médiévaux: demandez à l'entrée ce qu'elle couvre le jour de votre visite.

Les deux monuments proposent aussi des activités à certaines dates, notamment pendant les vacances scolaires: ateliers pour les 3-6 ans et les 6-12 ans, visites contées pour les 6-12 ans et visites thématiques dès 7 ans à la Sainte-Chapelle, où la page familiale annonce 14 € par adulte et 8 € par enfant. Vérifiez le prix et l'âge de chaque séance avant de réserver: la gratuité de la visite libre ne s'étend pas automatiquement aux ateliers. Les programmes des deux monuments figurent dans les sources.

## Organiser les deux visites dans une demi-journée

Prévoyez environ trois heures, dont une heure à une heure et demie pour la Conciergerie, avec une marge pour les contrôles et une pause.

La Sainte-Chapelle ouvre de 9 h à 19 h d'avril à septembre et de 9 h à 17 h d'octobre à mars, avec dernière admission une demi-heure avant la fermeture. Elle ferme les 1er janvier, 1er mai et 25 décembre.

La Conciergerie ouvre de 9 h 30 à 18 h, sauf les 1er janvier, 1er mai et 25 décembre. Sa page pratique indique une dernière entrée à 17 h 30, contre 17 h 15 dans la FAQ de la Sainte-Chapelle. Mieux vaut arriver avant 17 h, et suffisamment avant **16 h 15** si vous souhaitez obtenir le HistoPad, heure limite de distribution annoncée par le monument.

## Poussettes, toilettes et accessibilité

Les deux monuments se trouvent dans le périmètre du palais de justice. Les contrôles sont obligatoires, même avec un billet réservé. Laissez les grosses valises, les objets coupants, les contenants en verre et les trottinettes à votre hébergement ou dans une consigne extérieure: la Sainte-Chapelle ne dispose pas de vestiaire pour ces objets.

À la Sainte-Chapelle, privilégiez le porte-bébé. Les poussettes pliables passent par l'entrée habituelle puis sont déposées auprès d'un agent. Pour une poussette non pliable, la page familiale indique de se présenter à la grille du 6 boulevard du Palais, sauf les dimanches et jours fériés où l'entrée habituelle s'applique. Les poussettes ne montent pas en chapelle haute. Des toilettes sont accessibles dans la cour du palais après le contrôle, avant d'entrer dans le monument.

À la Conciergerie, choisissez une petite poussette pliable compatible avec les contrôles. Il faudra la porter dans les escaliers et la déposer pour parcourir l'étage révolutionnaire. Des sièges et une table à langer sont disponibles; la consommation de nourriture est interdite dans le monument.

La Conciergerie n'est pas équipée d'un accès PMR. À la Sainte-Chapelle, les visiteurs ayant des difficultés à marcher peuvent demander aux agents l'accès à l'ascenseur pour éviter les 33 marches de la chapelle haute. En hiver, gardez vos manteaux: la chapelle n'est pas chauffée.

## Rejoindre l'île de la Cité et dormir à proximité

Descendez à Cité (métro 4) ou à Saint-Michel (RER B ou C). Pour choisir les titres de transport de chaque membre de la famille, consultez notre [guide du métro parisien avec des enfants](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/).

Pour un week-end, les [chambres familiales du Royal Saint Michel](https://www.booking.com/hotel/fr/royal-saint-michel.fr.html), à quelques minutes à pied, proposent des configurations pour quatre ou cinq personnes. Vérifiez les disponibilités, les tarifs et les conditions d'annulation pour vos dates.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(11)/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/index.md

---
title: "Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ?"
subtitle: Billets gratuits, tarifs jumelés et créneaux à réserver selon l'âge des visiteurs
summary: Calculez le prix des deux monuments, réservez les gratuités même pour les bébés et préparez une demi-journée avec vos enfants sur l'île de la Cité.
slug: sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir
status: published
publishedAt: 2026-11-24T11:02:10+01:00
updatedAt: 2026-12-09T11:29:15.657Z
category: bons-plans
readingTime: 6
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
---

Sur l'île de la Cité, la Sainte-Chapelle et la Conciergerie racontent deux histoires complémentaires de l'ancien palais royal: les vitraux gothiques d'un côté, les salles médiévales et les prisons révolutionnaires de l'autre. Les enfants entrent gratuitement en visite libre, mais il faut prévoir leur billet, même pour un bébé.

## Qui doit payer et quel billet choisir ?

Les tarifs officiels vérifiés le 9 décembre 2026 distinguent deux catégories de visiteurs payants:

- Sainte-Chapelle seule: 16 € pour les ressortissants de l'Espace économique européen (EEE) et ses résidents réguliers depuis plus de quatre mois; 22 € pour les autres.
- Conciergerie seule: 13 €.
- Billet jumelé: 23 € au tarif EEE, 30 € sinon.

Pour deux adultes au tarif EEE et deux enfants mineurs, comptez **46 € au lieu de 58 €** avec des entrées séparées. Pour deux adultes hors EEE et deux mineurs, comptez **60 € au lieu de 70 €**.

Pour les visiteurs payants, comparez le prix final du [billet combiné Sainte-Chapelle et Conciergerie sur Tiqets](https://tp.media/r?campaign_id=89&marker=728434&p=2074&sub_id=fam_space&trs=568297&u=https%3A%2F%2Fwww.tiqets.com%2Ffr%2Factivites-attractions-paris-c66746%2Fbillets-pour-sainte-chapelle-conciergerie-billet-d-entree-p974486%2F) à ces tarifs de référence. Sélectionnez la catégorie correspondant à votre situation: un mauvais choix peut entraîner un supplément. Le billet Tiqets n'est ni remboursable ni modifiable.

La gratuité en visite libre concerne notamment les moins de 18 ans hors groupes, les 18-25 ans ressortissants de l'Union européenne ou résidents réguliers non européens en France, les personnes handicapées et leur accompagnateur, ainsi que les demandeurs d'emploi munis des justificatifs requis. Pour ces derniers, prévoyez une attestation de moins de six mois ou en cours de validité selon les conditions du monument, et une pièce d'identité avec photo.

## Réserver les gratuités et les créneaux

Pour les enfants, y compris les tout-petits, sélectionnez le billet gratuit correspondant auprès de la billetterie du monument. Réservez le même créneau que les adultes et apportez les justificatifs d'âge ou d'éligibilité. Les titulaires du Paris Museum Pass doivent également réserver leur horaire et présenter leur pass au contrôle.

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

À la Conciergerie, les salles médiévales et le parcours consacré à la Révolution et à Marie-Antoinette complètent la visite, notamment pour les enfants qui étudient cette période à l'école. Le HistoPad, inclus dans le droit d'entrée ordinaire, permet de retrouver les décors disparus en 3D et de participer à une chasse au trésor virtuelle.

Les deux monuments proposent aussi des activités à certaines dates, notamment pendant les vacances scolaires: ateliers pour les 3-6 ans et les 6-12 ans, visites contées pour les 6-12 ans et visites thématiques dès 7 ans. Les pages familiales annoncent 14 € par adulte et 8 € par enfant. Vérifiez le prix et l'âge de chaque séance avant de réserver: la gratuité de la visite libre ne s'étend pas automatiquement aux ateliers. Les programmes des deux monuments figurent dans les sources.

## Organiser les deux visites dans une demi-journée

Prévoyez environ trois heures, dont une heure à une heure et demie pour la Conciergerie, avec une marge pour les contrôles et une pause.

La Sainte-Chapelle ouvre de 9 h à 19 h d'avril à septembre et de 9 h à 17 h d'octobre à mars, avec dernière admission une demi-heure avant la fermeture. Elle ferme les 1er janvier, 1er mai et 25 décembre.

La Conciergerie ouvre de 9 h 30 à 18 h, sauf les 1er mai et 25 décembre. Sa page pratique indique une dernière entrée à 17 h 30, contre 17 h 15 dans la FAQ de la Sainte-Chapelle. Mieux vaut arriver avant 17 h, et suffisamment avant **16 h 15** si vous souhaitez obtenir le HistoPad, heure limite de distribution annoncée par le monument. La salle des gardes reste signalée inaccessible depuis le 4 novembre en raison de fouilles.

## Poussettes, toilettes et accessibilité

Les deux monuments se trouvent dans le périmètre du palais de justice. Les contrôles sont obligatoires, même avec un billet réservé. Laissez les grosses valises, les objets coupants, les contenants en verre et les trottinettes à votre hébergement ou dans une consigne extérieure: la Sainte-Chapelle ne dispose pas de vestiaire pour ces objets.

À la Sainte-Chapelle, privilégiez le porte-bébé. Les poussettes pliables passent par l'entrée habituelle puis sont déposées auprès d'un agent. Pour une poussette non pliable, la page familiale indique de se présenter à la grille du 6 boulevard du Palais, sauf les dimanches et jours fériés où l'entrée habituelle s'applique. Les poussettes ne montent pas en chapelle haute. Des toilettes sont accessibles dans la cour du palais après le contrôle, avant d'entrer dans le monument.

À la Conciergerie, choisissez une petite poussette pliable compatible avec les contrôles. Il faudra la porter dans les escaliers et la déposer pour parcourir l'étage révolutionnaire. Des sièges et une table à langer sont disponibles; la consommation de nourriture est interdite dans le monument.

La Conciergerie n'est pas équipée d'un accès PMR. À la Sainte-Chapelle, les visiteurs ayant des difficultés à marcher peuvent demander aux agents l'accès à l'ascenseur pour éviter les 33 marches de la chapelle haute. En hiver, gardez vos manteaux: la chapelle n'est pas chauffée.

## Rejoindre l'île de la Cité et dormir à proximité

Descendez à Cité (métro 4) ou à Saint-Michel (RER B ou C). Pour choisir les titres de transport de chaque membre de la famille, consultez notre [guide du métro parisien avec des enfants](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/).

Pour un week-end, les [chambres familiales du Royal Saint Michel](https://www.booking.com/hotel/fr/royal-saint-michel.fr.html), à quelques minutes à pied, proposent des configurations pour quatre ou cinq personnes. Vérifiez les disponibilités, les tarifs et les conditions d'annulation pour vos dates.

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
- /articles/voyages/tour-eiffel-en-famille-sommet-ou-2e-etage-quel-billet-choisir-selon-l-age-des-enfants/ | Tour Eiffel en famille: sommet ou 2e étage, quel billet choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/activites/aquarium-de-paris-en-famille-meduses-requins-et-spectacles-compris-dans-le-billet/ | Aquarium de Paris en famille: méduses, requins et spectacles compris dans le billet | activites | Paris, Paris, Île-de-France
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/bons-plans/grues-cendrees-a-arjuzanx-en-famille-les-voir-gratuitement-ou-reserver-la-tour/ | Grues cendrées à Arjuzanx en famille: les voir gratuitement ou réserver la tour | bons-plans | Morcenx-la-Nouvelle, Landes, Nouvelle-Aquitaine
- /articles/bons-plans/musees-et-bibliotheques-gratuits-a-nimes-ce-que-les-familles-paient-vraiment/ | Musées et bibliothèques gratuits à Nîmes: ce que les familles paient vraiment | bons-plans | Nîmes, Gard, Occitanie
- /articles/bons-plans/bus-gratuits-le-week-end-a-quimper-comment-en-profiter-en-famille/ | Bus gratuits le week-end à Quimper: comment en profiter en famille | bons-plans | Quimper, Finistère, Bretagne
- /articles/bons-plans/activite-sport-ou-culture-dans-l-orne-jusqu-a-80-d-aide-caf-par-enfant/ | Activité sport ou culture dans l'Orne: jusqu'à 80 € d'aide Caf par enfant | bons-plans | Orne, Normandie

### Historique Radar lié

- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- refresh | /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | 2026-12-12T10:31:03.961Z
- opportunity | /articles/evenements/contes-gratuits-a-paris-le-14-novembre-2026-quel-spectacle-choisir-selon-l-age/ | 2026-11-05T13:27:24.356Z
- opportunity | /articles/activites/jeux-nature-gratuits-au-parc-floral-de-paris-le-18-novembre-2026-quel-jeu-selon-l-age/ | 2026-11-04T12:35:19.125Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-12-02T09:29:48.072Z
- opportunity | /articles/evenements/mon-premier-festival-2026-paris-film-age/ | 2026-10-03T06:21:55.257Z
- refresh | /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | 2026-12-09T11:29:15.715Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
