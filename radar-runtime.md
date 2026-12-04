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
title: "Noël 2026 au Puy du Fou en famille: spectacles et visite en hiver"
subtitle: Les rendez-vous de Noël, un programme adapté aux enfants et les repères pour choisir entre une journée et un séjour
summary: Du 19 décembre 2026 au 3 janvier 2027, le Puy du Fou fête Noël. Spectacles, billets et conseils pour préparer une visite hivernale en famille.
slug: noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver
status: published
publishedAt: 2026-11-14T18:25:54+01:00
updatedAt: null
eventEndsAt: 2027-01-03
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Les Epesses
  department: Vendée
  region: Pays de la Loire
topic:
  key: evenements|les-epesses|noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver|2026
  keywords:
    - Noël 2026 au Puy du Fou
    - Puy du Fou en famille
    - spectacles de Noël en Vendée
image:
  src: /images/articles/2026/11/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver.webp
  alt: Le château du Puy du Fou photographié depuis les gradins de la Cinéscénie en été, hors saison de Noël
sources:
  - title: "Vendée Bocage: Noël 2026 au Puy du Fou"
    url: https://www.vendeebocage.fr/puy-du-fou/noel-au-puy-du-fou/
  - title: "Office de tourisme du Pays de Pouzauges: Noël au Puy du Fou"
    url: https://www.tourisme-paysdepouzauges.fr/noel-au-puy-du-fou/
  - title: "Vendée Bocage: que faire s'il pleut au Puy du Fou?"
    url: https://www.vendeebocage.fr/puy-du-fou/que-faire-sil-pleut-au-puy-du-fou/
  - title: "Office de tourisme du Pays des Herbiers: Puy du Fou 2026 et 2027"
    url: https://www.ot-lesherbiers.fr/puy-du-fou-2026-2027/
  - title: "Puy du Fou: guide des professionnels du tourisme 2026"
    url: https://w4.puydufou.com/hubfs/G%C3%A9n%C3%A9ral/Brochures%202026/Brochures%20unifi%C3%A9es%202026/Puy%20du%20Fou%20Guide%20Professionnels%20du%20Tourisme%202026.pdf
  - title: "Puy du Fou: location de poussettes"
    url: https://w3.puydufou.com/faq-mon-compte/peut-on-louer-une-poussette-au-puy-du-fou-
  - title: "Hôtel Omnubo Collection: chambre familiale"
    url: https://www.hotel-omnubo.com/chambres/chambre-familiale/
  - title: "Hôtel Omnubo Collection: informations pratiques"
    url: https://www.hotel-omnubo.com/lhotel/informations-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Les Epesses
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/index.md
  targetSha: 179dfc3bd0b089cd86c5b9bd0029b531e849753d
  targetUrl: /articles/evenements/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/
  decision: Choisir la bonne journée de Noël au Puy du Fou, surtout éviter de réserver le 31 décembre en comptant sur Le Mystère de Noël, et organiser les spectacles du soir avec des enfants.
  affiliationPotential: Conserver le billet 1 jour Tiqets et l'hébergement Omnubo sur Booking.com déjà proposés, après vérification des dates, disponibilités et conditions; aucune autre offre nécessaire.
  gsc:
    retrievedAt: 2026-12-04T07:47:24.250Z
    dataThrough: 2026-12-01
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-16
    peakEnd: 2026-11-22
    recentStart: 2026-11-25
    recentEnd: 2026-12-01
    peakImpressions: 78
    recentImpressions: 39
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - Noël 2026 au Puy du Fou
      - Puy du Fou en famille
      - spectacles de Noël en Vendée
---

## Mission retenue
Actualiser l'article existant sur Noël 2026 au Puy du Fou (19 décembre 2026 au 3 janvier 2027, hors 25 décembre), sans créer un autre sujet.

## Pourquoi cette mission
Les deux articles à chute rapide (ULM Saint-Florent et ateliers parfum Grasse) ont été actualisés les 3 décembre; Sarlat et Féeries de Noël Paris l'ont été le 4. SnowWorld reprend déjà les informations envisagées. Sur Puy du Fou, le recul d'impressions reste de cause inconnue, mais la présentation du 31 décembre est réellement trop incertaine pour une famille qui achète ses billets.

## Décision du lecteur
Savoir si son jour de visite donne accès au spectacle de Noël recherché, quelle heure de fin d'après-midi viser et ce qu'un réveillon distinct impose de réserver.

## Faits à traiter
- Confirmer auprès du Puy du Fou l'exception du 31 décembre pour « Le Mystère de Noël » avant de transformer l'avertissement vague de l'article en information explicite. L'office de tourisme du Pays de Pouzauges signale un programme spécial le 31; des sources spécialisées indiquent que ce spectacle n'y est pas joué. Ne pas promettre une représentation ce jour-là.
- Vendée Bocage annonce le spectacle à partir de 17 h 30, avec potentiellement plusieurs représentations: conserver l'instruction de consulter le programme du jour et préciser que l'horaire exact n'est pas garanti.
- Pour qui envisage la Saint-Sylvestre, distinguer la visite ordinaire du dîner spécial sur réservation (soirée annoncée à partir de 20 h 30, tarif et modalités à recontrôler). Ne pas laisser croire que ces prestations sont incluses dans l'entrée.
- Préserver les dates, les conseils sur la sensibilité des enfants, les tarifs datés et conditions de réservation, les spectacles absents, le maillage, l'image et ses crédits, les liens commerciaux pertinents. Ne pas extrapoler les tarifs Noël 2027 aux 1er-3 janvier 2027.

## Sources de départ
- Vendée Bocage, Noël 2026 et réveillon: https://www.vendeebocage.fr/puy-du-fou/noel-au-puy-du-fou/
- Office de tourisme du Pays de Pouzauges, exception du 31 décembre: https://www.tourisme-paysdepouzauges.fr/noel-au-puy-du-fou/
- Présentation du spectacle par le parc (vérifier le calendrier): https://www.puydufou.com/france/fr/le-mystere-de-noel

## Affiliation
Le billet 1 jour Tiqets et la chambre familiale Omnubo sur Booking.com figurent déjà dans l'article. Revérifier leur disponibilité et leurs conditions pour les dates de Noël; ne pas en ajouter artificiellement.

## Continuations internes
- Laisser au guide Puy du Fou en famille déjà lié les choix généraux de séjour et de budget hors Noël.
- Conserver une distinction nette entre la visite de Noël et les prestations du réveillon pour éviter une fausse promesse de billet.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/index.md

---
title: "Noël 2026 au Puy du Fou en famille: spectacles et visite en hiver"
subtitle: Les rendez-vous de Noël, un programme adapté aux enfants et les repères pour choisir entre une journée et un séjour
summary: Du 19 décembre 2026 au 3 janvier 2027, le Puy du Fou fête Noël. Spectacles, billets et conseils pour préparer une visite hivernale en famille.
slug: noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver
status: published
publishedAt: 2026-11-14T18:25:54+01:00
updatedAt: null
eventEndsAt: 2027-01-03
category: evenements
readingTime: 5
publicationOrigin: region
location:
  city: Les Epesses
  department: Vendée
  region: Pays de la Loire
topic:
  key: evenements|les-epesses|noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver|2026
  keywords:
    - Noël 2026 au Puy du Fou
    - Puy du Fou en famille
    - spectacles de Noël en Vendée
image:
  src: "/images/articles/2026/11/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver.webp"
  alt: "Le château du Puy du Fou photographié depuis les gradins de la Cinéscénie en été, hors saison de Noël"
sources:
  - title: "Vendée Bocage: Noël 2026 au Puy du Fou"
    url: https://www.vendeebocage.fr/puy-du-fou/noel-au-puy-du-fou/
  - title: "Office de tourisme du Pays de Pouzauges: Noël au Puy du Fou"
    url: https://www.tourisme-paysdepouzauges.fr/noel-au-puy-du-fou/
  - title: "Vendée Bocage: que faire s'il pleut au Puy du Fou?"
    url: https://www.vendeebocage.fr/puy-du-fou/que-faire-sil-pleut-au-puy-du-fou/
  - title: "Office de tourisme du Pays des Herbiers: Puy du Fou 2026 et 2027"
    url: https://www.ot-lesherbiers.fr/puy-du-fou-2026-2027/
  - title: "Puy du Fou: guide des professionnels du tourisme 2026"
    url: https://w4.puydufou.com/hubfs/G%C3%A9n%C3%A9ral/Brochures%202026/Brochures%20unifi%C3%A9es%202026/Puy%20du%20Fou%20Guide%20Professionnels%20du%20Tourisme%202026.pdf
  - title: "Puy du Fou: location de poussettes"
    url: https://w3.puydufou.com/faq-mon-compte/peut-on-louer-une-poussette-au-puy-du-fou-
  - title: "Hôtel Omnubo Collection: chambre familiale"
    url: https://www.hotel-omnubo.com/chambres/chambre-familiale/
  - title: "Hôtel Omnubo Collection: informations pratiques"
    url: https://www.hotel-omnubo.com/lhotel/informations-pratiques/
affiliate:
  enabled: true
  type: travel
  destination: Les Epesses
---
<!-- article-image-credit -->
*Photo: [GoginkLobabi](https://commons.wikimedia.org/wiki/File:Les_%C3%89pesses_-_ch%C3%A2teau_du_Puy-du-Fou.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Aux Epesses, en Vendée, le Puy du Fou propose des spectacles et des villages reconstitués inspirés de différentes époques. Pour Noël 2026, les illuminations, les chants et une nouvelle création autour de la Nativité donnent une autre couleur à la visite. En famille, cette édition hivernale invite à retrouver quelques grands spectacles, puis à découvrir les villages quand les lumières s’allument.

## Les dates à retenir avant de réserver

La saison de Noël est annoncée **du 19 décembre 2026 au 3 janvier 2027, sauf le 25 décembre**, de 10 h à 20 h. Vendée Bocage signale aussi une préouverture le vendredi 18 décembre, de 17 h à 21 h 30. Pour cette soirée plus courte, vérifiez le contenu du programme et les conditions du billet proposé.

**Le 31 décembre fait l’objet d’un programme spécial**, selon l’office de tourisme du Pays de Pouzauges. La présence des spectacles nocturnes et leurs conditions d’accès doivent être confirmées pour cette date. Si Le Mystère de Noël motive votre déplacement, privilégiez une autre journée tant que ce point n’est pas précisé. Les dîners et animations de réveillon sont des prestations distinctes de l’entrée ordinaire.

## Les spectacles et les animations de Noël

Dans le Stadium Gallo-Romain, **Le Mystère de Noël** remplace Le Signe du Triomphe. Cette création de 30 minutes met en scène l’histoire de la Nativité, la naissance de Jésus, avec acteurs, danseurs, cavaliers, musique et effets spéciaux. Le récit chrétien constitue donc le sujet du spectacle. Les représentations sont annoncées à la tombée du jour, comprises dans le billet d’entrée selon le programme applicable.

**Les Noces de Feu**, autour du lac, figurent également dans le programme de Noël présenté par l’office de tourisme du Pays de Pouzauges. Ce rendez-vous associe musique, effets d’eau, feu et lumière.

Entre deux représentations, les villages décorés et les chants permettent de profiter de l’ambiance sans rejoindre une nouvelle tribune. À Chasseloup, **Le Noël du Carillon** propose notamment de reprendre des airs traditionnels avec les chanteurs.

Deux spectacles habituels sont absents de cette saison: **Le Bal des Oiseaux Fantômes** et **Le Signe du Triomphe**. La Cinéscénie, la grande fresque nocturne devant le château, relève du calendrier estival et ne fait pas partie de Noël.

Pour découvrir le parc à une autre période, retrouvez notre [guide du Puy du Fou en famille](/articles/voyages/puy-du-fou-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/).

## Choisir selon la sensibilité des enfants

<!-- article-image-body:02 -->

![Bâtiment accueillant le spectacle Mousquetaire de Richelieu au Puy du Fou, photographié en 2012](/images/articles/2026/11/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver-body-02.webp)

<!-- /article-image-body:02 -->

<!-- article-image-body:01 -->

![Scène du spectacle Les Vikings au Puy du Fou, photographiée en septembre 2014 hors saison de Noël](/images/articles/2026/11/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver-body-01.webp)

*Photo: [Jacques Le Letty](https://commons.wikimedia.org/wiki/File:Puydufou_vikings.JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Les décorations de fête ne changent pas le contenu des spectacles habituels. **Les Vikings** comportent des affrontements, des flammes et des cascades. **Mousquetaire de Richelieu** mêle duels, danse et prouesses équestres.

Pour varier les univers, **Le Mime et l’Étoile** transporte les visiteurs sur le tournage d’un film muet. **Le Dernier Panache** suit le destin de Charette, figure des guerres de Vendée. Ces deux spectacles, ainsi que Mousquetaire de Richelieu, se déroulent en intérieur, comme le rappelle Vendée Bocage dans ses conseils pour les jours de pluie.

Être à l’abri ne garantit toutefois pas une histoire apaisante. Avec un enfant sensible aux combats, aux sons ou à l’obscurité, consultez les présentations ensemble avant de choisir vos priorités.

## Une journée qui laisse de la place aux pauses

Pour une première visite hivernale, **deux ou trois grands spectacles de journée, une promenade dans les villages et un rendez-vous nocturne** offrent une base de programme. C’est une proposition de rythme, à ajuster aux horaires et à l’énergie des enfants.

Le guide officiel recommande de consulter le programme sur le site ou l’application du parc **la veille de la visite**. Repérez votre rendez-vous du soir, puis répartissez les spectacles de journée en tenant compte des déplacements.

Un déjeuner assis à l’abri peut servir de vraie coupure. Si vous recherchez du calme, choisissez un repas sans animation et vérifiez les restaurants ouverts à votre date. Un parcours immersif, même couvert, reste une visite à pied et ne remplace pas ce repos.

Pour les attentes et les spectacles dehors, prévoyez des vêtements chauds en plusieurs couches, une protection contre la pluie et des chaussures imperméables. Une couverture peut compléter l’équipement d’un petit en poussette.

Si vous souhaitez voyager sans votre poussette, le [service de location du Puy du Fou](https://w3.puydufou.com/faq-mon-compte/peut-on-louer-une-poussette-au-puy-du-fou-) annonce des modèles pour les **18 mois à 6 ans, jusqu’à 25 kg**. La réservation est recommandée, sous réserve de disponibilité. Pour un nourrisson, prévoyez votre propre équipement adapté.

## Quel budget prévoir pour les entrées?

L’office de tourisme du Pays des Herbiers publie les tarifs Noël 2026 suivants pour des billets datés réservés à l’avance:

- **Un jour:** 42 € par adulte et 31 € par enfant.
- **Deux jours:** 72 € par adulte et 52 € par enfant.

Le tarif enfant concerne les **3 à 11 ans inclus**. L’entrée est gratuite avant 3 ans. Pour bénéficier de cette grille anticipée, la réservation doit être effectuée au moins 72 heures avant la visite, sous réserve de disponibilité.

Pour deux adultes et deux enfants de 3 à 11 ans, cela représente **146 € pour une journée ou 248 € pour deux jours**, hors repas et hébergement. La deuxième journée ajoute donc 102 € de billets au budget familial.

Vérifiez le montant correspondant à votre date avant paiement, particulièrement pour une visite début janvier. L’existence d’une grille intitulée « Noël 2027 » ne permet pas, à elle seule, de conclure qu’elle s’applique dès le 1er janvier 2027.

Pour une seule journée, vous pouvez consulter le [billet 1 jour au Puy du Fou sur Tiqets](https://www.tiqets.com/fr/activites-attractions-les-epesses-c180481/billets-pour-puy-du-fou-billet-d-entree-p979891/). Vérifiez que votre date de Noël est proposée et comparez le montant total pour toute la famille. L’offre consultée est **non remboursable et non modifiable**: fixez votre journée et votre éventuelle nuit avant de réserver.

## Une nuit pour profiter du soir sans prolonger la route

Dormir à proximité peut être utile si vous souhaitez rester jusqu’aux spectacles nocturnes et que le trajet de retour est long. Cette nuit peut simplement faciliter la fin de journée, sans imposer un deuxième jour dans le parc.

Deux jours permettent en revanche de répartir davantage les spectacles et d’adapter les visites à la météo. Si vous envisagez les hôtels du Puy du Fou, leur calendrier diffère de celui du parc: le guide officiel exclut les nuits des **24 et 25 décembre 2026 ainsi que du 3 janvier 2027**.

À proximité, l’Hôtel Omnubo Collection propose des chambres familiales pour quatre personnes. Vous pouvez consulter les [chambres familiales de l’Omnubo sur Booking.com](https://www.booking.com/hotel/fr/omnubo.fr.html) en renseignant les dates et l’âge de chaque enfant. Comparez le prix avec ou sans petit-déjeuner et vérifiez les conditions d’annulation avant de coordonner la chambre avec vos billets.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/puy-du-fou-en-famille-en-2026-combien-de-jours-quel-hotel-et-quel-budget-prevoir/ | Puy du Fou en famille en 2026: combien de jours, quel hôtel et quel budget prévoir | voyages | Les Epesses, Vendée, Pays de la Loire
- /articles/bons-plans/la-roche-sur-yon-en-famille-une-journee-gratuite-ou-a-petit-prix-meme-en-hiver/ | La Roche-sur-Yon en famille: une journée gratuite ou à petit prix, même en hiver | bons-plans | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | Noël à Nantes 2026: marché de Noël et Voyage en hiver en famille | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/sorties/historial-de-la-vendee-le-nouveau-musee-des-enfants-vaut-il-la-sortie/ | Historial de la Vendée: le nouveau musée des enfants vaut-il la sortie? | sorties | Les Lucs-sur-Boulogne, Vendée, Pays de la Loire
- /articles/vie-pratique/vendee-sans-voiture-avec-des-enfants-ou-est-ce-vraiment-pratique/ | Vendée sans voiture avec des enfants: où est-ce vraiment pratique? | vie-pratique | La Roche-sur-Yon, Vendée, Pays de la Loire
- /articles/evenements/ci-t-as-la-trouille-2026-a-saint-jean-de-monts-que-faire-et-que-reserver/ | Ci t’as la trouille 2026 à Saint-Jean-de-Monts: que faire et que réserver ? | evenements | Saint-Jean-de-Monts, Vendée, Pays de la Loire
- /articles/maison/jardin-familial-en-vendee-que-planter-et-preparer-a-l-automne/ | Jardin familial en Vendée: que planter et préparer à l’automne ? | maison | Vendée, Pays de la Loire
- /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | Marché de Noël de Mulhouse 2026 en famille: horaires, étoffe et animations | evenements | Mulhouse, Haut-Rhin, Grand Est
- /articles/evenements/noel-2026-au-puy-du-fou-en-famille-spectacles-et-visite-en-hiver/ | Noël 2026 au Puy du Fou en famille: spectacles et visite en hiver | evenements | Les Epesses, Vendée, Pays de la Loire
- /articles/parentalite/lieux-d-accueil-enfants-parents-en-vendee-ou-aller-avec-un-tout-petit/ | Lieux d'accueil enfants-parents en Vendée: où aller avec un tout-petit ? | parentalite | Vendée, Pays de la Loire
- /articles/cuisine/mogettes-de-vendee-en-famille-quatre-repas-simples-et-les-bonnes-cuissons/ | Mogettes de Vendée en famille: quatre repas simples et les bonnes cuissons | cuisine | Vendée, Pays de la Loire
- /articles/sorties/aquarium-de-vendee-en-famille-des-poissons-de-nos-cotes-aux-mers-tropicales/ | Aquarium de Vendée en famille: des poissons de nos côtes aux mers tropicales | sorties | Talmont-Saint-Hilaire, Vendée, Pays de la Loire
- /articles/activites/o-fun-park-en-famille-en-basse-saison-2026-activites-tarifs-et-ages/ | O'Fun Park en famille en basse saison 2026: activités, tarifs et âges | activites | Le Bernard, Vendée, Pays de la Loire
- /articles/voyages/noirmoutier-avec-des-enfants-faut-il-garder-la-voiture-sur-l-ile/ | Noirmoutier avec des enfants: faut-il garder la voiture sur l'île? | voyages | Noirmoutier-en-l'Île, Vendée, Pays de la Loire
- /articles/bons-plans/ile-d-yeu-en-famille-les-bons-plans-2026-pour-payer-moins/ | Île d'Yeu en famille: les bons plans 2026 pour payer moins | bons-plans | L'Île-d'Yeu, Vendée, Pays de la Loire
- /articles/evenements/manger-les-images-au-mucem-avec-les-enfants-des-8-ans/ | « Manger les images » au Mucem avec les enfants dès 8 ans | evenements | Marseille, Bouches-du-Rhône, Provence-Alpes-Côte d’Azur
- /articles/evenements/festival-de-l-illusion-a-deauville-2027-le-spectacle-de-magie-en-famille/ | Festival de l'illusion à Deauville 2027: le spectacle de magie en famille | evenements | Deauville, Calvados, Normandie
- /articles/evenements/luminiscence-a-lille-en-famille-preparer-sa-soiree-a-la-treille/ | Luminiscence à Lille en famille: préparer sa soirée à la Treille | evenements | Lille, Nord, Hauts-de-France
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/medievales-de-provins-2027-en-famille-dates-billets-et-conseils/ | Médiévales de Provins 2027 en famille: dates, billets et conseils | evenements | Provins, Seine-et-Marne, Île-de-France
- /articles/evenements/spectacles-pour-enfants-a-nantes-en-fevrier-2027-que-choisir-pendant-les-vacances/ | Spectacles pour enfants à Nantes en février 2027: que choisir pendant les vacances ? | evenements | Nantes, Loire-Atlantique, Pays de la Loire
- /articles/evenements/cite-immersive-des-fables-a-paris-decouvrir-la-fontaine-en-famille/ | Cité immersive des Fables à Paris: découvrir La Fontaine en famille | evenements | Paris, Paris, Île-de-France

### Historique Radar lié

- opportunity | /articles/evenements/marche-de-noel-de-mulhouse-2026-en-famille-dates-etoffe-et-parcours-avec-les-enfants/ | 2026-10-19T09:37:22.517Z
- opportunity | /articles/evenements/noel-a-nantes-2026-marche-gratuit-ou-visite-guidee-du-voyage-en-hiver/ | 2026-10-24T15:27:41.430Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
