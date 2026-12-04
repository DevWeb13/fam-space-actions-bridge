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
title: "Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations"
subtitle: Du 26 novembre au 3 janvier, les lieux à connaître et les informations pratiques à vérifier
summary: "Marché de Noël gratuit au bord du lac, patinoire aux Jardins de l'Europe, Père Noël et illuminations: préparer Noël des Alpes 2026-2027 à Annecy avec des enfants."
category: evenements
location:
  city: Annecy
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
image:
  src: /images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations.webp
  alt: Palais de l'Isle et canal du Thiou dans la vieille ville d'Annecy
sources:
  - title: Office de tourisme du lac d’Annecy - Noël des Alpes, informations mises à jour par la Ville
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/
  - title: Office de tourisme du lac d’Annecy - Illuminations des bâtiments historiques
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/
  - title: Sibra - Espace d'information voyageurs près de la gare
    url: https://www.sibra.fr/espace-sibra/
eventEndsAt: 2027-01-03
reviewAt: 2026-11-19
topic:
  key: evenements|annecy|noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations|2026
  keywords:
    - Noël des Alpes Annecy 2026
    - marché de Noël Annecy 2026
    - patinoire jardins de l'Europe Annecy
    - Père Noël Annecy ancienne Grenette
slug: noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations
status: published
publishedAt: 2026-10-29T05:28:53.367Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Annecy
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/index.md
  targetSha: 6cb02e88b45c492baf6594db45a83404a2fa3580
  targetUrl: /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/
  decision: Choisir à Annecy le jour et les horaires adaptés pour le marché, la patinoire et la rencontre avec le Père Noël, notamment les jours fériés, sans confondre les animations gratuites avec les activités payantes.
  affiliationPotential: Conserver l'appartement familial Le Pâquier - MyCosyApart sur Booking.com déjà présent; vérifier les conditions, capacité et disponibilité pour les dates du séjour. Aucune billetterie partenaire précise de la patinoire ou du marché confirmée; ne pas en inventer.
  gsc:
    retrievedAt: 2026-12-04T07:47:24.250Z
    dataThrough: 2026-12-01
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-18
    peakEnd: 2026-11-24
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 27
    recentImpressions: 23
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël des Alpes Annecy 2026
      - marché de Noël Annecy 2026
      - patinoire jardins de l'Europe Annecy
      - Père Noël Annecy ancienne Grenette
---

## Mission retenue
Actualiser « Noël des Alpes 2026 à Annecy en famille », marché de Noël, patinoire et illuminations du 26 novembre 2026 au 3 janvier 2027, avec les horaires officiels publiés depuis sa rédaction.

## Pourquoi cette mission
Les deux articles à chute rapide (ULM Saint-Florent et ateliers parfum Grasse) ont été actualisés le 3 décembre, Mini World Lyon a déjà reçu deux refreshs et plusieurs autres candidats de la shortlist ont été actualisés récemment. Pour Annecy, la baisse GSC reste un signal « needs_query_check », sans preuve d'un recul de classement. En revanche, la lacune éditoriale est réelle et vérifiée : l'article dit encore que les horaires de la patinoire et du Père Noël ne sont pas connus, alors que l'office de tourisme les a publiés pour 2026-2027. La sortie est en cours, et une erreur d'horaire peut provoquer un déplacement inutile avec les enfants.

## Décision du lecteur
Identifier ce qui se visite gratuitement, décider s'il vaut mieux venir pour rencontrer le Père Noël, patiner ou voir les lumières, et organiser la visite selon les jours et horaires spécifiques, notamment à Noël et au Nouvel An.

## Faits à traiter
- Préserver les dates générales **26 novembre 2026–3 janvier 2027**, l'implantation des chalets entre les quais de Vicenza, Bayreuth, Napoléon III et les Jardins de l'Europe, et la gratuité d'accès au marché.
- **Patinoire et manège sapin** selon l'office de tourisme, informations mises à jour par la Ville : **du dimanche au mercredi 11 h–21 h**, **du jeudi au samedi 11 h–22 h** ; exceptions **24 décembre 11 h–20 h**, **25 décembre 15 h–22 h**, **31 décembre 11 h–20 h**, **1er janvier 15 h–22 h**. Ne pas traiter l'accès libre à la zone festive comme une gratuité du patinage : **prix 2026, location des patins, aides et conditions d'âge non confirmés sur la source officielle consultée** ; inviter à les vérifier auprès de l'exploitant.
- **Père Noël place de l'Ancienne Grenette** : **mercredi 14 h–19 h**, **samedi 14 h–19 h 30**, **dimanche 14 h–19 h**, selon la fiche officielle. Vérifier les dates de fin et éventuelles séances spéciales avant de promettre une rencontre le 24 ou le 25 décembre.
- **Zone festive des Jardins de l'Europe** : programme quotidien gratuit publié par la Ville (DJ, soirée givrée lundi 18 h–21 h, après-ski mercredi 18 h–21 h, Christmas Party jeudi 18 h–22 h, etc.), avec horaires spécifiques annoncés pour certains jours. Ne pas confondre animations de soirée et plage d'ouverture de la patinoire. Indiquer aux familles de jeunes enfants que les animations sonores et tardives ne remplacent pas une promenade plus calme.
- **Illuminations du Conservatoire, de la porte Sainte-Claire et de Notre-Dame-de-Liesse** : fiche récente de l'office de tourisme **27 novembre–3 janvier, 17 h–minuit, dates à confirmer**, coupure du son à **21 h 30**. Distinguer dates à confirmer de plages validées, sans inventer de garanties.
- Conserver les conseils existants pour le trajet depuis la gare, les pavés/poussette, les besoins bébé, l'hébergement Booking.com et les images avec leurs crédits.

## Sources de départ
- Office de tourisme du lac d'Annecy, fiche 2026 mise à jour par la Ville, horaires patinoire/Père Noël : https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/
- Ville d'Annecy, programme et horaires de la zone festive : https://www.annecy.fr/annuaires/agendas/detail/noel-des-alpes-zone-festive
- Office de tourisme, illuminations des bâtiments historiques 2026-2027 : https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/
- Hébergement familial conservé, Booking.com : https://www.booking.com/hotel/fr/apartment-6-people-in-the-heart-of-annecy.fr.html

## Affiliation
Conserver le conseil d'hébergement familial déjà présent pour les familles qui prolongent le séjour, en rappelant le deuxième étage sans ascenseur et la nécessité de vérifier les disponibilités. Le marché et les animations libres ne justifient pas de lien d'achat ; aucune offre vérifiée de patinoire sur les partenaires billets disponibles.

## Continuations internes
- Préserver le lien vers le guide Fam Space des bus d'Annecy pour les titres et les P+R, sans recopier ses tarifs.
- Ne pas créer de nouvel article concurrent sur Noël des Alpes ou sur la même patinoire : enrichir le guide existant.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/index.md

---
title: "Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations"
subtitle: Du 26 novembre au 3 janvier, les lieux à connaître et les informations pratiques à vérifier
summary: "Marché de Noël gratuit au bord du lac, patinoire aux Jardins de l'Europe, Père Noël et illuminations: préparer Noël des Alpes 2026-2027 à Annecy avec des enfants."
category: evenements
location:
  city: Annecy
  department: Haute-Savoie
  region: Auvergne-Rhône-Alpes
image:
  src: "/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations.webp"
  alt: "Palais de l'Isle et canal du Thiou dans la vieille ville d'Annecy"
sources:
  - title: Office de tourisme du lac d’Annecy - Noël des Alpes, informations mises à jour par la Ville
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-annecy/
  - title: Office de tourisme du lac d’Annecy - Illuminations des bâtiments historiques
    url: https://www.lac-annecy.com/fete-et-manifestation/noel-des-alpes-illuminations-des-batiments-historiques-annecy/
  - title: Sibra - Espace d'information voyageurs près de la gare
    url: https://www.sibra.fr/espace-sibra/
eventEndsAt: 2027-01-03
reviewAt: 2026-11-19
topic:
  key: evenements|annecy|noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations|2026
  keywords:
    - Noël des Alpes Annecy 2026
    - marché de Noël Annecy 2026
    - patinoire jardins de l'Europe Annecy
    - Père Noël Annecy ancienne Grenette
slug: noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations
status: published
publishedAt: 2026-10-29T05:28:53.367Z
updatedAt: null
readingTime: 3
affiliate:
  enabled: true
  type: travel
  destination: Annecy
---

À Annecy, **Noël des Alpes se déroule du 26 novembre 2026 au 3 janvier 2027 inclus**. Le marché de Noël s'installe près du lac, la patinoire aux Jardins de l'Europe et le Père Noël place de l'Ancienne Grenette. Trois bâtiments du centre historique doivent également s'illuminer. Voici où aller avec les enfants, et ce qui reste à confirmer avant l'ouverture.

## Le marché de Noël: une balade gratuite au bord du lac

Les chalets sont annoncés sur les **quais de Vicenza, de Bayreuth et Napoléon III, jusqu'aux Jardins de l'Europe**. L'accès au marché est gratuit; seuls les achats et la restauration sont à prévoir dans le budget.

C'est une sortie facile à adapter à la fatigue des plus petits: la promenade peut être écourtée sans avoir réservé une activité. En revanche, les horaires précis des différents secteurs, notamment les **24, 25 et 31 décembre ainsi que le 1er janvier**, ne sont pas encore détaillés sur la fiche 2026 de l'office de tourisme. Ils devront être vérifiés avant une visite un jour férié ou en soirée.

## La patinoire: aux Jardins de l'Europe

<!-- article-image-body:01 -->

![Panorama des Jardins de l'Europe à Annecy en été, hors installation de patinoire](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-01.webp)

*Photo: [Tiia Monto](https://commons.wikimedia.org/wiki/File:Annecy_-_Jardins_de_l%27Europe.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La **patinoire et la zone festive** sont annoncées aux Jardins de l'Europe. La Ville évoque aussi des soirées quotidiennes pour la partie festive, sans publier pour l'instant les horaires des séances de patinage.

**Tarif d'entrée, location des patins, âge minimal et aides aux débutants** ne sont pas encore précisés pour cette édition. L'accès libre au marché ne garantit pas la gratuité de la patinoire: ne reprenez pas les tarifs d'une autre année pour calculer votre budget.

## Le Père Noël: place de l'Ancienne Grenette

Le **Père Noël** est annoncé place de l'Ancienne Grenette, dans la vieille ville. Ses jours et heures de présence ne sont pas encore indiqués. Si la rencontre est la raison principale de votre déplacement, attendez le calendrier détaillé avant de choisir votre date.

Des spectacles, concerts et déambulations sont aussi prévus à l'approche du 25 décembre, mais leur programmation précise reste à publier.

## Les illuminations: trois lieux du centre historique

<!-- article-image-body:03 -->

![Façade de l'église Notre-Dame-de-Liesse à Annecy, hors illuminations de Noël](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-03.webp)

*Photo: [Nukri Komin](https://commons.wikimedia.org/wiki/File:%C3%89glise_Notre-Dame-de-Liesse_d%27Annecy.jpg) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:03 -->

<!-- article-image-body:02 -->

![Porte Sainte-Claire et son horloge dans la vieille ville d'Annecy, hors illuminations](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-02.webp)

*Photo: [Chabe01](https://commons.wikimedia.org/wiki/File:Porte_Ste_Claire_Annecy_1.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

Trois installations sont annoncées au **Conservatoire**, à la **tour de l'horloge de la porte Sainte-Claire** et à l'**église Notre-Dame-de-Liesse**. Leur accès est libre.

La fiche 2026 affiche une période du **26 novembre au 3 janvier, de 17 h à 23 h 45**, mais précise **« dates à confirmer »**. Ces créneaux restent donc provisoires: ils ne garantissent pas que les trois sites fonctionneront chaque soir. Avec de jeunes enfants, vous pouvez limiter la promenade à un ou deux bâtiments plutôt que de prévoir toute la boucle.

## Accès, poussette et besoins des bébés

<!-- article-image-body:04 -->

![Bâtiment voyageurs de la gare ferroviaire d'Annecy photographié en 2020](/images/articles/2026/10/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations-body-04.webp)

*Photo: [Remontees](https://commons.wikimedia.org/wiki/File:Bv-gare-annecy.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:04 -->

Depuis la **gare d'Annecy**, le centre-ville se rejoint à pied avant de poursuivre vers les quais et les Jardins de l'Europe. Certaines rues de la vieille ville sont pavées: une poussette maniable ou un porte-bébé peut faciliter le trajet. Prévoyez des vêtements chauds pour une visite au bord du lac.

Pour choisir les titres de transport et les parkings relais, consultez notre guide [Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères](/articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/). L'Espace Sibra, au **21 rue de la Gare**, se situe près des gares routière et SNCF.

Les informations disponibles pour 2026 ne précisent pas les **tables à langer, toilettes adaptées, espaces pour nourrir un bébé ni les possibilités de réchauffer un repas** sur le marché. Ne comptez pas sur ces équipements sans confirmation; pour une pause au chaud, vérifiez les services du café ou restaurant choisi.

## Dormir à Annecy pour prolonger la sortie

Pour un week-end en famille, [Le Pâquier - MyCosyApart sur Booking.com](https://www.booking.com/hotel/fr/apartment-6-people-in-the-heart-of-annecy.fr.html) est un appartement de **trois chambres avec cuisine équipée**, dans la vieille ville, près du lac. Un **lit bébé gratuit peut être demandé**, sous réserve de disponibilité. Point important avec une poussette et des bagages: le logement se trouve au **deuxième étage sans ascenseur**. Vérifiez la capacité adaptée à votre famille, les tarifs et les conditions de réservation pour vos dates.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/fete-du-lac-annecy-2026-en-famille/ | Fête du lac d’Annecy 2026: préparer la soirée avec des enfants | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/bus-a-annecy-avec-des-enfants-quel-ticket-choisir-et-comment-eviter-les-galeres/ | Bus à Annecy avec des enfants: quel ticket choisir et comment éviter les galères | vie-pratique | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | Marché de Noël d'Amiens 2026 en famille: horaires, Père Noël et patinoire | evenements | Amiens, Somme, Hauts-de-France
- /articles/evenements/court-circuit-2026-a-annecy-en-famille-spectacles-tarifs-et-conseils/ | Court Circuit 2026 à Annecy en famille: spectacles, tarifs et conseils | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | ALFest 2026 à Annecy en famille: horaires, jeux et braderie | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | Noël à Toulouse 2026 en famille: marchés, Père Noël et patinoire | evenements | Toulouse, Haute-Garonne, Occitanie
- /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | LAEP autour d'Annecy: trois lieux pour jouer avec son tout-petit | parentalite | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | Marché de Noël d'Avignon 2026 en famille: horaires, Père Noël et animations | evenements | Avignon, Vaucluse, Provence-Alpes-Côte d’Azur
- /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | Noël des Alpes 2026 à Annecy en famille: marché, patinoire et illuminations | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/maison/renovation-energetique-en-haute-savoie-jusqu-a-3-000-d-aide-departementale/ | Rénovation énergétique en Haute-Savoie: jusqu'à 3 000 € d'aide départementale | maison | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/musee-de-la-musique-mecanique-aux-gets-une-sortie-en-famille-qui-s-ecoute/ | Musée de la Musique Mécanique aux Gets: une sortie en famille qui s'écoute | sorties | Les Gets, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/chamonix-en-famille-sans-voiture-train-gratuit-et-bus-a-prix-reduit-avec-la-carte-d-hote/ | Chamonix en famille sans voiture: train gratuit et bus à prix réduit avec la carte d’hôte | bons-plans | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | Flottins d’Évian 2026: un village de Noël en bois flotté à découvrir en famille | evenements | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | Les Petits Asticots 2026: spectacles, âges et réservations en famille | evenements | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/ferme-du-petit-mont-a-bellevaux-en-famille-quelle-formule-choisir/ | Ferme du Petit Mont à Bellevaux en famille: quelle formule choisir ? | cuisine | Bellevaux, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/activites/mer-de-glace-avec-des-enfants-faut-il-descendre-jusqu-a-la-grotte/ | Mer de Glace avec des enfants: faut-il descendre jusqu'à la grotte? | activites | Chamonix-Mont-Blanc, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/evian-les-bains-en-famille-pendant-3-jours-lac-balades-et-activites-faciles/ | Évian-les-Bains en famille pendant 3 jours: lac, balades et activités faciles | voyages | Évian-les-Bains, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté

### Historique Radar lié

- opportunity | /articles/evenements/alfest-2026-a-annecy-en-famille-horaires-jeux-et-braderie/ | 2026-10-20T15:29:27.541Z
- opportunity | /articles/evenements/festival-les-petits-asticots-2026-quel-spectacle-choisir-avec-les-enfants/ | 2026-10-13T18:36:59.570Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-12T09:30:09.378Z
- refresh | /articles/evenements/flottins-d-evian-2026-un-village-de-noel-en-bois-flotte-a-decouvrir-en-famille/ | 2026-11-27T15:29:43.804Z
- refresh | /articles/parentalite/laep-autour-d-annecy-trois-lieux-pour-jouer-avec-son-tout-petit/ | 2026-11-08T16:33:51.043Z
- opportunity | /articles/evenements/marche-de-noel-d-amiens-2026-en-famille-village-du-pere-noel-patinoire-et-parades/ | 2026-10-19T13:54:07.745Z
- opportunity | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-10-28T15:29:23.387Z
- refresh | /articles/evenements/marche-de-noel-d-avignon-2026-en-famille-dates-horaires-et-acces/ | 2026-11-17T22:37:09.520Z
- opportunity | /articles/evenements/noel-a-toulouse-2026-quel-marche-choisir-avec-les-enfants-et-combien-coute-la-patinoire/ | 2026-10-24T23:34:36.270Z
- opportunity | /articles/evenements/noel-des-alpes-2026-a-annecy-en-famille-marche-patinoire-ou-illuminations/ | 2026-10-29T05:28:53.475Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
