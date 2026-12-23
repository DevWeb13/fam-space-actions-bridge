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
title: "Festival Momix 2027 à Kingersheim: quels spectacles choisir selon l'âge des enfants"
subtitle: Du 29 janvier au 7 février 2027, plus de 30 spectacles dès la naissance, des pass famille et des animations gratuites les deux week-ends
summary: "Momix 2027 à Kingersheim: choisir les spectacles selon l'âge des enfants, comparer billets à l'unité et pass famille, et profiter des animations gratuites entre les séances."
category: evenements
location:
  city: Kingersheim
  department: Haut-Rhin
  region: Grand Est
keywords:
  - Festival Momix 2027
  - Momix Kingersheim famille
  - spectacle jeune public Haut-Rhin
sources:
  - title: "Festival Momix: programme des spectacles 2027"
    url: https://www.momix.org/spectacles/
  - title: "Festival Momix: animations en famille entre les spectacles"
    url: https://www.momix.org/des-animations-a-partager-en-famille-entre-les-spectacles/
  - title: "Festival Momix: billetterie et tarifs"
    url: https://www.momix.org/tickets/
  - title: "Festival Momix: venir au festival"
    url: https://www.momix.org/getting-to-the-festival/
  - title: "CRÉA de Kingersheim: festival Momix"
    url: https://www.crea-kingersheim.com/momix/
  - title: "B&B Hotel Mulhouse Kingersheim: chambres familiales"
    url: https://www.hotel-bb.com/en/hotel/mulhouse-kingersheim
radar:
  schemaVersion: 1
  phase: 2
  mode: opportunity
  slug: festival-momix-2027-a-kingersheim-quels-spectacles-choisir-selon-l-age-des-enfants
  decision: Choisir, pour le week-end du 30-31 janvier ou du 6-7 février 2027, les spectacles adaptés à l'âge de chaque enfant et la formule la moins chère entre billets à l'unité et pass Momix, en tenant compte des animations gratuites entre les séances.
  affiliationPotential: "Hébergement de week-end à Kingersheim: B&B Hotel Mulhouse Kingersheim, 13B rue de la Griotte, chambres familiales pour 2 adultes et 1 enfant seulement, fiche Trip.com (secours) vérifiée avec caution de 100 € et aucun lit d'appoint; vérifier en phase 2 une fiche Expedia.fr exacte du même établissement avant tout lien, sinon garder Trip.com. Billetterie du festival directe, aucun lien billets partenaire à inventer."
  gsc:
    retrievedAt: 2026-12-23T01:22:45.054Z
    dataThrough: 2026-12-21
    signal: seasonal_opportunity
    basis: "Opportunité saisonnière vérifiée via « Festival Momix: animations en famille entre les spectacles »; aucune page forte GSC n'est requise."
eventEndsAt: 2027-02-07
---

La 36e édition du festival Momix se tient du vendredi 29 janvier au dimanche 7 février 2027 à Kingersheim, près de Mulhouse. Le festival, porté par le CRÉA, annonce plus de 30 spectacles jeune public, de la naissance à l'adolescence. Les spectacles se jouent dans plusieurs lieux de Kingersheim, dont le CRÉA, l'Espace Tival et la salle Cité Jardin, et certains partent en balade dans des salles partenaires, comme le Théâtre de la Sinne à Mulhouse.

En semaine, beaucoup de séances relèvent des journées professionnelles, du 2 au 5 février, ou des scolaires. Pour les familles, ce sont les deux week-ends, les 30 et 31 janvier puis les 6 et 7 février, qui concentrent les séances tout public et les animations gratuites. La billetterie en ligne est déjà ouverte, et certaines séances affichaient complet dès le 23 décembre : mieux vaut choisir ses spectacles sans attendre. Le [programme complet](https://www.momix.org/spectacles/) donne l'âge, la durée et le lieu de chaque spectacle.

## Quels spectacles choisir selon l'âge

Chaque spectacle indique un âge minimum, et beaucoup sont sans paroles, ce qui aide les plus jeunes. Attention, tous ne jouent pas les deux week-ends : certains titres ne sont là qu'un seul week-end, voire une seule journée.

- **Dès la naissance :** *Parlecœur*, 45 minutes suivies de 10 minutes d'exploration, pensé pour les 0 à 3 ans, au Village des Enfants les samedi 6 et dimanche 7 février. Plusieurs séances étaient déjà complètes le 23 décembre.
- **Dès 6 mois :** *Au fond des mers*, 25 minutes sans paroles, au CRÉA les samedi 30 et dimanche 31 janvier.
- **Dès 18 mois :** *Debout, de bois*, 25 minutes sans paroles, au CRÉA les 30 et 31 janvier à 9 h 45, 11 h et 17 h. Un bon premier spectacle, court et en journée.
- **Dès 2 ans :** *Antes de…*, 40 minutes sans paroles, salle Cité Jardin le samedi 6 février à 9 h 30 et le dimanche 7 février à 10 h et 16 h.
- **Dès 3 ans :** *Murmures*, 30 minutes sans paroles, au Hangar 1 les 30 et 31 janvier. Le second week-end, *Cube* (55 minutes) se joue le samedi 6 février à 16 h au Théâtre de la Sinne à Mulhouse, mais la séance affichait complet le 23 décembre.
- **Dès 4 ans :** *Souvenirshop*, 40 minutes sans paroles, uniquement le dimanche 31 janvier à l'Espace Tival.
- **Dès 5 ans :** *Hopeful Monsters*, 40 minutes sans paroles, salle Cité Jardin le samedi 30 janvier à 11 h et 16 h et le dimanche 31 janvier à 14 h 30. Ou *Keur Mame Boye*, 35 minutes, au Hangar 2, avec trois séances par jour les 30 et 31 janvier.
- **Dès 8 ans :** *Diva Syndicat*, 1 heure, ouvre le festival le vendredi 29 janvier à 19 h à l'Espace Tival, avec une seconde séance le samedi 30 janvier à 14 h.
- **Dès 10 ans :** *Mytho ! #4*, 1 h 20 autour du mythe de Thésée, au Village des Enfants les 6 et 7 février.
- **Dès 13 ans :** *Random*, 1 h 20, le samedi 30 janvier à 20 h et le dimanche 31 janvier à 16 h 30 à l'école de la Strueth.

Pour les spectacles sans horaire indiqué ici, les heures de séance se choisissent directement sur la billetterie en ligne du festival.

## Billets à l'unité ou pass : le calcul pour une famille

Pour les spectacles à Kingersheim, les tarifs annoncés sont de 12 € en plein tarif, 7 € pour les moins de 16 ans, et 7 € en tarif unique pour les spectacles courts de 40 minutes ou moins. Les pass existent en version 3 ou 5 spectacles : 15 € ou 20 € pour un enfant de moins de 16 ans, 30 € ou 45 € pour un adulte, et 70 € ou 100 € pour le pass famille, qui couvre 4 personnes dont au moins 2 enfants de moins de 16 ans. Les pass sont valables à Kingersheim et au Théâtre de la Sinne, hors le spectacle-repas *Les Grands Fourneaux*.

Prenons une famille de 2 adultes et 2 enfants. En billets à l'unité, un spectacle plein tarif coûte 38 € pour les quatre. Trois spectacles reviennent donc à 114 €, contre 70 € avec le pass famille 3 spectacles. Sur cinq spectacles, l'écart se creuse encore : 190 € à l'unité contre 100 € en pass. Le pass famille est donc vite rentable dès que vous visez trois spectacles dans le week-end.

Deux nuances avant de choisir. Si vous ne prenez que des spectacles courts à 7 €, le pass adulte perd son intérêt : trois spectacles courts coûtent 21 € à l'unité, contre 30 € en pass 3 spectacles. Le pass enfant, lui, reste gagnant dans tous les cas, à 5 € le spectacle en pass 3 et 4 € en pass 5. Et si vous êtes 2 adultes et 1 enfant, le pass famille ne s'applique pas, puisqu'il faut être 4 : combinez plutôt deux pass adultes et un pass enfant, soit 75 € pour trois spectacles chacun, contre 93 € à l'unité en plein tarif.

Petite vigilance : au 23 décembre, la [page tarifs du festival](https://www.momix.org/tickets/) affichait encore un libellé 2026, alors que les montants annoncés pour 2027 sont les mêmes. Vérifiez le montant affiché au moment de payer. Les billets s'achètent en ligne, par téléphone au 03 89 50 68 50, ou à la billetterie du CRÉA, 27 rue de Hirschau à Kingersheim. Pour les spectacles en balade chez un partenaire, vérifiez la billetterie du lieu concerné.

## Entre les spectacles : les animations gratuites

Les deux week-ends, des [animations gratuites](https://www.momix.org/des-animations-a-partager-en-famille-entre-les-spectacles/) remplissent les temps morts entre deux séances. La Maison des Choubidous, à la Maison de la Citoyenneté, accueille les tout-petits dès la naissance, de 9 h à 12 h et de 14 h à 17 h, avec jeux, comptines et petites histoires. C'est l'endroit où souffler avec un bébé entre deux spectacles. À la médiathèque, Momix en sérigraphie permet de personnaliser vêtements et supports apportés de la maison, de 14 h à 18 h.

Le premier week-end, Briques en scène propose une mosaïque géante en LEGO au CRÉA, les 30 et 31 janvier. Le second week-end est plus dense : la BadaBoum aux Sheds le samedi 6 février, avec fabrication d'accessoires dès 5 ans de 14 h à 16 h puis la boum dansante à 16 h, et Tous en piste, initiation aux arts du cirque pour les 5 à 11 ans au CRÉA, le samedi après-midi et le dimanche.

Quelques ateliers sont payants, sur réservation en billetterie en ligne : 2 € pour les ateliers parents-enfants dès 5 ans le second week-end, et 5 € pour Place au jeu, initiation au théâtre pour les 8 à 12 ans, le dimanche 31 janvier de 10 h à 12 h.

## Venir à Kingersheim et dormir sur place

Depuis Mulhouse, le festival indique le tram Soléa ligne 1 direction Châtaignier jusqu'au terminus, puis le bus C4 direction Wittenheim Sainte-Barbe, descente à l'arrêt Hirschau, à 5 minutes à pied du CRÉA. En voiture, comptez la sortie 32 de l'A35 ou la sortie 18b de l'A36, direction Kingersheim. Le détail des itinéraires figure sur la [page d'accès du festival](https://www.momix.org/getting-to-the-festival/).

Si vous transformez la sortie en week-end, le [B&B Hotel Mulhouse Kingersheim](https://agoda.com/en-ie/hotel-roi-soleil-mulhouse-kingersheim/hotel/wittenheim-fr.html), 13B rue de la Griotte à Kingersheim, propose des chambres familiales pour 2 adultes et 1 enfant, avec parking privé gratuit et petit déjeuner enfant à petit prix jusqu'à 10 ans. Prévoyez une caution de 100 € par carte, et notez qu'aucun lit d'appoint n'est possible : pour un deuxième enfant, ce n'est pas la bonne adresse. Les familles de 4 personnes seront mieux au [ResidHotel Mulhouse Centre](https://www.trip.com/hotels/reiningue-hotel-detail-2140424/residhotel-mulhouse-centre/), 49 rue de la Sinne à Mulhouse, dont l'appartement 2 pièces accueille jusqu'à 4 personnes avec kitchenette, ce qui aide pour les repas des enfants. Le parking y est payant et une caution est demandée. Dans les deux cas, vérifiez prix et disponibilités pour les dates du festival au moment de réserver.

Pour prolonger le séjour dans le Haut-Rhin, Mulhouse se visite facilement en famille : notre guide des [trois musées gratuits de Mulhouse](/articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/) et celui de la [Cité du Train](/articles/sorties/cite-du-train-a-mulhouse-en-famille-que-voir-selon-l-age/) donnent des idées selon l'âge des enfants. Et si vous poussez jusqu'à Colmar, le [musée Unterlinden](/articles/activites/musee-unterlinden-en-famille-partir-a-la-rencontre-des-monstres-a-colmar/) vaut le détour en famille.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | Festival Enfantillages 2026 à Valbonne: spectacles et cinéma en famille | evenements | Valbonne, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/bons-plans/mulhouse-trois-musees-gratuits-pour-une-journee-culturelle-avec-des-enfants/ | Mulhouse: trois musées gratuits pour une journée culturelle avec des enfants | bons-plans | Mulhouse, Haut-Rhin, Grand Est
- /articles/evenements/festival-au-bonheur-des-momes-2026-en-famille/ | Au Bonheur des Mômes 2026: pass, spectacles et journée au Grand-Bornand | evenements | Le Grand-Bornand, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/atelier-chocolat-a-colmar-avec-des-enfants-fabriquer-sa-tablette-chez-choco-story/ | Atelier chocolat à Colmar avec des enfants: fabriquer sa tablette chez Choco-Story | cuisine | Colmar, Haut-Rhin, Grand Est
- /articles/sorties/cite-du-train-a-mulhouse-en-famille-que-voir-selon-l-age/ | Cité du Train à Mulhouse en famille: que voir selon l’âge ? | sorties | Mulhouse, Haut-Rhin, Grand Est
- /articles/activites/port-aux-cerises-a-draveil-quelle-activite-choisir-selon-l-age-des-enfants/ | Port aux Cerises à Draveil: quelle activité choisir selon l'âge des enfants? | activites | Draveil, Essonne, Île-de-France
- /articles/voyages/tour-eiffel-en-famille-sommet-ou-2e-etage-quel-billet-choisir-selon-l-age-des-enfants/ | Tour Eiffel en famille: sommet ou 2e étage, quel billet choisir selon l'âge des enfants ? | voyages | Paris, Paris, Île-de-France
- /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | Festival du court métrage de Clermont-Ferrand 2027 en famille: quelles séances choisir? | evenements | Clermont-Ferrand, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/activites/musee-unterlinden-en-famille-partir-a-la-rencontre-des-monstres-a-colmar/ | Musée Unterlinden en famille: partir à la rencontre des monstres à Colmar | activites | Colmar, Haut-Rhin, Grand Est
- /articles/bons-plans/pass-alsace-hiver-2026-2027-est-il-rentable-en-famille-dans-le-haut-rhin/ | Pass’Alsace Hiver 2026-2027: est-il rentable en famille dans le Haut-Rhin ? | bons-plans | Haut-Rhin, Grand Est
- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: horaires, rendez-vous et ateliers gratuits | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/maison/humidite-et-moisissures-en-hiver-dans-le-haut-rhin-que-faire-et-qui-contacter/ | Humidité et moisissures en hiver dans le Haut-Rhin: que faire et qui contacter ? | maison | Haut-Rhin, Grand Est
- /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | Bédéciné 2026 à Illzach en famille: ateliers, spectacles et billets | evenements | Illzach, Haut-Rhin, Grand Est
- /articles/evenements/festival-du-livre-de-colmar-2026-en-famille-dates-ateliers-et-acces/ | Festival du Livre de Colmar 2026 en famille: dates, horaires et animations jeunesse | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | Colmar avec des enfants quand il pleut: quel musée choisir ? | vie-pratique | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | Marché de Noël de Mulhouse 2026 en famille: horaires, étoffe et animations | evenements | Mulhouse, Haut-Rhin, Grand Est
- /articles/activites/noel-2026-a-l-ecomusee-d-alsace-en-famille-quand-venir-et-que-prevoir/ | Noël 2026 à l'Écomusée d'Alsace en famille: quand venir et que prévoir? | activites | Ungersheim, Haut-Rhin, Grand Est
- /articles/evenements/repto-terra-expo-a-colmar-faut-il-y-aller-avec-des-enfants/ | Repto Terra Expo à Colmar: faut-il y aller avec des enfants? | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/cite-immersive-viking-a-rouen-en-famille-parcours-age-des-enfants-et-tarifs/ | Cité Immersive Viking à Rouen en famille: parcours, âge des enfants et tarifs | evenements | Rouen, Seine-Maritime, Normandie
- /articles/evenements/carnaval-de-dunkerque-2027-en-famille-choisir-la-bonne-bande-avec-des-enfants/ | Carnaval de Dunkerque 2027 en famille: choisir la bonne bande avec des enfants | evenements | Dunkerque, Nord, Hauts-de-France
- /articles/evenements/festi-bocca-2027-a-bonifacio-un-week-end-gourmand-en-famille-dans-la-citadelle/ | Festi Bocca 2027 à Bonifacio: un week-end gourmand en famille dans la citadelle | evenements | Bonifacio, Corse-du-Sud, Corse

### Historique Radar lié

- opportunity | /articles/evenements/bedecine-2026-a-illzach-en-famille-ateliers-et-spectacles-selon-l-age/ | 2026-10-23T12:33:36.649Z
- refresh | /articles/vie-pratique/colmar-avec-des-enfants-quand-il-pleut-quel-musee-choisir/ | 2026-11-10T12:29:29.138Z
- refresh | /articles/evenements/festival-du-court-metrage-de-clermont-ferrand-2027-en-famille-quelles-seances-choisir/ | 2026-12-21T23:23:31.359Z
- opportunity | /articles/evenements/festival-du-livre-de-colmar-2026-en-famille-dates-ateliers-et-acces/ | 2026-10-20T08:52:25.825Z
- opportunity | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-10-26T03:35:31.605Z
- refresh | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-11-23T16:28:22.944Z
- refresh | /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | 2026-12-23T07:22:17.607Z
- opportunity | /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | 2026-10-19T09:37:22.517Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
