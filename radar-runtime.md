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
title: "Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite"
subtitle: Comment choisir le bon billet, réserver les espaces enfants et organiser une journée à la Villette
summary: "Cité des sciences à Paris en famille: quel billet choisir pour les expositions ou la Cité des enfants 2-6 ans et 5-10 ans? Tarifs, réservation et visite."
slug: cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T10:46:58+02:00
updatedAt: 2026-10-07T15:14:00+02:00
category: sorties
readingTime: 6
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: sorties|paris|cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite|2026
  keywords:
    - Cité des sciences en famille
    - Cité des enfants Paris
image:
  src: /images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite.webp
  alt: La Cité des sciences et de l'industrie à la Villette à Paris
affiliate:
  enabled: true
  type: travel
  destination: Paris
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/sorties/(2026)/(08)/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/index.md
  targetSha: 83ca33b8580fc3d46abc624c7e9d90aa05a9e64b
  targetUrl: /articles/sorties/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/
  decision: Choisir selon l'âge l'espace 2-6 ou 5-10 ans, puis le billet réellement adapté et ses gratuités, sans confondre Cité des enfants et expositions.
  affiliationPotential: Conserver l'offre GetYourGuide Expositions vérifiée, qui n'inclut pas la Cité des enfants; pour les familles en séjour, examiner l'Adagio Access Paris La Villette référencé sur Booking.com.
  gsc:
    retrievedAt: 2026-11-29T08:02:49.525Z
    dataThrough: 2026-11-27
    signal: uncertain
    basis: "Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-09
    peakEnd: 2026-11-15
    recentStart: 2026-11-21
    recentEnd: 2026-11-27
    peakImpressions: 484
    recentImpressions: 393
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.692
    focusQueries:
      - cité des enfants
      - cité des enfants tarifs
      - billets cite des sciences
      - cite des sciences paris tarifs
      - cité des enfant
---

## Mission retenue
Actualiser le guide familial de la Cité des sciences à Paris: les nouveaux univers des espaces enfants et la vraie comparaison des billets, réservations et gratuités.

## Pourquoi cette mission
L'article est encore visible dans le snapshot GSC, mais la cause de la baisse d'impressions reste indéterminée: ne pas prétendre résoudre un problème de positionnement. Lacunes éditoriales vérifiées indépendamment: les parcours rénovés ne sont pas décrits, les gratuités importantes et la réduction du billet combiné pour les 2-5 ans manquent. Bayeux, Trévarez et Amnéville viennent déjà d'être actualisés.

## Décision du lecteur
Permettre aux parents de choisir un espace adapté à chaque enfant, d'acheter le bon billet au meilleur tarif auquel ils ont droit et d'organiser leur séance sans mauvaise surprise.

## Faits à traiter
- Décrire brièvement les cinq univers du nouvel espace 2-6 ans (rouvert en 2026) et ceux du 5-10 ans; à 5 ans, choisir selon l'activité et la maturité, sans traiter les deux espaces comme identiques.
- Vérifier les prix par visiteur: Expositions 15 € plein tarif, 4 € de 2 à 5 ans, 12 € de 6 à 25 ans; Cité des enfants 15 € ou 12 € en réduit; combiné Cité des enfants + Expositions 19 € plein tarif et 14 € de 2 à 5 ans. Mentionner les gratuités sous justificatif, notamment demandeurs d'emploi, bénéficiaires de minima sociaux et handicap, ainsi que l'absence de billet pour les moins de 2 ans accompagnant un enfant de la tranche d'âge.
- Expliquer que chaque adulte et enfant concerné a son billet, que les séances durent 1 h 30 et qu'il est conseillé d'arriver 15 minutes en avance; réserver le créneau enfant avant les autres activités. Préciser le cas de la Cité des bébés distincte.
- Préserver les informations toujours valables sur planétarium, Argonaute, poussettes, repas, transports, horaires, images et crédits. Retirer la référence promotionnelle périmée aux vacances de la Toussaint 2026 du parcours permanent, sans détruire le maillage utile.
- Différencier strictement le billet Expositions GetYourGuide (Cité des enfants exclue) de la réservation de la Cité des enfants auprès de la billetterie du musée.

## Sources de départ
- https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-2-6-ans
- https://www.cite-sciences.fr/fr/au-programme/expos-permanentes/cite-des-enfants/cite-des-enfants-5-10-ans
- https://www.cite-sciences.fr/fr/infos-pratiques/nos-tarifs
- https://www.cite-sciences.fr/fr/infos-pratiques/nos-tarifs/foire-aux-questions-billetterie-en-ligne
- https://www.cite-sciences.fr/fr/infos-pratiques/horaires/
- https://billetterie.cite-sciences.fr/

## Affiliation
Conserver l'offre GetYourGuide actuellement liée dans l'article: entrée Expositions, planétarium et Argonaute selon disponibilité, annulation annoncée jusqu'à 24 h; jamais la présenter comme billet Cité des enfants. Pour un séjour à Paris, vérifier l'Aparthotel Adagio Access Paris La Villette, face au parc, et sa fiche Booking.com https://www.booking.com/hotel/fr/citea-la-villette.fr.html ; proposer cette option seulement si elle aide vraiment les familles, sans garantir les couchages avant sélection des dates.

## Continuations internes
- Conserver le lien vers le guide Fam Space des transports à Paris.
- Le guide des ateliers de la Toussaint 2026 porte sur une période terminée: ne pas le recommander comme programme à venir.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/sorties/(2026)/(08)/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite/index.md

---
title: "Cité des sciences en famille: tarifs, Cité des enfants et conseils de visite"
subtitle: Comment choisir le bon billet, réserver les espaces enfants et organiser une journée à la Villette
summary: "Cité des sciences à Paris en famille: quel billet choisir pour les expositions ou la Cité des enfants 2-6 ans et 5-10 ans? Tarifs, réservation et visite."
slug: cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite
status: published
publishedAt: 2026-08-23T10:46:58+02:00
updatedAt: 2026-10-07T15:14:00+02:00
category: sorties
readingTime: 6
location:
  city: Paris
  department: Paris
  region: Île-de-France
topic:
  key: sorties|paris|cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite|2026
  keywords:
    - Cité des sciences en famille
    - Cité des enfants Paris
image:
  src: "/images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite.webp"
  alt: "La Cité des sciences et de l'industrie à la Villette à Paris"
affiliate:
  enabled: true
  type: travel
  destination: Paris
---
<!-- article-image-credit -->
*Photo: [Anai171](https://commons.wikimedia.org/wiki/File:Cit%C3%A9_des_Sciences_et_de_l%27Industrie,_La_Villette,_Paris_-_France.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

La [Cité des sciences et de l'industrie](https://www.cite-sciences.fr/) est une valeur sûre pour une sortie en famille à Paris, surtout lorsqu'il faut occuper des enfants plusieurs heures sans dépendre de la météo. Entre les expositions, le planétarium, le sous-marin Argonaute et les deux espaces de la Cité des enfants, la vraie difficulté n'est pas de trouver quoi faire, mais de choisir le bon billet et le bon rythme pour l'âge des enfants.

## Quel billet choisir avec des enfants?

Le billet Expositions coûte 15 € en plein tarif. Il donne accès aux expositions permanentes et temporaires et permet aussi de réserver, dans la limite des places disponibles, une séance de planétarium et une visite de l'Argonaute. Pour ce billet, le tarif est de 4 € pour les enfants de 2 à 5 ans et de 12 € de 6 à 25 ans, sur présentation du justificatif demandé.

Pour les enfants de 2 à 6 ans ou de 5 à 10 ans, le billet Cité des enfants coûte également 15 € en plein tarif. Le tarif réduit est de 12 € pour les 2-25 ans, les détenteurs d'une carte familles nombreuses, certains professionnels de l'éducation et les visiteurs utilisant la mobilité durable selon les conditions du musée.

Si vous voulez combiner la Cité des enfants et les expositions dans la même journée, la formule complète coûte 19 € en plein tarif. Pour une première visite avec un enfant dans la tranche d'âge concernée, c'est souvent le choix le plus cohérent: vous réservez un créneau de 1h30 à la Cité des enfants puis vous gardez du temps pour les expositions.

Pour le billet Expositions, [GetYourGuide propose une entrée à la Cité des sciences](https://www.getyourguide.com/fr-fr/cite-des-sciences-et-de-l-industrie-l3402/paris-billet-d-entree-au-musee-de-la-cite-des-sciences-et-de-l-industrie-t351896/) donnant accès aux expositions permanentes et temporaires, au planétarium et à l'Argonaute selon les disponibilités. Cette offre annonce une annulation gratuite jusqu'à 24 heures avant. La Cité des enfants n'est pas incluse dans ce billet.

Si votre priorité est précisément la Cité des enfants, passez par la [billetterie officielle de la Cité des sciences](https://billetterie.cite-sciences.fr/), qui permet de choisir l'espace 2-6 ans ou 5-10 ans et le créneau correspondant.

## Cité des enfants 2-6 ans ou 5-10 ans: comment ça fonctionne?

Les deux espaces fonctionnent par séances de 1h30 et la réservation en ligne est fortement recommandée. Les horaires et le nombre de séances varient selon la date: vérifiez l'agenda de la Cité au moment de réserver plutôt que de réutiliser un ancien planning.

Avec un enfant de 4 ou 5 ans, regardez surtout quel univers correspond le mieux à sa maturité. Les tranches se chevauchent volontairement autour de 5 ans, ce qui permet de choisir l'espace le plus adapté plutôt que de suivre uniquement l'âge administratif.

Pour les vacances du 17 octobre au 1er novembre, la Cité propose aussi une programmation spécifique. Notre guide [Vacances de la Toussaint 2026 à la Cité des sciences: quels ateliers choisir selon l'âge?](/articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/) regroupe notamment les ateliers numériques gratuits et les âges à vérifier avant de vous déplacer.

## Combien de temps prévoir sur place?

<!-- article-image-body:01 -->

![Le sous-marin Argonaute exposé à la Cité des sciences à Paris](/images/articles/2026/08/cite-des-sciences-en-famille-tarifs-cite-des-enfants-et-conseils-de-visite-body-01.webp)

*Photo: [ludovic from Guissény. (Bretagne, Finistère), France](https://commons.wikimedia.org/wiki/File:Argonaute_S636,_9_March_2011.jpg) - [CC BY-SA 2.0](https://creativecommons.org/licenses/by-sa/2.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Pour une famille qui combine une séance à la Cité des enfants et les expositions, prévoyez au minimum une demi-journée confortable. Une journée complète devient pertinente si vous ajoutez le planétarium, une pause déjeuner et plusieurs espaces d'exposition.

Le planétarium est compris dans le billet Expositions, mais il est conseillé de réserver une séance lorsque la réservation est ouverte. Les enfants de moins de 2 ans n'y sont pas admis.

L'Argonaute est également proposé sans supplément avec certains billets, sur réservation et dans la limite des places disponibles. La visite du sous-marin dure environ 15 minutes. Il est interdit aux enfants de moins de 2 ans et n'est pas accessible aux personnes à mobilité réduite.

## Poussette, bébé et pause déjeuner

La Cité recommande de déposer les poussettes au vestiaire pour éviter d'encombrer les espaces. Des parkings à poussettes sont aussi disponibles dans les niveaux d'exposition.

Avec un bébé, la Cité des bébés accueille les enfants de la naissance à 23 mois, ou jusqu'à 36 mois pour les enfants en situation de handicap. L'enfant entre gratuitement; le premier accompagnateur paie 4,50 € et le second 2 €, avec deux accompagnateurs maximum par enfant. La page dédiée affiche actuellement deux créneaux du mardi au dimanche, de 9h30 à 12h et de 14h30 à 17h30. Les séances du matin sont proposées à la réservation en ligne sept jours avant, tandis que l'après-midi se fait sans réservation préalable avec achat sur place à partir de 14h.

Pour déjeuner, la Cité dispose d'un espace pique-nique couvert et de solutions de restauration sur place. C'est pratique pour une journée longue: vous pouvez prévoir votre propre repas sans devoir organiser une sortie du bâtiment au milieu du programme.

## Venir à la Cité des sciences

La Cité se trouve au 30 avenue Corentin-Cariou, dans le 19e arrondissement de Paris. Elle est ouverte de 9h15 à 18h du mardi au samedi et jusqu'à 19h le dimanche, avec fermeture le lundi.

Le moyen le plus simple en transports en commun est la ligne 7 du métro, station Porte de la Villette. Le tram T3b et plusieurs lignes de bus desservent également le secteur. Depuis le tram et les arrêts de bus de Porte de la Villette, une rampe d'accès permet de rejoindre directement la Cité.

Si la Cité des sciences s'inscrit dans un séjour de plusieurs jours, notre guide [Transports à Paris avec des enfants: quel titre choisir pour payer juste?](/articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/) aide à comparer tickets à l'unité, Navigo Jour, Navigo Semaine et Paris Visite selon votre programme.

Si vous venez en voiture, le parking payant de la Cité compte 1 400 places et est accessible par le quai de la Charente et le boulevard Macdonald. Les tarifs actuellement affichés sont de 4,80 € pour 1 heure, 14,40 € pour 3 heures et 22,40 € pour 5 heures. Le musée applique aussi un tarif réduit lié à la mobilité durable pour certains visiteurs venant à vélo ou en trottinette, sur présentation du justificatif demandé.

## Une organisation simple selon l'âge

Avec un enfant de 2 à 6 ans, réservez d'abord votre séance à la Cité des enfants puis placez les expositions avant ou après selon l'horaire obtenu. Avec un enfant de 5 à 10 ans, la logique est la même, mais vous pouvez plus facilement ajouter le planétarium si le programme du jour correspond à son âge.

Avec des enfants plus grands, le billet Expositions seul peut suffire. Le planétarium, les expositions interactives et l'Argonaute permettent alors de construire une visite sans passer par la Cité des enfants.

## À retenir avant de réserver

- La Cité est ouverte du mardi au dimanche et fermée le lundi.
- Le billet Expositions coûte 15 € en plein tarif, 4 € de 2 à 5 ans et 12 € de 6 à 25 ans.
- Le billet Cité des enfants coûte 15 € en plein tarif.
- La formule Expositions + Cité des enfants coûte 19 € en plein tarif.
- Les espaces 2-6 ans et 5-10 ans fonctionnent par séances de 1h30.
- Les horaires des séances de la Cité des enfants doivent être vérifiés pour la date choisie.
- La réservation de la Cité des enfants est fortement recommandée.
- Le planétarium est interdit aux moins de 2 ans.
- L'Argonaute est interdit aux moins de 2 ans.
- Les poussettes peuvent être déposées au vestiaire ou dans les parkings prévus dans les espaces.
- Adresse: 30 avenue Corentin-Cariou, 75019 Paris.

Pour une famille, le meilleur réflexe est de choisir d'abord le créneau de la Cité des enfants lorsqu'il est nécessaire, puis de construire le reste de la journée autour de cette réservation plutôt que l'inverse.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/activites/stages-de-science-a-la-cite-des-sciences-pendant-la-toussaint-2026-lequel-choisir-selon-l-age/ | Stages de science à la Cité des sciences à la Toussaint 2026: durées, âges et tarifs | activites | Paris, Paris, Île-de-France
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | Rencontres du ciel et de l’espace 2026 à Paris: ateliers, âges et billets en famille | evenements | Paris, Paris, Île-de-France
- /articles/sorties/vacances-de-la-toussaint-2026-a-la-cite-des-sciences-quels-ateliers-choisir-selon-l-age/ | Vacances de la Toussaint 2026 à la Cité des sciences: les ateliers numériques gratuits avec des enfants | sorties | Paris, Paris, Île-de-France
- /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | Mondial de l’Auto 2026 avec des enfants: billets, horaires et créneaux | evenements | Paris, Paris, Île-de-France
- /articles/evenements/planete-ocean-a-paris-preparer-la-visite-en-famille/ | Planète Océan à Paris: préparer la visite en famille | evenements | Paris, Paris, Île-de-France
- /articles/evenements/salon-du-chocolat-paris-2026-avec-des-enfants-quel-billet-choisir-et-quels-ateliers-reserver/ | Salon du Chocolat Paris 2026 avec des enfants: quel billet choisir et quels ateliers réserver | evenements | Paris, Paris, Île-de-France
- /articles/voyages/transports-a-paris-avec-des-enfants-quel-titre-choisir-pour-payer-juste/ | Métro à Paris avec des enfants: prix des tickets et forfaits en famille | voyages | Paris, Paris, Île-de-France
- /articles/bons-plans/sainte-chapelle-et-conciergerie-en-famille-a-paris-quels-billets-choisir/ | Sainte-Chapelle et Conciergerie en famille à Paris: quels billets choisir ? | bons-plans | Paris, Paris, Île-de-France
- /articles/vie-pratique/changer-de-gare-a-paris-avec-des-enfants-preparer-sa-correspondance/ | Changer de gare à Paris avec des enfants: préparer sa correspondance | vie-pratique | Paris, Paris, Île-de-France
- /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | Maisons des 1000 premiers jours à Paris: deux adresses pour les parents et les bébés | parentalite | Paris, Paris, Île-de-France
- /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | Atelier bâton de pluie gratuit à Paris le 18 novembre 2026: dès 6 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | Lecture d'hiver gratuite à Paris le 12 décembre 2026: deux séances pour les 1-3 ans | activites | Paris, Paris, Île-de-France
- /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | Spectacle de Noël gratuit à Paris le 5 décembre 2026: Mon p'tit loup magique | evenements | Paris, Paris, Île-de-France
- /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | Bricolages de Noël gratuits à Paris le 19 décembre 2026: un atelier dès 4 ans | activites | Paris, Paris, Île-de-France
- /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | Atelier déco de Noël gratuit à Paris le 28 novembre 2026: bricolage dès 8 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | Soirée jeux gratuite à Paris le 21 novembre 2026: jeux vidéo et jeux de société en famille | sorties | Paris, Paris, Île-de-France
- /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | Atelier Calder à Paris le 14 novembre 2026: fabriquer un mobile dès 5 ans | activites | Paris, Paris, Île-de-France
- /articles/sorties/oceanopolis-a-brest-en-famille-quels-espaces-visiter-et-comment-s-organiser/ | Océanopolis à Brest en famille: quels espaces visiter et comment s’organiser | sorties | Brest, Finistère, Bretagne
- /articles/sorties/abbaye-de-cluny-avec-des-enfants-retrouver-une-eglise-presque-disparue/ | Abbaye de Cluny avec des enfants: retrouver une église presque disparue | sorties | Cluny, Saône-et-Loire, Bourgogne-Franche-Comté
- /articles/sorties/illusion-nantes-en-famille-jouer-avec-les-trompe-l-oeil/ | Illusion Nantes en famille: jouer avec les trompe-l’œil | sorties | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/petit-cocotier-au-morne-rouge-decouvrir-la-vanille-en-famille/ | Petit Cocotier au Morne-Rouge: découvrir la vanille en famille | sorties | Le Morne-Rouge, Martinique, Martinique

### Historique Radar lié

- opportunity | /articles/activites/atelier-calder-gratuit-a-paris-le-14-novembre-2026-creer-un-mobile-des-5-ans/ | 2026-11-05T16:36:05.180Z
- opportunity | /articles/activites/atelier-deco-de-noel-gratuit-a-paris-le-28-novembre-2026-creer-en-recup-art-des-8-ans/ | 2026-11-05T23:35:44.031Z
- opportunity | /articles/activites/atelier-musical-gratuit-a-paris-le-18-novembre-2026-fabriquer-un-baton-de-pluie-des-6-ans/ | 2026-11-06T12:30:50.449Z
- opportunity | /articles/activites/bricolages-de-noel-gratuits-a-paris-le-19-decembre-2026-creer-en-famille-des-4-ans/ | 2026-11-06T03:27:40.597Z
- opportunity | /articles/activites/lecture-d-hiver-gratuite-a-paris-le-12-decembre-2026-deux-seances-pour-les-1-3-ans/ | 2026-11-06T09:33:42.136Z
- refresh | /articles/parentalite/maisons-des-1000-premiers-jours-a-paris-deux-adresses-pour-les-parents-et-les-bebes/ | 2026-11-18T05:37:16.469Z
- opportunity | /articles/evenements/mondial-de-l-auto-2026-a-paris-avec-des-enfants-quel-jour-billet-et-creneau-choisir/ | 2026-10-06T19:20:39.093Z
- opportunity | /articles/evenements/rencontres-du-ciel-et-de-l-espace-2026-a-paris-que-choisir-avec-des-enfants/ | 2026-11-04T05:34:42.508Z
- opportunity | /articles/sorties/soiree-jeux-gratuite-a-paris-le-21-novembre-2026-jeux-video-et-jeux-de-societe-en-famille/ | 2026-11-05T19:28:08.723Z
- opportunity | /articles/evenements/spectacle-de-noel-gratuit-a-paris-le-5-decembre-2026-p-tit-loup-et-la-magie-en-famille/ | 2026-11-06T06:35:41.183Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
