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
title: "Noël à Chartres 2026 en famille: marché et illuminations"
subtitle: Dates, horaires et promenade courte autour de la cathédrale
summary: "Marché du 4 au 24 décembre, illuminations de Noël dès fin novembre: horaires, dates à privilégier et conseils pratiques pour une sortie avec les enfants."
category: evenements
location:
  city: Chartres
  department: Eure-et-Loir
  region: Centre-Val de Loire
image:
  src: /images/articles/2026/10/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir.webp
  alt: Cathédrale de Chartres éclairée la nuit lors de Chartres en lumières en septembre 2015
sources:
  - title: Les Vitrines de Chartres - Illuminations de Noël 2026
    url: https://www.vitrines-chartres.com/agenda/illuminations-de-noel-2026-371.html
  - title: Les Vitrines de Chartres - Marché de Noël 2026
    url: https://www.vitrines-chartres.com/agenda/marche-de-noel-de-chartres-2025-148.html
  - title: Ville de Chartres - Marché de Noël 2026
    url: https://www.chartres.fr/agenda/detail/marche-de-noel-de-chartres-noel-a-chartres
  - title: Ville de Chartres - Lancement des festivités du 27 novembre
    url: https://www.chartres.fr/agenda/detail/noel-a-chartres-2026-lancement-des-festivites
  - title: Ville de Chartres - Noël à Chartres et offre Filibus
    url: https://www.chartres.fr/noel-a-chartres/
  - title: Ville de Chartres - Chartres en lumières fête Noël
    url: https://www.chartres.fr/agenda/detail/chartres-en-lumieres-fete-noel-2
  - title: Ville de Chartres - Agenda des animations pour les enfants
    url: https://www.chartres.fr/vacances-a-chartres/enfants
  - title: Chartres en lumières - Présentation et horaires 2026
    url: https://www.chartresenlumieres.com/fr/a-propos/quest-ce-que-chartres-en-lumieres
  - title: Chartres en lumières - Durée du parcours
    url: https://www.chartresenlumieres.com/fr/informations-pratiques/faq/detail/combien-de-temps-faut-il-pour-voir-chartres-en-lumieres
  - title: Chartres en lumières - Venir à Chartres
    url: https://www.chartresenlumieres.com/fr/informations-pratiques/faq/detail/comment-venir-a-chartres
eventEndsAt: 2027-01-03
reviewAt: 2026-11-20
topic:
  key: evenements|chartres|noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir|2026
  keywords:
    - Noël Chartres 2026
    - marché de Noël Chartres 2026
    - illuminations Chartres avec enfants
    - Chartres en lumières fête Noël 2026
slug: noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir
status: published
publishedAt: 2026-10-30T18:26:55.934Z
updatedAt: 2026-11-17T09:28:43.000Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Chartres
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(10)/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/index.md
  targetSha: b660bf573b111bfcf8fb6789798ab908ef900c47
  targetUrl: /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/
  decision: Choisir un jour et un horaire fiables pour combiner marché, rencontre avec le Père Noël, animation adaptée à l'âge des enfants et projections, sans se déplacer pour une activité absente ou terminée.
  affiliationPotential: Conserver l'option d'hébergement existante sur Booking.com pour les familles qui prolongent leur visite à Chartres ; ne pas ajouter de billet payant fictif aux animations gratuites.
  gsc:
    retrievedAt: 2026-12-02T06:34:21.007Z
    dataThrough: 2026-11-29
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-02
    peakEnd: 2026-11-08
    recentStart: 2026-11-23
    recentEnd: 2026-11-29
    peakImpressions: 32
    recentImpressions: 14
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - chartres noel 2026
      - marché de noel chartres 2026
---

## Mission retenue
Actualiser le guide Noël 2026 à Chartres, consacré au marché de Noël du 4 au 24 décembre, aux illuminations et aux sorties familiales gratuites autour du centre-ville.

## Pourquoi cette mission
Le diagnostic GSC reste incertain : la baisse d'impressions ne prouve aucune perte de classement. L'article présente cependant une lacune utile et indépendante : il n'indique ni les rencontres avec le Père Noël ni les contes par âge, et les deux organisateurs publient des horaires contradictoires pour le 24 décembre. Le guide peut réellement mieux aider à choisir sa soirée. Les articles de Metz et Chambéry ont déjà été actualisés les 2 et 1er décembre ; ne pas les retoucher simplement pour leur score GSC.

## Décision du lecteur
Savoir quelle date permet de rencontrer le Père Noël ou d'assister à une animation adaptée aux enfants, puis choisir un circuit court entre marché et illuminations tout en évitant les horaires incertains.

## Faits à traiter
- **Père Noël, place des Épars :** 5 décembre 14 h-20 h ; 9, 13, 16, 20 et 23 décembre 14 h-18 h ; 12 et 19 décembre 14 h-19 h. Rencontre gratuite, boîte aux lettres à proximité. Les horaires sont ceux de la fiche 2026 de la Ville, pas ceux de toute la période d'ouverture des chalets.
- **Contes « Les secrets de Noël », dès 5 ans :** 9 décembre à 15 h 30 à l'Hôtel de Ville ; 12 décembre à 10 h 30 au Musée des Beaux-Arts ; 16 décembre à 15 h 30 à la bibliothèque Louis-Aragon. Gratuit, sans réservation dans la limite des places disponibles. La représentation du 2 décembre est passée ou imminente : éviter une promesse de disponibilité tardive.
- **Animations gratuites utiles pour choisir le jour :** Mékanibulle le 12 décembre de 17 h à 18 h 30, départ place des Halles ; lutins musiciens le dimanche 13 décembre, quatre passages entre 14 h 30 et 18 h ; ne retenir que quelques exemples concrets, sans recopier l'agenda entier.
- **Divergence à signaler explicitement :** l'article indique une fin de marché le 24 décembre à **16 h**, conforme aux Vitrines de Chartres ; la fiche actuelle de la **Ville de Chartres annonce 17 h**. Ne pas remplacer un horaire par l'autre comme s'il était certain : conseiller de vérifier auprès des organisateurs avant de prévoir cette journée. Vérifier également l'annonce de nocturne du 12 décembre à 22 h, absente de la fiche municipale actuellement consultée (la Ville précise le 19 décembre).
- **Préserver** dates générales, emplacements, horaires ordinaires, gratuité du marché et des projections, itinéraire court cathédrale/musée, précautions poussette et bébé, Filibus, gare, logement Booking.com, photos, crédits et liens internes existants. Alléger les informations d'inauguration du 27 novembre devenues inutiles sans perdre le contexte.

## Sources de départ
- Ville de Chartres, programme complet : https://www.chartres.fr/noel-a-chartres/
- Ville de Chartres, marché (horaires dont le 24 décembre) : https://www.chartres.fr/agenda/detail/marche-de-noel-de-chartres-noel-a-chartres
- Vitrines de Chartres, marché (horaire divergent) : https://www.vitrines-chartres.com/agenda/marche-de-noel-de-chartres-2025-148.html
- Ville de Chartres, rencontre Père Noël : https://www.chartres.fr/agenda/detail/rencontre-avec-le-pere-noel-noel-a-chartres-2026
- Ville de Chartres, contes enfants : https://www.chartres.fr/agenda/detail/contes-pour-enfants-les-secrets-de-noel-noel-a-chartres-2026
- Ville de Chartres, Mékanibulle : https://www.chartres.fr/agenda/detail/spectacle-deambulatoire-la-mekanibulle-noel-a-chartres
- Ville de Chartres, lutins musiciens : https://www.chartres.fr/agenda/detail/spectacle-deambulatoire-lutins-musiciens-de-noel-noel-a-chartres

## Affiliation
Conserver le lien Booking.com existant pour un éventuel week-end à Chartres, sans lui attribuer une offre non vérifiée. Le marché, les contes et les spectacles cités sont annoncés gratuits.

## Continuations internes
- Donner un petit choix de dates selon l'âge et les envies, sans transformer l'article en calendrier exhaustif.
- Faire vérifier les horaires contradictoires du 24 décembre et l'éventuelle nocturne du 12 décembre avant toute formulation définitive.
- Préserver l'orientation vers les illuminations et le lien d'hébergement existant ; ne pas créer un second article pour ces animations du même Noël.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(10)/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/index.md

---
title: "Noël à Chartres 2026 en famille: marché et illuminations"
subtitle: Dates, horaires et promenade courte autour de la cathédrale
summary: "Marché du 4 au 24 décembre, illuminations de Noël dès fin novembre: horaires, dates à privilégier et conseils pratiques pour une sortie avec les enfants."
category: evenements
location:
  city: Chartres
  department: Eure-et-Loir
  region: Centre-Val de Loire
image:
  src: /images/articles/2026/10/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir.webp
  alt: Cathédrale de Chartres éclairée la nuit lors de Chartres en lumières en septembre 2015
sources:
  - title: Les Vitrines de Chartres - Illuminations de Noël 2026
    url: https://www.vitrines-chartres.com/agenda/illuminations-de-noel-2026-371.html
  - title: Les Vitrines de Chartres - Marché de Noël 2026
    url: https://www.vitrines-chartres.com/agenda/marche-de-noel-de-chartres-2025-148.html
  - title: Ville de Chartres - Marché de Noël 2026
    url: https://www.chartres.fr/agenda/detail/marche-de-noel-de-chartres-noel-a-chartres
  - title: Ville de Chartres - Lancement des festivités du 27 novembre
    url: https://www.chartres.fr/agenda/detail/noel-a-chartres-2026-lancement-des-festivites
  - title: Ville de Chartres - Noël à Chartres et offre Filibus
    url: https://www.chartres.fr/noel-a-chartres/
  - title: Ville de Chartres - Chartres en lumières fête Noël
    url: https://www.chartres.fr/agenda/detail/chartres-en-lumieres-fete-noel-2
  - title: Ville de Chartres - Agenda des animations pour les enfants
    url: https://www.chartres.fr/vacances-a-chartres/enfants
  - title: Chartres en lumières - Présentation et horaires 2026
    url: https://www.chartresenlumieres.com/fr/a-propos/quest-ce-que-chartres-en-lumieres
  - title: Chartres en lumières - Durée du parcours
    url: https://www.chartresenlumieres.com/fr/informations-pratiques/faq/detail/combien-de-temps-faut-il-pour-voir-chartres-en-lumieres
  - title: Chartres en lumières - Venir à Chartres
    url: https://www.chartresenlumieres.com/fr/informations-pratiques/faq/detail/comment-venir-a-chartres
eventEndsAt: 2027-01-03
reviewAt: 2026-11-20
topic:
  key: evenements|chartres|noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir|2026
  keywords:
    - Noël Chartres 2026
    - marché de Noël Chartres 2026
    - illuminations Chartres avec enfants
    - Chartres en lumières fête Noël 2026
slug: noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir
status: published
publishedAt: 2026-10-30T18:26:55.934Z
updatedAt: 2026-11-17T09:28:43.000Z
readingTime: 4
affiliate:
  enabled: true
  type: travel
  destination: Chartres
---

<!-- article-image-credit -->
*Photo: [PtrQs](https://commons.wikimedia.org/wiki/File:LaLumiere_CathedraleDeChartres_DSC08351.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

À Chartres, Noël commence **vendredi 27 novembre 2026** avec une parade gratuite et les premières projections festives. Le **marché de Noël se tient du 4 au 24 décembre**, principalement places du Cygne et Marceau. Pour associer chalets et illuminations avec les enfants, privilégiez une sortie entre le 4 et le 23 décembre.

## Les dates à retenir en famille

- **Vendredi 27 novembre:** fanfare et parade gratuites dès **17 h 30 place des Épars**, jusqu'à 19 h. Les scénographies de Noël commencent à **18 h** et sont annoncées jusqu'à 23 h. Le marché n'est pas encore ouvert.
- **4 et 5 décembre:** ouverture du marché le 4, avec une fanfare déambulatoire gratuite; le 5, spectacle gratuit d'anges sur échasses dans le centre-ville. Les horaires précis de ces déambulations sont à consulter dans le programme.
- **Samedis 12 et 19 décembre:** nocturnes du marché **jusqu'à 22 h**, selon Les Vitrines de Chartres.
- **Dimanche 20 décembre:** le **Petit Chartr'Train** circule gratuitement, sans réservation, de **10 h 30 à 13 h** puis de **14 h à 18 h 30**, avec des arrêts places Marceau, Billard et des Épars.
- **Jeudi 24 décembre:** marché ouvert seulement de **10 h à 16 h**.
- **Du 25 décembre au 3 janvier 2027:** les projections de Noël continuent, mais le marché est terminé.

La saison générale de **Chartres en lumières** a commencé le 11 avril 2026. Les scénographies propres à Noël débutent, elles, le **27 novembre**, comme le confirme [la Ville de Chartres](https://www.chartres.fr/agenda/detail/chartres-en-lumieres-fete-noel-2).

## Où se trouve le marché et quels sont ses horaires ?

La Ville annonce le marché **places du Cygne et Marceau**. [Les Vitrines de Chartres](https://www.vitrines-chartres.com/agenda/marche-de-noel-de-chartres-2025-148.html) mentionnent aussi la **place des Épars** dans le périmètre de l'événement, sans détailler la répartition des stands. Pour rejoindre les chalets, commencez par les deux premières places.

L'entrée est **gratuite**. Horaires annoncés, sous réserve d'évolution:

- **Dimanche à jeudi:** 12 h à 19 h.
- **Vendredi:** 12 h à 20 h.
- **Samedi:** 10 h à 20 h, sauf les **12 et 19 décembre jusqu'à 22 h**.
- **24 décembre:** 10 h à 16 h.

Gourmandises et cadeaux sont proposés à l'achat. Le [programme municipal de Noël](https://www.chartres.fr/noel-a-chartres/) détaille les animations qui accompagnent le marché.

## Voir les illuminations sans parcourir toute la ville

<!-- article-image-body:01 -->

![Halle du marché aux légumes de Chartres éclairée de couleurs pendant Chartres en lumières en 2015](/images/articles/2026/10/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir-body-01.webp)

*Photo: [PtrQs](https://commons.wikimedia.org/wiki/File:20150927_ChartresFrance_MarcheAuxLegumes_Illuminated_DSC08420_PtrQs.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les projections sont **gratuites**, diffusées en boucle dès la tombée de la nuit et jusqu'à **23 h à partir du 25 octobre 2026**: aucune séance à réserver.

Avec de jeunes enfants, regardez les **portails de la cathédrale**, puis éventuellement la **façade du musée des Beaux-Arts**, à proximité. Les deux sites accueillent des scénographies de Noël. Cette promenade suggérée évite la descente vers les ponts et lavoirs de la basse-ville.

Le circuit complet représente **5 à 7 km**. Au portail royal, les deux scénographies durent environ **30 minutes** au total; les autres projections animées durent généralement **3 à 5 minutes**. Une visite courte reste donc possible.

## Avec une poussette ou un bébé

Le centre ancien comporte des pavés et des dénivelés, surtout en direction de la basse-ville. Rester près de la cathédrale limite les montées et descentes avec une poussette.

Les informations publiées ne confirment **ni table à langer, ni micro-ondes, ni espace de repas bébé au marché**. Si vous en avez besoin, identifiez un lieu adapté avant la visite.

## Venir, prévoir son budget ou rester dormir

<!-- article-image-body:02 -->

![Façade de la gare ferroviaire de Chartres photographiée en juin 2020](/images/articles/2026/10/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir-body-02.webp)

*Photo: [Benjamin Smith](https://commons.wikimedia.org/wiki/File:Gare_de_Chartres_-_01.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:02 -->

La **gare de Chartres se trouve à environ cinq minutes à pied du centre-ville**, selon Chartres en lumières. Des trains relient notamment Paris-Montparnasse à Chartres: vérifiez le dernier départ pour le retour. En voiture, tenez compte des animations et restrictions de circulation avant de choisir un parking.

Les dimanches **29 novembre, 13 et 20 décembre**, la Ville annonce une **offre Filibus spécifique l'après-midi** pour rejoindre le centre. Consultez [les circuits et horaires](https://www.chartres.fr/noel-a-chartres/): cette annonce ne garantit pas la gratuité des bus.

L'entrée au marché et les projections coûtent **0 € de billets**; transports, achats et repas restent à votre charge.

Pour un week-end sur place, le [Campanile PRIME - Chartres Centre Gare Cathédrale sur Booking.com](https://www.booking.com/hotel/fr/inter-chatelet.fr.html) offre une option près de la gare et du centre. Plusieurs configurations existent, notamment pour trois personnes: vérifiez couchages, accueil d'un bébé, prix et disponibilités selon votre famille.

Les horaires pouvant évoluer, consultez le programme des organisateurs avant votre départ.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/nevers-en-fete-2026-quand-voir-les-illuminations-et-le-marche-de-noel-en-famille/ | Nevers en fête 2026: quand voir les illuminations et le marché de Noël en famille | evenements | Nevers, Nièvre, Bourgogne-Franche-Comté
- /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | Noël à Caen 2026 en famille: marché de Noël et visite illuminée | evenements | Caen, Calvados, Normandie
- /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | Noël à Pau 2026 en famille: marchés, village et illuminations | evenements | Pau, Pyrénées-Atlantiques, Nouvelle-Aquitaine
- /articles/evenements/lumieres-de-noel-a-montbeliard-2026-quel-jour-venir-avec-des-enfants/ | Lumières de Noël à Montbéliard 2026: quel jour venir avec des enfants? | evenements | Montbéliard, Doubs, Bourgogne-Franche-Comté
- /articles/cuisine/chartres-en-famille-quelles-specialites-gourmandes-gouter-et-ou-les-trouver/ | Chartres en famille: quelles spécialités gourmandes goûter et où les trouver ? | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/vie-pratique/accueil-periscolaire-a-chartres-forfait-ou-carte-occasionnelle-en-2026-2027/ | Accueil périscolaire à Chartres: forfait ou carte occasionnelle en 2026-2027 ? | vie-pratique | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/cuisine/apres-une-cueillette-en-eure-et-loir-5-recettes-faciles-a-faire-avec-les-enfants/ | Après une cueillette en Eure-et-Loir: 5 recettes faciles à faire avec les enfants | cuisine | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/maison/recycleries-autour-de-chartres-ou-donner-et-acheter-d-occasion/ | Recycleries autour de Chartres: où donner et acheter d'occasion ? | maison | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | Noël à Chartres 2026 en famille: marché et illuminations | evenements | Chartres, Eure-et-Loir, Centre-Val de Loire
- /articles/activites/chateau-de-maintenon-avec-de-jeunes-enfants-ce-qu-il-faut-prevoir/ | Château de Maintenon avec de jeunes enfants: ce qu'il faut prévoir | activites | Maintenon, Eure-et-Loir, Centre-Val de Loire
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/seraphine-louis-a-metz-decouvrir-l-exposition-avec-les-enfants/ | Séraphine Louis à Metz: découvrir l’exposition avec les enfants | evenements | Metz, Moselle, Grand Est
- /articles/evenements/festival-contes-et-rencontres-2027-en-lozere-quels-spectacles-voir-en-famille/ | Festival Contes et Rencontres 2027 en Lozère: quels spectacles voir en famille ? | evenements | Lozère, Occitanie
- /articles/evenements/lumieres-d-afrique-2026-2027-a-sigean-les-lanternes-en-famille/ | Lumières d’Afrique 2026-2027 à Sigean: les lanternes en famille | evenements | Sigean, Aude, Occitanie
- /articles/evenements/natur-armor-2027-a-paimpol-preparer-sa-visite-en-famille/ | Natur’Armor 2027 à Paimpol: préparer sa visite en famille | evenements | Paimpol, Côtes-d'Armor, Bretagne
- /articles/evenements/noel-a-brive-2026-en-famille-animations-dates-et-parcours/ | Noël à Brive 2026 en famille: animations, dates et parcours | evenements | Brive-la-Gaillarde, Corrèze, Nouvelle-Aquitaine
- /articles/evenements/musee-maurice-denis-en-famille-decouvrir-les-nabis-a-saint-germain-en-laye/ | Musée Maurice Denis en famille: découvrir les Nabis à Saint-Germain-en-Laye | evenements | Saint-Germain-en-Laye, Yvelines, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-10-30T21:26:32.584Z
- refresh | /articles/evenements/noel-a-caen-2026-en-famille-marche-ou-visite-des-illuminations/ | 2026-11-23T07:35:53.457Z
- opportunity | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-10-30T18:26:56.039Z
- refresh | /articles/evenements/noel-a-chartres-2026-en-famille-marche-ou-illuminations-quel-soir-venir/ | 2026-11-17T09:28:43.094Z
- refresh | /articles/evenements/noel-a-pau-2026-en-famille-marches-village-et-illuminations/ | 2026-11-29T22:27:58.478Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
