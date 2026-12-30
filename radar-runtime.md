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
title: "Festival International des Jeux de Cannes 2027 en famille : quel billet choisir et comment profiter des jeux avec des enfants"
subtitle: "40e édition au Palais des Festivals, du 26 au 28 février 2027 : entrée gratuite pour les moins de 16 ans, à condition de préparer billets et journée sur place"
summary: "Le Festival International des Jeux fête sa 40e édition à Cannes, du 26 au 28 février 2027, pendant les vacances d'hiver. Billet jour à 10 € dès 16 ans, moins de 16 ans gratuits avec un billet à prendre en même temps qu'un billet plein tarif : le guide pour choisir son jour, son billet et organiser la visite avec des enfants."
category: evenements
location:
  city: Cannes
  department: Alpes-Maritimes
  region: Provence-Alpes-Côte d'Azur
keywords:
  - festival des jeux cannes 2027
  - festival international des jeux cannes en famille
  - billets festival des jeux cannes
  - as d'or 2027 cannes
sources:
  - title: Festival International des Jeux de Cannes, site officiel
    url: https://www.festivaldesjeux-cannes.com/
    accessedAt: 2026-12-30
  - title: Billetterie, Festival International des Jeux de Cannes
    url: https://www.festivaldesjeux-cannes.com/participer/billetterie/
    accessedAt: 2026-12-30
  - title: FAQ, Festival International des Jeux de Cannes
    url: https://www.festivaldesjeux-cannes.com/acces-infos-pratiques/faq/
    accessedAt: 2026-12-30
  - title: Privilege Pass, Festival International des Jeux de Cannes
    url: https://www.festivaldesjeux-cannes.com/en/take-part/the-privilege-pass/
    accessedAt: 2026-12-30
  - title: Calendrier des vacances scolaires 2026-2027, Service-Public.fr
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F31952
    accessedAt: 2026-12-30
radar:
  schemaVersion: 1
  phase: 2
  mode: opportunity
  slug: festival-international-des-jeux-de-cannes-2027-en-famille-quel-billet-choisir-et-comment-profiter-des-jeux-avec-des-enfants
  decision: Choisir le bon jour et le bon billet pour la 40e édition du Festival International des Jeux de Cannes, et organiser une journée de jeux au Palais des Festivals que les enfants peuvent réellement tenir
  affiliationPotential: "Billets vendus par la billetterie officielle du festival : aucune offre partenaire vérifiée chez getyourguide.com, tiqets.com ou klook.com pour cet événement, ne pas inventer de lien partenaire pour les billets. Hébergement secondaire naturel pour les familles qui restent le week-end à Cannes, via booking.com ou expedia.fr, établissement précis à vérifier en phase suivante, prix et disponibilités à formuler au conditionnel."
  gsc:
    retrievedAt: 2026-12-30T13:22:46.173Z
    dataThrough: 2026-12-28
    signal: seasonal_opportunity
    basis: Opportunité saisonnière vérifiée via « Festival International des Jeux de Cannes, site officiel »; aucune page forte GSC n'est requise.
eventEndsAt: 2027-02-28
---

Le Festival International des Jeux tient sa 40e édition au Palais des Festivals de Cannes, 1 boulevard de la Croisette, du vendredi 26 au dimanche 28 février 2027, de 10 h à 19 h, avec un dernier accès à 18 h. L'organisateur le présente comme le plus grand festival ludique francophone. Des milliers de jeux de société sont en libre accès, animés par des professionnels, avec des nouveautés, des avant-premières, des expositions et des tournois.

Le week-end tombe pendant les vacances d'hiver des zones A et B. Cannes est en zone B, en vacances du 20 février au 8 mars 2027. Vous avez donc le temps de préparer la visite, et deux règles méritent d'être connues avant d'acheter : les moins de 16 ans entrent gratuitement, mais toute sortie du festival est définitive avec un billet jour.

## Quel billet prendre pour chaque âge

Le billet jour coûte 10 € dès 16 ans, pour le vendredi, le samedi ou le dimanche. Il s'achète sur la [billetterie officielle du festival](https://www.festivaldesjeux-cannes.com/participer/billetterie/).

Les moins de 16 ans entrent gratuitement, à une condition : leur billet gratuit se prend uniquement en même temps qu'un billet plein tarif, sur la billetterie en ligne. Un enfant sans adulte accompagnant se verra refuser l'entrée, et une pièce d'identité du mineur est obligatoire et demandée à l'entrée. Prévoyez donc la carte d'identité ou le passeport de chaque enfant, même petit. Seuls les bébés de moins d'un an sont dispensés de billet.

Le billet jour pour les personnes à mobilité réduite coûte 8 €, sur justificatif, et se demande uniquement par courriel à la billetterie. Les personnes à mobilité réduite disposent aussi d'un accès dédié à l'entrée.

Tous les billets sont non remboursables et non échangeables. Ils ne sont pas nominatifs, vous pouvez donc les offrir. Le jour J, présentez votre e-ticket en version papier ou sur téléphone. Sur place, le règlement se fait par carte bancaire à la billetterie du festival et en espèces à l'Office du Tourisme.

Concrètement, une famille de deux adultes et deux enfants de moins de 16 ans paie 20 € la journée, à condition de prendre les quatre billets dans la même commande.

## Le Pass Privilège ne sert que si vous restez plusieurs jours

Le Pass Privilège ouvre le festival dès le jeudi 25 février à 14 h, puis dès 9 h au lieu de 10 h les trois autres jours. Il donne un accès prioritaire et, surtout, des entrées et sorties illimitées, avec un bracelet remis sur place. Si le bracelet est perdu, il faut racheter un pass, dans la limite des places disponibles.

Au 30 décembre 2026, la page officielle affiche épuisées les trois formules adultes : le pass à 51 € (dès 12 ans), le Pass + à 68 € et le Pass As d'Or à 87 €, qui comprenaient notamment un jeu spécial du festival, et pour le plus cher une place à la cérémonie des As d'Or 2027. Reste le pass junior à 17 € pour les enfants de 3 à 11 ans, à demander au service billetterie, et un pass gratuit pour les moins de 3 ans. L'organisateur renvoie aussi vers la bourse de revente de billets agréée par le Palais des Festivals pour les formules épuisées. Vérifiez l'état des ventes au moment de votre achat, il peut évoluer.

Le calcul reste simple : pour une seule journée en famille, le billet jour suffit. Trois billets jour coûtent 30 € par adulte, contre 51 € pour le pass. Le pass ne se justifie que si les entrées et sorties libres ou l'heure d'avance le matin comptent vraiment pour vous.

## La règle qui organise toute la journée : on ne ressort pas

Avec un billet jour, toute sortie est définitive. Pas de pause déjeuner en ville, pas de retour à l'hôtel pour la sieste, pas d'aller-retour à la voiture. Organisez donc la journée à l'intérieur du Palais.

Pour les repas, la nourriture extérieure est interdite dans le festival. Sont acceptés les bouteilles et gourdes d'eau de 50 cl maximum, le nécessaire pour bébé et les repas ou encas liés à une pathologie, avec un certificat médical. Sur place, des foodtrucks sont installés au cœur du Village Festival et sur la Terrasse du Palais, et des espaces de restauration et de snacking ouvrent dans chaque hall. La terrasse du Palais accueille aussi des animations et un espace restauration pour cette édition anniversaire.

Pour les tout-petits, un point change tout : les poussettes doivent obligatoirement être déposées en consigne à l'entrée, comme les casques, les trottinettes et les sacs à dos volumineux. Prévoyez un porte-bébé ou une écharpe pour un enfant qui ne tient pas encore une journée entière debout.

À chaque entrée, comptez aussi la fouille des sacs et le passage aux détecteurs de métaux, dans le cadre du plan Vigipirate. Arrivez un peu en avance, surtout le matin à l'ouverture.

## Quel jour choisir, et comment se passent les parties

Le festival dure trois jours, et le programme détaillé 2027 n'est pas encore publié au 30 décembre 2026. Ne promettez donc pas une animation précise à vos enfants. Ce qui est confirmé suffit déjà : jeux de société en libre accès, mais aussi jeux vidéo, grands classiques, jeux de rôle, escape games, cartes à collectionner, jeux de construction et ateliers créatifs selon la FAQ de l'organisateur. Les jeux présentés s'essaient sur place, animés par des professionnels, et les coups de cœur s'achètent sur les stands ou dans les boutiques du festival.

Si votre emploi du temps le permet, le vendredi est le choix le plus souple : c'est un jour de semaine, même si les zones A et B sont en vacances. Le samedi concentre logiquement le plus de monde. Le dimanche convient si vous visez une journée plus courte, en gardant en tête la fermeture à 19 h et le dernier accès à 18 h.

Quand un espace affiche complet, l'organisateur conseille de visiter un autre lieu du festival et de revenir plus tard : il assure qu'au cours de la journée, chacun peut accéder à l'ensemble des activités proposées. Arrivez donc avec deux ou trois envies par enfant plutôt qu'un programme serré, et laissez les parties se décider sur place selon l'âge et la fatigue.

## Venir au Palais des Festivals

Le Palais se trouve au début de la Croisette. Selon l'organisateur, il est à moins de 10 minutes à pied de la gare de Cannes : le train est l'option la plus simple pour une journée, sans stationnement à chercher. Si vous restez le week-end, dormez dans le centre pour tout faire à pied entre la gare, le Palais et la Croisette.

Pour un séjour en famille, l'ibis Cannes Centre, 8 rue Marceau, annonce des chambres communicantes pour les familles et un lit bébé sur demande, à 10 minutes à pied du Palais et à 3 minutes de la gare selon l'hôtel. Les prix et les disponibilités pour le week-end du festival se vérifient au moment de la réservation : en pleine période de vacances et d'édition anniversaire, réservez tôt.

Pour le reste du séjour, notre [guide de Cannes en famille](/destinations/provence-alpes-cote-d-azur/alpes-maritimes/cannes/) couvre le Suquet, la Croisette et les sorties autour du Palais, et les [îles de Lérins en famille](/articles/voyages/iles-de-lerins-en-famille-quelle-ile-choisir-et-comment-organiser-la-traversee/) font une belle journée de plein air si vous prolongez le week-end après le festival.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | Festival des Jeux de Cannes 2027 en famille: billets, âges et visite | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-cite-en-jeux-2026-a-colomiers-quel-jour-choisir-avec-des-enfants/ | Festival Cité en Jeux 2026 à Colomiers: quel jour choisir avec des enfants | evenements | Colomiers, Haute-Garonne, Occitanie
- /articles/voyages/iles-de-lerins-en-famille-quelle-ile-choisir-et-comment-organiser-la-traversee/ | Îles de Lérins en famille: quelle île choisir et comment organiser la traversée ? | voyages | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | Noël 2026 à Cannes en famille: marché du centre et Palm Beach | evenements | Cannes, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/cuisine/anchois-de-collioure-quelle-visite-choisir-avec-des-enfants/ | Anchois de Collioure: quelle visite choisir avec des enfants? | cuisine | Collioure, Pyrénées-Orientales, Occitanie
- /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | Festival Enfantillages 2026 à Valbonne: spectacles et cinéma en famille | evenements | Valbonne, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/le-vaisseau-a-strasbourg-quel-billet-choisir-pour-une-sortie-avec-des-enfants/ | Le Vaisseau à Strasbourg: quel billet choisir pour une sortie avec des enfants | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/bons-plans/pass-lozere-comment-profiter-des-reductions-en-famille/ | Pass'Lozère: comment profiter des réductions en famille | bons-plans | Mende, Lozère, Occitanie
- /articles/cuisine/confiserie-florian-aux-gorges-du-loup-en-famille-visite-gratuite-degustation-et-douceurs-aux-fleurs/ | Confiserie Florian aux Gorges du Loup en famille: visite gratuite, dégustation et douceurs aux fleurs | cuisine | Tourrettes-sur-Loup, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/carnaval-de-nice-2027-en-famille-promenoirs-gratuits-batailles-de-fleurs-et-corsos-a-choisir-selon-l-age/ | Carnaval de Nice 2027 en famille: promenoirs gratuits, batailles de fleurs et corsos à choisir selon l'âge | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/maison/compostage-dans-les-alpes-maritimes-ou-obtenir-un-composteur-gratuit-ou-une-aide/ | Compostage dans les Alpes-Maritimes: où obtenir un composteur gratuit ou une aide ? | maison | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/aller-a-la-neige-sans-voiture-depuis-nice-en-famille-les-bus-de-l-hiver-2026-2027/ | Aller à la neige sans voiture depuis Nice en famille: les bus de l'hiver 2026-2027 | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/littoral-des-alpes-maritimes-en-famille-se-deplacer-sans-voiture/ | Littoral des Alpes-Maritimes en famille: se déplacer sans voiture | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/ | Ateliers parfum à Grasse en famille: lesquels choisir selon l'âge ? | activites | Grasse, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | Parc Phoenix à Nice en famille: serre tropicale, animaux et jeux | activites | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/fete-du-citron-2027-a-menton-en-famille-que-voir-et-combien-prevoir/ | Fête du Citron 2027 à Menton en famille: que voir et combien prévoir ? | evenements | Menton, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-a-nice-2026-en-famille-village-spectacles-gratuits-et-creche-que-choisir/ | Noël à Nice 2026 en famille: village, spectacles et crèche | evenements | Nice, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/sorties/villa-ephrussi-de-rothschild-en-famille-que-voir-dans-la-villa-et-les-jardins/ | Villa Ephrussi de Rothschild en famille: que voir dans la villa et les jardins? | sorties | Saint-Jean-Cap-Ferrat, Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/evenements/salon-de-l-agriculture-2027-a-paris-en-famille-animaux-billets-et-parcours-selon-l-age-des-enfants/ | Salon de l'Agriculture 2027 à Paris en famille: animaux, billets et parcours selon l'âge des enfants | evenements | Paris, Paris, Île-de-France
- /articles/evenements/parc-locagonfle-2027-a-colmar-en-famille-onze-jours-de-jeux-gonflables-du-19-fevrier-au-1er-mars/ | Parc Locagonfle 2027 à Colmar en famille: onze jours de jeux gonflables, du 19 février au 1er mars | evenements | Colmar, Haut-Rhin, Grand Est
- /articles/evenements/experimenta-2027-a-grenoble-en-famille-des-expositions-gratuites-a-la-bastille-et-au-museum/ | EXPERIMENTA 2027 à Grenoble en famille: des expositions gratuites à la Bastille et au Muséum | evenements | Grenoble, Isère, Auvergne-Rhône-Alpes
- /articles/evenements/dinos-alive-a-portet-sur-garonne-en-famille-dinosaures-grandeur-nature-et-billets/ | Dinos Alive à Portet-sur-Garonne en famille: dinosaures grandeur nature et billets | evenements | Portet-sur-Garonne, Haute-Garonne, Occitanie

### Historique Radar lié

- refresh | /articles/activites/ateliers-parfum-a-grasse-en-famille-lesquels-choisir-selon-l-age/ | 2026-12-03T17:30:25.656Z
- refresh | /articles/activites/parc-phoenix-a-nice-en-famille-serre-tropicale-animaux-et-jeux/ | 2026-11-27T09:00:22.858Z
- refresh | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-11-23T16:28:22.944Z
- refresh | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-11-17T13:33:26.086Z
- opportunity | /articles/evenements/noel-2026-a-cannes-en-famille-marche-du-centre-ou-village-du-palm-beach/ | 2026-10-31T22:36:58.800Z
- opportunity | /articles/evenements/festival-international-des-jeux-de-cannes-2027-en-famille-quel-jour-et-quel-billet-choisir/ | 2026-10-28T09:26:08.391Z
- opportunity | /articles/evenements/festival-enfantillages-2026-a-valbonne-spectacles-gratuits-et-cinema-selon-l-age/ | 2026-10-26T03:35:31.605Z
- opportunity | /articles/evenements/noel-a-nice-2026-en-famille-village-spectacles-gratuits-et-creche-que-choisir/ | 2026-10-25T04:31:33.540Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
