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
title: "Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage"
subtitle: "Une promenade nature à Rémire-Montjoly: accès à la mangrove et règles à respecter"
summary: "Préparez une balade familiale aux Salines de Montjoly: mangrove, oiseaux, plage, accès à la passerelle et interdiction des chiens."
slug: sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage
status: published
publishedAt: 2026-11-10T01:58:44+01:00
updatedAt: null
category: sorties
readingTime: 4
location:
  city: Rémire-Montjoly
  department: Guyane
  region: Guyane
topic:
  key: sorties|remire-montjoly|sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage|2026
  keywords:
    - sentier des Salines de Montjoly en famille
    - balade nature Rémire-Montjoly
    - mangrove Guyane
image:
  src: /images/articles/2026/11/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage.webp
  alt: Vue du sentier des Salines de Rémire-Montjoly en Guyane
sources:
  - title: Conservatoire du littoral - Saline de Montjoly
    url: https://m.conservatoire-du-littoral.fr/siteLittoralMobile/548/66-saline-de-montjoly-973_guyane.htm
  - title: Conservatoire d'espaces naturels de Guyane - Salines de Montjoly
    url: https://www.cen-guyane.org/les-espaces-naturels-geres-de-guyane/domaines-du-conservatoire-du-littoral-menu/salines-de-montjoly/
  - title: Ville de Rémire-Montjoly - Sentier des Salines
    url: https://www.intramuros.org/remire-montjoly/decouvrir/10907
  - title: Office français de la biodiversité - Restauration des Salines de Montjoly
    url: https://ofb.gouv.fr/restauration-du-site-naturel-protege-des-salines-de-montjoly
  - title: Association Kwata - Salines de Montjoly
    url: https://kwata.net/salines-de-montjoly/
  - title: Association Kwata - Lettre tortues marines juillet 2025
    url: https://kwata.net/wp-content/uploads/2025/09/Tortues-Est_juillet-2025_reduit.pdf
  - title: Mairie de Rémire-Montjoly - Interdiction des chiens sur les plages
    url: https://remire-montjoly.fr/rappel-lacces-aux-plages-est-strictement-interdit-aux-chiens-meme-tenus-en-laisse/
  - title: France-Guyane - Fermeture partielle du sentier le 6 février 2025
    url: https://www.franceguyane.fr/pratique/travaux-circulation/remire-montjoly-une-partie-du-sentier-des-salines-fermee-1022807.php
affiliate:
  enabled: true
  type: travel
  destination: Rémire-Montjoly
radar:
  schemaVersion: 1
  phase: 2
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(11)/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/index.md
  targetSha: 4709a2b7a9a4962f8598db700e0b4887feb71832
  targetUrl: /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/
  decision: Savoir si la famille peut accéder aux différents secteurs des Salines de Montjoly en sécurité, notamment à la passerelle, et si elle peut venir avec son chien; préparer une balade qui respecte le site.
  affiliationPotential: Conserver le lien d'hébergement Hello Appart sur Booking.com présent dans l'article, sous réserve de revérifier sa pertinence et sa disponibilité; aucune billetterie naturelle pour ce sentier protégé.
  gsc:
    retrievedAt: 2026-11-30T06:32:01.254Z
    dataThrough: 2026-11-28
    signal: uncertain
    basis: "Visibilité récente : 21 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-21
    peakEnd: 2026-11-23
    recentStart: 2026-11-26
    recentEnd: 2026-11-28
    peakImpressions: 21
    recentImpressions: 5
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - salines de montjoly
      - sortie famille
reviewAt: 2027-02-01
---

<!-- article-image-credit -->
*Photo: [G.Mannaerts](https://commons.wikimedia.org/wiki/File:Salines_Montjoly.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Rémire-Montjoly, près de Cayenne, les Salines offrent une sortie nature où les enfants peuvent découvrir, en un même lieu, la plage, les dunes, les oiseaux du marais et la mangrove. Le [Conservatoire du littoral](https://m.conservatoire-du-littoral.fr/siteLittoralMobile/548/66-saline-de-montjoly-973_guyane.htm) présente ce site protégé d'environ 63 hectares comme ouvert au public. Avant de partir, vérifiez l'accès à la passerelle de mangrove.

## Que voir sur le sentier des Salines ?

<!-- article-image-body:01 -->

![Ponton en bois traversant le milieu humide des Salines de Montjoly](/images/articles/2026/11/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage-body-01.webp)

*Photo: [Didwin973](https://commons.wikimedia.org/wiki/File:Salinesmontjoly.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**La plage et les dunes.** Le trait de côte évolue sous l'effet de la mer et des apports de sédiments. Derrière le sable, les plantes du cordon dunaire participent à la protection du milieu. Avec les enfants, restez sur les passages existants pour éviter de piétiner la végétation.

**Le marais et les oiseaux.** En arrière de la plage, une zone humide accueille des oiseaux. Le petit observatoire décrit par le [Conservatoire d'espaces naturels de Guyane](https://www.cen-guyane.org/les-espaces-naturels-geres-de-guyane/domaines-du-conservatoire-du-littoral-menu/salines-de-montjoly/) permet de prendre le temps de regarder. Des jumelles peuvent être utiles, sans garantie d'apercevoir une espèce particulière. La [page de Kwata](https://kwata.net/salines-de-montjoly/) présente aussi un guide illustré de la faune locale, utile pour préparer une activité de reconnaissance avec les enfants.

**La mangrove.** Une passerelle aménagée traverse ce milieu humide. On peut y observer les racines et la végétation sans quitter le cheminement. Une fermeture de la passerelle a été annoncée le 6 février 2025 après un affaissement du bois. Sa réouverture n'est pas confirmée au 30 novembre 2026. Vérifiez son état auprès du gestionnaire avant de prévoir une traversée et respectez les barrières et panneaux.

Avec de jeunes enfants, quelques arrêts d'observation suffisent souvent. Mieux vaut adapter la promenade à leur rythme que prévoir impérativement un parcours complet.

## Peut-on venir avec un chien?

Non. Dans sa [lettre de juillet 2025](https://kwata.net/wp-content/uploads/2025/09/Tortues-Est_juillet-2025_reduit.pdf), Kwata indique que les chiens sont désormais interdits sur le site des Salines. La [mairie rappelle](https://remire-montjoly.fr/rappel-lacces-aux-plages-est-strictement-interdit-aux-chiens-meme-tenus-en-laisse/) que cette interdiction concerne aussi les plages communales, même en laisse. Elle contribue notamment à protéger les tortues et leurs nids. Pour une situation particulière, renseignez-vous auprès du gestionnaire.

## Quand venir et comment respecter la faune ?

Le matin ou en fin d'après-midi, les températures sont généralement plus agréables pour marcher et observer les oiseaux. Leur présence varie selon les conditions du moment.

La plage des Salines est aussi un lieu de ponte de tortues marines, notamment des tortues luth, olivâtres et vertes, selon le Conservatoire du littoral. Si vous en apercevez une, gardez vos distances, n'utilisez pas de lumière dirigée vers elle et respectez les consignes locales. Une rencontre ne doit jamais être considérée comme garantie.

## Préparer une balade avec des enfants

Emportez de l'eau, des chaussures qui tiennent aux pieds, des protections contre le soleil et les moustiques. Après la pluie, certaines portions naturelles peuvent être boueuses ou glissantes.

**Avec une poussette**, ne comptez pas sur un cheminement entièrement accessible: sable, sol naturel et passerelle peuvent rendre la progression difficile. L'accessibilité continue du sentier n'a pas pu être confirmée. Pour un bébé, un porte-bébé adapté peut être plus pratique selon les conditions.

La plage se découvre ici comme un milieu naturel. Ne supposez pas que la baignade y soit surveillée ou sans danger: renseignez-vous séparément sur les conditions locales avant toute mise à l'eau.

## Accès et informations à vérifier avant de partir

Le site se trouve sur le littoral de Rémire-Montjoly, dans l'agglomération de Cayenne. La [fiche de la commune](https://www.intramuros.org/remire-montjoly/decouvrir/10907) aide à localiser le sentier. Aucune durée de boucle, ouverture quotidienne, disponibilité de parking ou présence de sanitaires n'est garantie ici.

Vérifiez les éventuelles restrictions et l'état de la passerelle auprès de la mairie (05 94 35 90 00) ou de l'association Kwata, gestionnaire mentionné par le Conservatoire d'espaces naturels de Guyane. L'[Office français de la biodiversité](https://ofb.gouv.fr/restauration-du-site-naturel-protege-des-salines-de-montjoly) décrit également un projet de restauration écologique du site, avec retrait de végétaux envahissants et renaturation de certains secteurs. Des interventions peuvent donc modifier ponctuellement les conditions de visite.

## Et si vous restez quelques jours à Rémire-Montjoly ?

Le [guide Fam Space de Rémire-Montjoly](https://www.fam-space.fr/destinations/guyane/remire-montjoly/) permet de compléter cette sortie, notamment par la découverte du sentier du Rorota.

Pour un séjour dans le secteur, [Hello Appart sur Rémire-Montjoly, sur Booking.com](https://www.booking.com/hotel/gf/hello-appart.fr.html) est une piste de logement à examiner. Vérifiez sur la fiche la présence de deux chambres, d'une cuisine équipée et d'un parking, ainsi que la capacité, les tarifs et les disponibilités aux dates envisagées.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(11)/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/index.md

---
title: "Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage"
subtitle: Une promenade nature à Rémire-Montjoly, entre observatoire et passerelle dans la mangrove
summary: "En Guyane, découvrez les Salines de Montjoly avec les enfants: plage, marais, oiseaux, mangrove et précautions pour préparer la balade."
slug: sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage
status: published
publishedAt: 2026-11-10T01:58:44+01:00
updatedAt: null
category: sorties
readingTime: 3
location:
  city: Rémire-Montjoly
  department: Guyane
  region: Guyane
topic:
  key: sorties|remire-montjoly|sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage|2026
  keywords:
    - sentier des Salines de Montjoly en famille
    - balade nature Rémire-Montjoly
    - mangrove Guyane
image:
  src: "/images/articles/2026/11/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage.webp"
  alt: "Vue du sentier des Salines de Rémire-Montjoly en Guyane"
sources:
  - title: Conservatoire du littoral - Saline de Montjoly
    url: https://m.conservatoire-du-littoral.fr/siteLittoralMobile/548/66-saline-de-montjoly-973_guyane.htm
  - title: Conservatoire d'espaces naturels de Guyane - Salines de Montjoly
    url: https://www.cen-guyane.org/les-espaces-naturels-geres-de-guyane/domaines-du-conservatoire-du-littoral-menu/salines-de-montjoly/
  - title: Ville de Rémire-Montjoly - Sentier des Salines
    url: https://www.intramuros.org/remire-montjoly/decouvrir/10907
  - title: Office français de la biodiversité - Restauration des Salines de Montjoly
    url: https://ofb.gouv.fr/restauration-du-site-naturel-protege-des-salines-de-montjoly
affiliate:
  enabled: true
  type: travel
  destination: Rémire-Montjoly
---
<!-- article-image-credit -->
*Photo: [G.Mannaerts](https://commons.wikimedia.org/wiki/File:Salines_Montjoly.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Rémire-Montjoly, près de Cayenne, les Salines offrent une sortie nature où les enfants peuvent découvrir, en un même lieu, la plage, les dunes, les oiseaux du marais et la mangrove. Le [Conservatoire du littoral](https://m.conservatoire-du-littoral.fr/siteLittoralMobile/548/66-saline-de-montjoly-973_guyane.htm) présente ce site protégé d'environ 63 hectares comme ouvert au public. Il reste prudent de vérifier l'état des aménagements avant de partir.

## Que voir sur le sentier des Salines ?

<!-- article-image-body:01 -->

![Ponton en bois traversant le milieu humide des Salines de Montjoly](/images/articles/2026/11/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage-body-01.webp)

*Photo: [Didwin973](https://commons.wikimedia.org/wiki/File:Salinesmontjoly.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

**La plage et les dunes.** Le trait de côte évolue sous l'effet de la mer et des apports de sédiments. Derrière le sable, les plantes du cordon dunaire participent à la protection du milieu. Avec les enfants, restez sur les passages existants pour éviter de piétiner la végétation.

**Le marais et les oiseaux.** En arrière de la plage, une zone humide accueille des oiseaux. Le petit observatoire décrit par le [Conservatoire d'espaces naturels de Guyane](https://www.cen-guyane.org/les-espaces-naturels-geres-de-guyane/domaines-du-conservatoire-du-littoral-menu/salines-de-montjoly/) permet de prendre le temps de regarder. Des jumelles peuvent être utiles, sans garantie d'apercevoir une espèce particulière.

**La mangrove.** Une passerelle aménagée traverse ce milieu humide. On peut y observer les racines et la végétation sans quitter le cheminement. Sa présence dans les descriptions du site ne garantit toutefois pas que toutes ses portions soient accessibles le jour de votre visite.

Avec de jeunes enfants, quelques arrêts d'observation suffisent souvent. Mieux vaut adapter la promenade à leur rythme que prévoir impérativement un parcours complet.

## Quand venir et comment respecter la faune ?

Le matin ou en fin d'après-midi, les températures sont généralement plus agréables pour marcher et observer les oiseaux. Leur présence varie selon les conditions du moment.

La plage des Salines est aussi un lieu de ponte de tortues marines, notamment des tortues luth, olivâtres et vertes, selon le Conservatoire du littoral. Si vous en apercevez une, gardez vos distances, n'utilisez pas de lumière dirigée vers elle et respectez les consignes locales. Une rencontre ne doit jamais être considérée comme garantie.

## Préparer une balade avec des enfants

Emportez de l'eau, des chaussures qui tiennent aux pieds, des protections contre le soleil et les moustiques. Après la pluie, certaines portions naturelles peuvent être boueuses ou glissantes.

**Avec une poussette**, ne comptez pas sur un cheminement entièrement accessible: sable, sol naturel et passerelle peuvent rendre la progression difficile. L'accessibilité continue du sentier n'a pas pu être confirmée. Pour un bébé, un porte-bébé adapté peut être plus pratique selon les conditions.

La plage se découvre ici comme un milieu naturel. Ne supposez pas que la baignade y soit surveillée ou sans danger: renseignez-vous séparément sur les conditions locales avant toute mise à l'eau.

## Accès et informations à vérifier avant de partir

Le site se trouve sur le littoral de Rémire-Montjoly, dans l'agglomération de Cayenne. La [fiche de la commune](https://www.intramuros.org/remire-montjoly/decouvrir/10907) aide à localiser le sentier. Aucune durée de boucle, ouverture quotidienne, disponibilité de parking ou présence de sanitaires n'est garantie ici.

Vérifiez les éventuelles restrictions et l'état de la passerelle auprès de la commune ou de l'association Kwata, gestionnaire mentionné par le Conservatoire d'espaces naturels de Guyane. L'[Office français de la biodiversité](https://ofb.gouv.fr/restauration-du-site-naturel-protege-des-salines-de-montjoly) décrit également un projet de restauration écologique du site, avec retrait de végétaux envahissants et renaturation de certains secteurs. Des interventions peuvent donc modifier ponctuellement les conditions de visite.

## Et si vous restez quelques jours à Rémire-Montjoly ?

Le [guide Fam Space de Rémire-Montjoly](https://www.fam-space.fr/destinations/guyane/remire-montjoly/) permet de compléter cette sortie, notamment par la découverte du sentier du Rorota.

Pour un séjour dans le secteur, [Hello Appart sur Rémire-Montjoly, sur Booking.com](https://www.booking.com/hotel/gf/hello-appart.fr.html) propose un appartement avec deux chambres, cuisine équipée et parking. Vérifiez la capacité autorisée pour votre famille, les tarifs et les disponibilités aux dates envisagées.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/vakans-o-peyi-remire-montjoly-2026/ | Vakans o péyi à Rémire-Montjoly: un accueil de loisirs pour les 3 à 12 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/activites/bouge-tes-vacances-remire-montjoly-2026/ | Bouge tes vacances 2026 à Rémire-Montjoly: le programme multisports pour les 6 à 13 ans | activites | Rémire-Montjoly, Guyane, Guyane
- /articles/sorties/le-sourou-a-roura-en-famille-une-journee-entre-pirogue-kayak-et-foret/ | Le Sourou à Roura en famille: une journée entre pirogue, kayak et forêt | sorties | Roura, Guyane, Guyane
- /articles/bons-plans/reserve-tresor-a-roura-decouvrir-la-foret-en-famille-en-acces-libre/ | Réserve Trésor à Roura: découvrir la forêt en famille en accès libre | bons-plans | Roura, Guyane, Guyane
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/cuisine/couac-ou-cassave-lequel-choisir-pour-un-repas-familial-en-guyane/ | Couac ou cassave: lequel choisir pour un repas familial en Guyane? | cuisine | Cayenne, Guyane, Guyane
- /articles/sorties/theobroma-a-saint-laurent-du-maroni-decouvrir-le-cacao-en-famille/ | Theobroma à Saint-Laurent-du-Maroni: découvrir le cacao en famille | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/activites/un-dimanche-a-cacao-en-famille-marche-hmong-insectes-et-poterie/ | Un dimanche à Cacao en famille: marché hmong, insectes et poterie | activites | Roura, Guyane, Guyane
- /articles/sorties/sentier-des-salines-de-montjoly-en-famille-mangrove-oiseaux-et-plage/ | Sentier des Salines de Montjoly en famille: mangrove, oiseaux et plage | sorties | Rémire-Montjoly, Guyane, Guyane
- /articles/voyages/saul-en-famille-preparer-un-sejour-au-coeur-de-la-foret-guyanaise/ | Saül en famille: préparer un séjour au cœur de la forêt guyanaise | voyages | Saül, Guyane, Guyane
- /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | Centre spatial guyanais à Kourou: 3 expériences gratuites et un musée en famille | bons-plans | Kourou, Guyane, Guyane
- /articles/parentalite/aide-a-domicile-caf-en-guyane-qui-peut-la-demander-et-combien-reste-t-il-a-payer/ | Aide à domicile Caf en Guyane: qui peut la demander et combien reste-t-il à payer? | parentalite | Cayenne, Guyane, Guyane
- /articles/sorties/maroni-parc-2026-saint-laurent-du-maroni-famille/ | Maroni Parc 2026 en Guyane: une sortie familiale gratuite jusqu’au 5 août | sorties | Saint-Laurent-du-Maroni, Guyane, Guyane
- /articles/sorties/aux-saintes-decouvrir-la-voile-en-famille-a-bord-de-saga/ | Aux Saintes, découvrir la voile en famille à bord de Saga | sorties | Terre-de-Haut, Guadeloupe, Guadeloupe
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique
- /articles/sorties/forteresse-royale-de-chinon-en-famille-tours-histoire-et-jeux/ | Forteresse royale de Chinon en famille: tours, histoire et jeux | sorties | Chinon, Indre-et-Loire, Centre-Val de Loire
- /articles/sorties/la-cite-de-la-mer-a-cherbourg-en-famille-preparer-sa-journee/ | La Cité de la Mer à Cherbourg en famille: préparer sa journée | sorties | Cherbourg-en-Cotentin, Manche, Normandie
- /articles/sorties/chateau-de-sully-sur-loire-en-famille-visites-et-activites-pour-les-enfants/ | Château de Sully-sur-Loire en famille: visites et activités pour les enfants | sorties | Sully-sur-Loire, Loiret, Centre-Val de Loire
- /articles/sorties/chauvigny-en-famille-cite-medievale-et-deux-chasses-aux-tresors/ | Chauvigny en famille: cité médiévale et deux chasses aux trésors | sorties | Chauvigny, Vienne, Nouvelle-Aquitaine

### Historique Radar lié

- refresh | /articles/bons-plans/centre-spatial-guyanais-a-kourou-3-experiences-gratuites-et-un-musee-en-famille/ | 2026-11-09T09:37:08.464Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
