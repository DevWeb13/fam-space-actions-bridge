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
title: "Parents d’ados dans l’Yonne: contacter la Maison des adolescents"
subtitle: Quelle place prendre dans la démarche et comment préparer un premier échange
summary: "Conflits, difficultés scolaires, inquiétudes: comment solliciter la Maison des adolescents de l’Yonne et préparer un premier échange."
slug: parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents
status: published
publishedAt: 2026-11-22T04:30:32+01:00
updatedAt: null
category: parentalite
readingTime: 3
publicationOrigin: region
location:
  city: ""
  department: Yonne
  region: Bourgogne-Franche-Comté
topic:
  key: parentalite|yonne|parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents|2026
  keywords:
    - Maison des adolescents de l’Yonne
    - soutien aux parents d’adolescents
image:
  src: /images/articles/2026/11/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents.webp
  alt: Vue des quais et des monuments d'Auxerre, dans l'Yonne
sources:
  - title: CHS de l’Yonne, Maison des adolescents
    url: https://chs-yonne.fr/patients-et-proches/dispositifs-specifiques/maison-des-adolescents/
  - title: Gouvernement, livret Parlons santé mentale
    url: https://www.info.gouv.fr/upload/media/mixed/0001/15/c4a9c6a6bde68ba340ebe6ba52527b2a2d28d4b0.pdf
  - title: Assurance Maladie, des lieux d’écoute et d’accompagnement des adolescents
    url: https://www.ameli.fr/assure/sante/themes/puberte/lieux-ecoute-accompagnement
  - title: 3114, numéro national de prévention du suicide
    url: https://3114.fr/
  - title: Ministère de l’Éducation nationale, agir pour la santé mentale des enfants et des jeunes
    url: https://www.education.gouv.fr/agir-pour-la-sante-mentale-des-enfants-et-des-jeunes-450198
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/parentalite/(2026)/(11)/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/index.md
  targetSha: 544747f6dce25aab1dadf97814e3a3dcdae685c9
  targetUrl: /articles/parentalite/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/
  decision: Pouvoir contacter simplement la Maison des adolescents d’Auxerre ou de Sens, par téléphone ou courriel, afin de demander comment organiser un premier échange pour un adolescent ou ses parents.
  affiliationPotential: "Aucune affiliation naturelle: dispositif public d’écoute et d’orientation des adolescents et de leurs familles."
  gsc:
    retrievedAt: 2026-12-08T06:37:40.255Z
    dataThrough: 2026-12-06
    signal: uncertain
    basis: "Visibilité récente : 39 impressions sur trois jours, puis 9 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-30
    peakEnd: 2026-12-02
    recentStart: 2026-12-04
    recentEnd: 2026-12-06
    peakImpressions: 39
    recentImpressions: 9
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.227
    focusQueries:
      - maison des ados auxerre
      - maison des adolescents auxerre
      - maison des adolescents sens
      - mda sens
      - modalités de prise de rendez-vous
---

## Mission retenue
Compléter les moyens de contact officiels des deux sites de la Maison des adolescents de l’Yonne. Refresh factuel limité, sans réécriture du guide.

## Pourquoi cette mission
L’article publié contient déjà les bonnes adresses, les numéros principaux, les horaires, le rôle des parents et les précautions en cas de crise. Mais la page de l’établissement gestionnaire publie aussi un deuxième téléphone pour Auxerre (09 60 15 82 58), ainsi qu’un courriel pour chaque site (mda.auxerre@chs-yonne.fr et mda.sens@chs-yonne.fr), absents de l’article. Ces alternatives rendent la prise de contact plus concrète quand le téléphone ne répond pas. Lacune vérifiée indépendamment du signal GSC « uncertain »: la baisse de visibilité n'a pas de cause démontrée.

## Décision du lecteur
Identifier la bonne antenne et joindre l’équipe par un moyen adapté, sans confondre les coordonnées des deux villes ni supposer qu’une visite est possible sans rendez-vous.

## Faits à traiter
- Auxerre: conserver 31 rue du Colonel Arnaud Beltrame, 89000 Auxerre, le 03 86 40 65 05 et les permanences actuelles; ajouter le numéro alternatif 09 60 15 82 58 et mda.auxerre@chs-yonne.fr.
- Sens: conserver 1 rue Sainte Béate, 89100 Sens, le 03 86 83 78 98 et les horaires; ajouter mda.sens@chs-yonne.fr.
- Conserver les informations utiles existantes: jeunes de 11 à 21 ans, accueil des familles, gratuité, contacts des points d’écoute via l’antenne de rattachement, démarche possible des parents, confidentialité à vérifier avec l’équipe, préparation du premier échange, 3114 et 15 en cas de crise. Ne pas présenter les horaires de permanence comme une promesse de rendez-vous immédiat.
- Ne pas reprendre des coordonnées anciennes ou contradictoires figurant dans des annuaires tiers. Éviter les répétitions et n’ajouter aucune nouvelle section si un ajout bref à « Qui contacter dans l’Yonne ? » suffit.

## Sources de départ
- CHS de l’Yonne, Maison des adolescents, site gestionnaire et coordonnées des deux antennes: https://chs-yonne.fr/patients-et-proches/dispositifs-specifiques/maison-des-adolescents/
- CHS de l’Yonne, accueil MDA Auxerre: https://chs-yonne.fr/ou-consulter/moins-de-18-ans/pole-psychiatrie-infento-juvenile-auxerre/
- CHS de l’Yonne, accueil MDA Sens: https://chs-yonne.fr/ou-consulter/moins-de-18-ans/sens/

## Affiliation
Aucune offre commerciale pertinente; ne pas ajouter d’hébergement, de billetterie ni de lien marchand.

## Continuations internes
- Préserver les liens institutionnels existants sur les aides aux adolescents et le 3114.
- Laisser les coordonnées détaillées des points d’écoute dans la ressource de l’établissement; indiquer qu'il faut contacter l'antenne de rattachement.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/parentalite/(2026)/(11)/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/index.md

---
title: "Parents d’ados dans l’Yonne: contacter la Maison des adolescents"
subtitle: Quelle place prendre dans la démarche et comment préparer un premier échange
summary: "Conflits, difficultés scolaires, inquiétudes: comment solliciter la Maison des adolescents de l’Yonne et préparer un premier échange."
slug: parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents
status: published
publishedAt: 2026-11-22T04:30:32+01:00
updatedAt: null
category: parentalite
readingTime: 3
publicationOrigin: region
location:
  city: ""
  department: Yonne
  region: Bourgogne-Franche-Comté
topic:
  key: parentalite|yonne|parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents|2026
  keywords:
    - Maison des adolescents de l’Yonne
    - soutien aux parents d’adolescents
image:
  src: "/images/articles/2026/11/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents.webp"
  alt: "Vue des quais et des monuments d'Auxerre, dans l'Yonne"
sources:
  - title: CHS de l’Yonne, Maison des adolescents
    url: https://chs-yonne.fr/patients-et-proches/dispositifs-specifiques/maison-des-adolescents/
  - title: Gouvernement, livret Parlons santé mentale
    url: https://www.info.gouv.fr/upload/media/mixed/0001/15/c4a9c6a6bde68ba340ebe6ba52527b2a2d28d4b0.pdf
  - title: Assurance Maladie, des lieux d’écoute et d’accompagnement des adolescents
    url: https://www.ameli.fr/assure/sante/themes/puberte/lieux-ecoute-accompagnement
  - title: 3114, numéro national de prévention du suicide
    url: https://3114.fr/
  - title: Ministère de l’Éducation nationale, agir pour la santé mentale des enfants et des jeunes
    url: https://www.education.gouv.fr/agir-pour-la-sante-mentale-des-enfants-et-des-jeunes-450198
---

Les échanges avec votre adolescent deviennent difficiles, l’école vous alerte ou son mal-être vous inquiète? Dans l’Yonne, la **Maison des adolescents accueille les jeunes de 11 à 21 ans et leurs familles**. Rattachée au Centre hospitalier spécialisé de l’Yonne, elle propose écoute, conseils, orientation et accompagnement à Auxerre et Sens.

Les préoccupations scolaires, relationnelles, sociales ou de santé font partie de son [champ d’intervention](https://chs-yonne.fr/patients-et-proches/dispositifs-specifiques/maison-des-adolescents/). Vous pouvez prendre contact sans avoir à poser vous-même un diagnostic.

## Les parents ont aussi leur place

**L’accueil des parents et des proches fait partie des missions de la structure.** Vous pouvez donc la solliciter même si votre adolescent n’a pas demandé d’aide.

Au premier appel, expliquez brièvement ce qui vous inquiète. Si vous souhaitez venir sans lui, demandez: «Puis-je être reçu seul pour parler de mes difficultés et réfléchir à la manière de lui proposer de venir?»

L’accueil dans les Maisons des adolescents est gratuit, comme le rappelle le [livret gouvernemental «Parlons santé mentale», page 7](https://www.info.gouv.fr/upload/media/mixed/0001/15/c4a9c6a6bde68ba340ebe6ba52527b2a2d28d4b0.pdf). Faites préciser par l’équipe les modalités locales, notamment la nécessité d’un rendez-vous.

## Qui contacter dans l’Yonne?

Le CHS publie les [coordonnées et horaires de permanence](https://chs-yonne.fr/patients-et-proches/dispositifs-specifiques/maison-des-adolescents/) suivants:

- **Auxerre**: 31 rue du Colonel Arnaud Beltrame, 89000 Auxerre. Téléphone: **[03 86 40 65 05](tel:+33386406505)**. Du lundi au jeudi, de 13 h 30 à 17 h 30, et le vendredi, de 13 h 30 à 19 h.
- **Sens**: 1 rue Sainte Béate, 89100 Sens. Téléphone: **[03 86 83 78 98](tel:+33386837898)**. Du lundi au vendredi, de 13 h 30 à 17 h 30.

Des points d’écoute complètent ces deux sites dans le département. Pour organiser une rencontre, il faut contacter le site permanent dont ils dépendent. Indiquez votre commune lors de l’appel pour connaître le lieu et le créneau disponibles avant de vous déplacer.

## Proposer la démarche à votre adolescent

Choisissez si possible un moment où le conflit est retombé. Vous pouvez partir de votre propre difficulté: «Nos échanges sont devenus compliqués et je ne sais plus bien comment m’y prendre. Je voudrais demander conseil. Est-ce que tu accepterais qu’on regarde ensemble ce que propose la Maison des adolescents?»

Présenter ainsi la démarche permet de vous y associer, sans faire du rendez-vous une sanction.

Avant de lui expliquer comment l’entretien se passera, demandez à l’équipe s’il peut être reçu seul, comment les parents sont associés et quelles sont les règles de confidentialité et leurs limites. Vous pourrez lui transmettre des informations précises plutôt que lui promettre un déroulement encore incertain.

## Préparer le premier échange

Quelques notes peuvent vous aider à expliquer la situation:

- deux ou trois exemples concrets, depuis quand les difficultés existent et ce qu’elles changent au quotidien;
- ce que vous avez déjà essayé et ce qui a aidé, même ponctuellement;
- les professionnels déjà sollicités, si c’est le cas;
- la question à laquelle vous aimeriez trouver une première réponse.

L’[Assurance Maladie présente les Maisons des adolescents](https://www.ameli.fr/assure/sante/themes/puberte/lieux-ecoute-accompagnement) comme des lieux d’entretien pouvant ensuite proposer une orientation vers un professionnel de santé selon les besoins. Un premier contact ne préjuge donc pas de la suite.

Avant de terminer l’échange, faites préciser la prochaine étape: un autre entretien, un accueil de votre adolescent ou une orientation. Si un autre interlocuteur est conseillé, demandez ses coordonnées et qui doit prendre rendez-vous.

## Si votre inquiétude concerne des idées suicidaires

Vous pouvez appeler le **[3114](tel:3114)** pour vous-même ou pour un proche. Ce [numéro national de prévention du suicide](https://3114.fr/) est gratuit et accessible 24 heures sur 24, tous les jours. N’attendez pas un rendez-vous à la Maison des adolescents pour solliciter cette aide.

**En cas de danger immédiat ou de risque vital, appelez le [15](tel:15)**, conformément aux [consignes institutionnelles pour les situations de crise](https://www.education.gouv.fr/agir-pour-la-sante-mentale-des-enfants-et-des-jeunes-450198).

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/sorties/grottes-d-arcy-sur-cure-avec-des-enfants-quelle-visite-choisir/ | Grottes d'Arcy-sur-Cure avec des enfants: quelle visite choisir? | sorties | Arcy-sur-Cure, Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | Maison des Parents aux Pennes-Mirabeau: ateliers gratuits et accueil des familles | parentalite | Les Pennes-Mirabeau, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/parentalite/maison-pour-les-parents-a-mulhouse-des-ateliers-pour-mieux-vivre-le-quotidien-familial/ | Maison pour les parents à Mulhouse: des ateliers pour mieux vivre le quotidien familial | parentalite | Mulhouse, Haut-Rhin, Grand Est
- /articles/evenements/nuit-des-chateaux-2026-a-tanlay-visite-aux-bougies-avec-des-enfants-les-16-et-17-octobre/ | Nuit des Châteaux 2026 à Tanlay: visites aux bougies les 16 et 17 octobre | evenements | Tanlay, Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/parents-en-deux-sevres-ou-trouver-une-ecoute-et-un-accompagnement/ | Parents en Deux-Sèvres: où trouver une écoute et un accompagnement ? | parentalite | Deux-Sèvres, Nouvelle-Aquitaine
- /articles/parentalite/maison-des-parents-a-guingamp-quand-y-aller-et-quel-service-choisir/ | Maison des Parents à Guingamp: quand y aller et quel service choisir ? | parentalite | Guingamp, Côtes-d'Armor, Bretagne
- /articles/parentalite/l-ilot-des-familles-a-tarbes-quels-ateliers-pour-les-parents-d-enfants-de-0-a-6-ans/ | L'îlot des Familles à Tarbes: quels ateliers pour les parents d'enfants de 0 à 6 ans? | parentalite | Tarbes, Hautes-Pyrénées, Occitanie
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-gard-jouer-rencontrer-d-autres-familles-et-trouver-du-soutien/ | Lieux d'accueil enfants-parents dans le Gard: jouer, rencontrer d'autres familles et trouver du soutien | parentalite | Gard, Occitanie
- /articles/parentalite/parents-d-ados-dans-l-yonne-contacter-la-maison-des-adolescents/ | Parents d’ados dans l’Yonne: contacter la Maison des adolescents | parentalite | Yonne, Bourgogne-Franche-Comté
- /articles/activites/parc-du-moulin-a-tan-a-sens-une-sortie-nature-gratuite-en-famille/ | Parc du Moulin à Tan à Sens: une sortie nature gratuite en famille | activites | Sens, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/train-du-pere-noel-a-toucy-2026-horaires-tarifs-et-reservation/ | Train du Père Noël à Toucy 2026: horaires, tarifs et réservation | evenements | Toucy, Yonne, Bourgogne-Franche-Comté
- /articles/voyages/visiter-guedelon-avec-des-enfants-preparer-la-journee-en-2026/ | Visiter Guédelon avec des enfants: préparer la journée en 2026 | voyages | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/bons-plans/guedelon-en-famille-a-petit-budget-les-bons-plans-pour-la-visite/ | Guédelon en famille à petit budget: les bons plans pour la visite | bons-plans | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/rues-barrees-auxerre-2026-famille/ | Rues Barrées 2026 à Auxerre: 53 spectacles gratuits en famille | evenements | Auxerre, Yonne, Bourgogne-Franche-Comté
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-eure-et-loir-ou-aller-avec-son-tout-petit/ | Lieux d'accueil enfants-parents en Eure-et-Loir: où aller avec son tout-petit? | parentalite | Eure-et-Loir, Centre-Val de Loire
- /articles/parentalite/mode-de-garde-en-guadeloupe-comment-les-relais-petite-enfance-aident-les-parents/ | Mode de garde en Guadeloupe: comment les relais petite enfance aident les parents | parentalite | Guadeloupe, Guadeloupe
- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-vaucluse-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Vaucluse: où aller avec un tout-petit ? | parentalite | Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/parentalite/accompagnement-a-la-scolarite-dans-l-herault-comment-le-clas-aide-les-familles/ | Accompagnement à la scolarité dans l'Hérault: comment le CLAS aide les familles | parentalite | Hérault, Occitanie
- /articles/parentalite/parents-et-jeunes-enfants-a-bergerac-trois-lieux-pour-jouer-et-echanger/ | Parents et jeunes enfants à Bergerac: trois lieux pour jouer et échanger | parentalite | Bergerac, Dordogne, Nouvelle-Aquitaine
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/parentalite/laep-dans-l-orne-ou-jouer-gratuitement-avec-son-tout-petit/ | LAEP dans l'Orne: où jouer gratuitement avec son tout-petit ? | parentalite | Orne, Normandie
- /articles/parentalite/laep-dans-la-manche-ou-aller-avec-son-enfant-de-moins-de-6-ans/ | LAEP dans la Manche: où aller avec son enfant de moins de 6 ans ? | parentalite | Manche, Normandie

### Historique Radar lié

- refresh | /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | 2026-11-09T20:29:50.656Z
- refresh | /articles/parentalite/maison-des-parents-aux-pennes-mirabeau-ateliers-gratuits-et-accueil-des-familles/ | 2026-12-02T16:30:08.622Z
- opportunity | /articles/evenements/nuit-des-chateaux-2026-a-tanlay-visite-aux-bougies-avec-des-enfants-les-16-et-17-octobre/ | 2026-10-11T09:17:01.561Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
