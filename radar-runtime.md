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
title: "Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille"
subtitle: Des mangas aux livres numériques, des loisirs à renouveler toute l'année
summary: Découvrez comment inscrire vos enfants gratuitement dans le réseau Pass’relle, emprunter des documents et profiter des ressources numériques à Strasbourg.
slug: mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille
status: published
publishedAt: 2026-11-28T15:00:26+01:00
updatedAt: null
category: bons-plans
readingTime: 2
location:
  city: ""
  department: Bas-Rhin
  region: Grand Est
topic:
  key: bons-plans|bas-rhin|mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille|2026
  keywords:
    - médiathèques gratuites Strasbourg
    - carte Pass’relle
    - bibliothèque famille Bas-Rhin
image:
  src: /images/articles/2026/11/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille.webp
  alt: Médiathèque André Malraux à Strasbourg
sources:
  - title: "Strasbourg.eu: carte Pass’relle"
    url: https://www.strasbourg.eu/fr/carte_passrelle
  - title: "Médiathèques EMS: inscription"
    url: https://www.mediatheques.strasbourg.eu/Default/infos-pratiques-s-inscrire-en-mediatheque.aspx
  - title: "Médiathèques EMS: FAQ gratuité"
    url: https://www.mediatheques.strasbourg.eu/default/aide-faq-sur-la-gratuite.aspx?_lg=fr-FR
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/bons-plans/(2026)/(11)/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/index.md
  targetSha: 39dd82f3ed02810f8da6fb73f6907e71a008ce95
  targetUrl: /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/
  decision: Savoir où inscrire chaque membre de la famille, où emprunter et restituer ses documents et quand se rendre dans une médiathèque adaptée aux enfants, notamment à Lingolsheim.
  affiliationPotential: Aucune affiliation naturelle pour ce service public gratuit de proximité.
  gsc:
    retrievedAt: 2026-12-11T06:45:42.150Z
    dataThrough: 2026-12-08
    signal: uncertain
    basis: "Visibilité récente : 51 impressions sur trois jours, puis 8 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-12-01
    peakEnd: 2026-12-03
    recentStart: 2026-12-06
    recentEnd: 2026-12-08
    peakImpressions: 51
    recentImpressions: 8
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.1
    focusQueries:
      - abonnement médiathèque strasbourg
      - carte médiathèque strasbourg
      - carte passerelle strasbourg
      - mediatheque lingolsheim ouverture
      - mediatheque strasbourg
---

## Mission retenue
Compléter le guide de la carte Pass’relle et des médiathèques gratuites de Strasbourg et de son agglomération.

## Pourquoi cette mission
Chute rapide de visibilité, sans cause établie. Lacunes indépendantes vérifiées : le guide ne précise pas les possibilités de restitution dans un autre établissement, les réservations ni les horaires et services concrets de Lingolsheim, alors que les recherches portent notamment sur l'inscription et cette médiathèque. Le candidat Val-de-Marne précédent est déjà actualisé sur master aujourd'hui.

## Décision du lecteur
Choisir où inscrire ses enfants, organiser les emprunts et retours sans déplacement inutile et trouver un créneau familial adapté.

## Faits à traiter
- Conserver la gratuité depuis janvier 2026, les 34 établissements, l'inscription hors territoire, les justificatifs des mineurs, le renouvellement annuel, les quotas, ressources numériques et règles de retard/perte déjà expliqués. Clarifier la distinction entre les 13 sites/services Ville-EMS (bibliobus inclus) et les 21 communaux, dont Kehl.
- Ajouter les règles de restitution entre médiathèques Ville-EMS et les exceptions communales, les boîtes de retour selon les sites, les modalités de réservation (retrait sous deux semaines après notification, exceptions) et le partage des comptes familiaux pour suivre les prêts sans confondre partage et réservation.
- Ajouter un exemple utile à Lingolsheim : Gisèle Halimi, 8 rue de la Bibliothèque, espace bébé lecteur, jeux de société et vidéo, boîte de retour H24. Horaires habituels : mardi 13-19 h, mercredi et samedi 9 h 30-13 h puis 14-18 h, jeudi et vendredi 13-18 h. Renvoyer aux horaires officiels pour fermetures et vacances, ne pas reprendre d'avis temporaires périmés. Ajouter le lien vers l'annuaire des 34 médiathèques.
- Préserver les images, crédits et informations existantes utiles. Ne pas attribuer la chute GSC à une cause non démontrée.

## Sources de départ
- https://www.mediatheques.strasbourg.eu/Default/infos-pratiques-emprunter-reserver-prolonger-rendre.aspx
- https://www.mediatheques.strasbourg.eu/Default/mediatheque-gisele-halimi.aspx
- https://www.mediatheques.strasbourg.eu/default/infos-pratiques-les-mediatheques.aspx?_lg=fr-FR
- https://www.mediatheques.strasbourg.eu/Default/tous-les-horaires.aspx
- https://www.mediatheques.strasbourg.eu/Default/infos-pratiques-s-inscrire-en-mediatheque.aspx
- https://www.mediatheques.strasbourg.eu/default/aide-faq-sur-la-gratuite.aspx?_lg=fr-FR

## Affiliation
Aucune offre naturelle : inscription et emprunt gratuits, service local du quotidien.

## Continuations internes
Aucun ajout indispensable ; conserver le périmètre des médiathèques.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/bons-plans/(2026)/(11)/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/index.md

---
title: "Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille"
subtitle: Des mangas aux livres numériques, des loisirs à renouveler toute l'année
summary: Découvrez comment inscrire vos enfants gratuitement dans le réseau Pass’relle, emprunter des documents et profiter des ressources numériques à Strasbourg.
slug: mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille
status: published
publishedAt: 2026-11-28T15:00:26+01:00
updatedAt: null
category: bons-plans
readingTime: 2
location:
  city: ""
  department: Bas-Rhin
  region: Grand Est
topic:
  key: bons-plans|bas-rhin|mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille|2026
  keywords:
    - médiathèques gratuites Strasbourg
    - carte Pass’relle
    - bibliothèque famille Bas-Rhin
image:
  src: "/images/articles/2026/11/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille.webp"
  alt: "Médiathèque André Malraux à Strasbourg"
sources:
  - title: "Strasbourg.eu: carte Pass’relle"
    url: https://www.strasbourg.eu/fr/carte_passrelle
  - title: "Médiathèques EMS: inscription"
    url: https://www.mediatheques.strasbourg.eu/Default/infos-pratiques-s-inscrire-en-mediatheque.aspx
  - title: "Médiathèques EMS: FAQ gratuité"
    url: https://www.mediatheques.strasbourg.eu/default/aide-faq-sur-la-gratuite.aspx?_lg=fr-FR
---
<!-- article-image-credit -->
*Photo: [© Ralph Hammann - Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Strasbourg_M%C3%A9diath%C3%A8que_01.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Un enfant qui dévore les mangas, un autre qui préfère les histoires audio: dans l'agglomération strasbourgeoise, leurs envies de lecture peuvent être satisfaites sans acheter de nouveaux livres chaque semaine. Depuis le 1er janvier 2026, l'inscription au réseau Pass’relle est gratuite. Il réunit 34 médiathèques à Strasbourg, dans les communes voisines et jusqu'à Kehl, de l'autre côté du Rhin.

## Inscrire toute la famille

Même si vous habitez en dehors de l'Eurométropole, vous pouvez obtenir une carte personnelle. Rendez-vous à l'accueil d'un établissement du réseau, à l'exception de Kehl. Pour inscrire un adulte, une pièce d'identité suffit pour les emprunts ordinaires.

Pour un enfant, préparez les justificatifs d'identité du représentant légal et du mineur (ou un document officiel attestant sa date de naissance), ainsi que l'autorisation parentale signée. Le formulaire est disponible sur la [page des inscriptions](https://www.mediatheques.strasbourg.eu/Default/infos-pratiques-s-inscrire-en-mediatheque.aspx). Chaque année, renouvelez les cartes à l'accueil en présentant la carte et une pièce d'identité.

## Choisir ses emprunts selon la médiathèque

Dans les établissements gérés par la Ville et l'Eurométropole, chaque lecteur peut emprunter jusqu'à 30 documents par médiathèque durant quatre semaines, avec une seule prolongation possible. Ce quota inclut notamment un jeu vidéo et deux œuvres d'art. Pour ces dernières, une attestation d'assurance responsabilité civile est nécessaire.

Les bibliothèques communales fixent leurs propres limites de prêt et l'inscription s'y fait établissement par établissement. Si vous avez obtenu votre carte dans l'une d'elles, faites activer votre inscription dans un établissement municipal ou métropolitain en présentant votre carte et une pièce d'identité. Vous pourrez alors bénéficier des services de ce second réseau. Retrouvez les différences dans la [FAQ officielle sur la gratuité](https://www.mediatheques.strasbourg.eu/default/aide-faq-sur-la-gratuite.aspx?_lg=fr-FR).

## Des histoires à emporter même sans sac de livres

Les ressources numériques permettent de préparer les vacances ou d'occuper un trajet sans encombrer les bagages. Le réseau municipal et métropolitain autorise le prêt de quatre livres numériques pendant huit semaines. Il propose également des livres audio, de la presse et des ressources d'apprentissage en ligne.

## Une sortie gratuite, même sans carte

<!-- article-image-body:01 -->

![Intérieur de la médiathèque André Malraux à Strasbourg](/images/articles/2026/11/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille-body-01.webp)

*Photo: [hesdes](https://commons.wikimedia.org/wiki/File:M%C3%A9diath%C3%A8que_Andr%C3%A9_Malraux,_Strasbourg.jpg) - [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Vous pouvez aussi venir simplement passer un moment avec vos enfants. Selon l'établissement, vous trouverez des espaces de lecture, des jeux de société ou des animations culturelles. Consultez le [portail accessible depuis la présentation de la carte Pass’relle](https://www.strasbourg.eu/fr/carte_passrelle) pour choisir une médiathèque et repérer les rendez-vous adaptés à leur âge. Vérifiez les éventuelles conditions de réservation avant de partir.

Pour les emprunts, gardez un œil sur les échéances dans votre compte lecteur: un retard bloque les emprunts, prolongations et réservations jusqu'au retour des documents. Les documents détériorés ou perdus restent à remplacer ou à rembourser. Le remplacement d'une carte perdue coûte 2 €, sauf exceptions prévues par le réseau.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/parentalite/lieux-d-accueil-enfants-parents-dans-le-bas-rhin-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents dans le Bas-Rhin: où aller avec un tout-petit? | parentalite | Bas-Rhin, Grand Est
- /articles/activites/arachnima-strasbourg-famille-2026/ | Arachnima 2026 à Strasbourg: dernier week-end gratuit au square Hasek | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/cuisine/ateliers-de-cuisine-parent-enfant-pres-de-strasbourg-ou-s-inscrire-selon-l-age/ | Ateliers de cuisine parent-enfant près de Strasbourg: où s'inscrire selon l'âge ? | cuisine | Bas-Rhin, Grand Est
- /articles/bons-plans/pass-strasbourg-et-nord-alsace-en-famille-quand-est-il-vraiment-rentable/ | Pass Strasbourg et Nord Alsace en famille: quand est-il vraiment rentable? | bons-plans | Strasbourg, Bas-Rhin, Grand Est
- /articles/maison/renover-sa-maison-dans-l-eurometropole-de-strasbourg-aides-et-demarches-2026/ | Rénover sa maison dans l’Eurométropole de Strasbourg: aides et démarches 2026 | maison | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/le-vaisseau-a-strasbourg-quel-billet-choisir-pour-une-sortie-avec-des-enfants/ | Le Vaisseau à Strasbourg: quel billet choisir pour une sortie avec des enfants | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/vie-pratique/parking-relais-a-strasbourg-en-famille-comment-choisir-son-p-r-et-son-forfait/ | Parking-relais à Strasbourg en famille: comment choisir son P+R et son forfait | vie-pratique | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | Visite Disney à Strasbourg au 5e Lieu: dates et billets de Noël 2026 | activites | Strasbourg, Bas-Rhin, Grand Est
- /articles/sorties/musee-zoologique-de-strasbourg-en-famille-a-la-decouverte-du-monde-animal/ | Musée zoologique de Strasbourg en famille: à la découverte du monde animal | sorties | Strasbourg, Bas-Rhin, Grand Est
- /articles/activites/chateau-du-haut-koenigsbourg-en-famille-explorer-la-vie-au-moyen-age/ | Château du Haut-Koenigsbourg en famille: explorer la vie au Moyen Âge | activites | Orschwiller, Bas-Rhin, Grand Est
- /articles/bons-plans/mediatheques-gratuites-dans-l-eurometropole-de-strasbourg-profiter-de-la-carte-pass-relle-en-famille/ | Médiathèques gratuites dans l'Eurométropole de Strasbourg: profiter de la carte Pass’relle en famille | bons-plans | Bas-Rhin, Grand Est
- /articles/evenements/noel-2026-a-selestat-en-famille-marches-ou-parcours-du-sapin/ | Noël 2026 à Sélestat en famille: marchés, sapins et visites gratuites | evenements | Sélestat, Bas-Rhin, Grand Est
- /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | Cirque de Noël d’Alsace 2026 à Eckbolsheim: dates, horaires et accès en famille | evenements | Eckbolsheim, Bas-Rhin, Grand Est
- /articles/cuisine/maison-du-pain-a-selestat-decouvrir-la-boulangerie-en-famille/ | Maison du Pain à Sélestat: découvrir la boulangerie en famille | cuisine | Sélestat, Bas-Rhin, Grand Est
- /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | Marché de Noël de Strasbourg 2026 en famille: quels marchés visiter avec des enfants? | evenements | Strasbourg, Bas-Rhin, Grand Est
- /articles/evenements/course-des-chateaux-d-ottrott-2026-quelles-epreuves-choisir-pour-les-enfants/ | Course des Châteaux d'Ottrott 2026: quelles épreuves choisir pour les enfants? | evenements | Ottrott, Bas-Rhin, Grand Est
- /articles/voyages/wissembourg-sans-voiture-avec-des-enfants-que-faire-a-pied-sur-une-journee/ | Wissembourg sans voiture avec des enfants: que faire à pied sur une journée? | voyages | Wissembourg, Bas-Rhin, Grand Est
- /articles/sorties/chateau-du-haut-koenigsbourg-en-famille-tarifs-2026-et-conseils-de-visite/ | Château du Haut-Koenigsbourg en famille: tarifs 2026 et conseils de visite | sorties | Orschwiller, Bas-Rhin, Grand Est
- /articles/bons-plans/musees-de-sete-en-famille-gratuites-tarifs-reduits-et-pass/ | Musées de Sète en famille: gratuités, tarifs réduits et pass | bons-plans | Sète, Hérault, Occitanie
- /articles/bons-plans/angers-city-pass-en-famille-quand-est-il-vraiment-rentable/ | Angers City Pass en famille: quand est-il vraiment rentable ? | bons-plans | Angers, Maine-et-Loire, Pays de la Loire
- /articles/bons-plans/deux-musees-a-perigueux-en-famille-gratuites-et-billet-jumele/ | Deux musées à Périgueux en famille: gratuités et billet jumelé | bons-plans | Périgueux, Dordogne, Nouvelle-Aquitaine
- /articles/bons-plans/dans-le-cher-voyager-en-famille-moins-cher-avec-remi-billets-pass-et-reductions/ | Dans le Cher, voyager en famille moins cher avec Rémi: billets, pass et réductions | bons-plans | Cher, Centre-Val de Loire

### Historique Radar lié

- opportunity | /articles/evenements/cirque-de-noel-d-alsace-2026-a-eckbolsheim-quelle-seance-choisir-avec-des-enfants/ | 2026-11-01T12:31:31.417Z
- opportunity | /articles/evenements/marche-de-noel-de-strasbourg-2026-en-famille-quels-marches-choisir-et-quand-venir/ | 2026-10-19T06:36:34.978Z
- opportunity | /articles/evenements/noel-2026-a-selestat-en-famille-marches-ou-parcours-du-sapin/ | 2026-11-01T15:30:15.363Z
- opportunity | /articles/activites/noel-2026-au-5e-lieu-a-strasbourg-la-visite-disney-vaut-elle-le-detour-avec-des-enfants/ | 2026-11-03T09:41:24.597Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
