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
title: "Électroménager en panne à Dijon: réparer ou acheter reconditionné"
subtitle: Du petit appareil à apporter en atelier au réfrigérateur à remplacer, les solutions dans l’agglomération dijonnaise.
summary: "Café réparation à Marsannay, dépannage à Longvic ou achat reconditionné: les coûts, délais et garanties à comparer dans l’agglomération dijonnaise."
slug: electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne
status: published
publishedAt: 2026-11-09T13:09:07+01:00
updatedAt: 2026-11-22T15:52:27.519Z
category: maison
readingTime: 6
publicationOrigin: region
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: maison|dijon|electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne|2026
  keywords:
    - réparation électroménager Dijon
    - électroménager reconditionné Marsannay
    - café réparation Marsannay
image:
  src: /images/articles/2026/11/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne.webp
  alt: Réparation collective d'un appareil électrique dans un Repair Café à Trèves, en Allemagne, illustration du principe d'un atelier de réparation.
sources:
  - title: "Les Répar’Acteurs de Marsannay: cafés réparation et fonctionnement"
    url: https://lesreparacteurs.fr/
  - title: "Envie Dijon: dépannage"
    url: https://dijon.envie.org/content/284-depannage
  - title: "Envie Dijon: magasins et ateliers"
    url: https://dijon.envie.org/magasins
  - title: "Envie Dijon: garantie et SAV"
    url: https://dijon.envie.org/content/285-garantie-envie
  - title: "ADEME: réparation de l’électroménager et Bonus Réparation"
    url: https://quefairedemesdechets.ademe.fr/reduction-des-dechets/reparation-objets/reparateur-electromenager/
  - title: "Service Public: garantie légale de conformité"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F11094
  - title: "Envie Dijon: livraison et installation"
    url: https://dijon.envie.org/content/279-livraison-installation
  - title: "Service Public: reprise des équipements électriques et électroniques"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F31955
  - title: "Ministère de l’Économie: conditions du Bonus Réparation (11 septembre 2026)"
    url: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche
  - title: "Envie Dijon: conditions du service de dépannage"
    url: https://dijon.envie.org/content/295-nos-services
affiliate:
  enabled: true
  type: travel
  destination: Dijon
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/maison/(2026)/(11)/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/index.md
  targetSha: a21a6e7e25b48f263fcfd0b62fe0f9af1f9f605e
  targetUrl: /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/
  decision: Choisir entre réparer, emprunter ou louer temporairement un appareil, ou acheter reconditionné, en connaissant les conditions de dépôt et les horaires réels des services à Dijon.
  affiliationPotential: Conserver uniquement le lien KAYAK vers les utilitaires à Dijon déjà présent, pour le transport d'un gros appareil lorsque cette option est utile; aucun hébergement ou autre produit voyage artificiel.
  gsc:
    retrievedAt: 2026-12-08T06:37:40.255Z
    dataThrough: 2026-12-06
    signal: uncertain
    basis: "Visibilité récente : 20 impressions sur trois jours, puis 2 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-11
    peakEnd: 2026-11-13
    recentStart: 2026-12-04
    recentEnd: 2026-12-06
    peakImpressions: 20
    recentImpressions: 2
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0
    focusQueries:
      - reparation four
      - réparation d'équipements électriques bourgogne-franche-comté
      - électroménager dijon
---

## Mission retenue
Compléter le guide de décision électroménager à Dijon par des informations pratiques vérifiées chez Envie, sans refaire les comparatifs, les coûts ou les garanties déjà expliqués.

## Pourquoi cette mission
L'article précise le téléphone et l'adresse de l'atelier Envie à Longvic, mais pas ses horaires complets ni son courriel. La page Envie « Nos services » présente aussi deux informations importantes absentes: l'atelier ne prend pas en charge les appareils déjà ouverts ou démontés, et Envie annonce un service de location d'électroménager en plus du prêt temporaire décrit. Ces compléments changent concrètement l'organisation d'une famille en panne. Les baisses GSC restent de cause non démontrée. Les prix de 2023 ne doivent pas être présentés comme une nouveauté.

## Décision du lecteur
Savoir quelle solution est adaptée à la panne et à l'urgence, à quel moment contacter ou déposer l'appareil, et quelles précautions prendre pour ne pas rendre le dépannage impossible.

## Faits à traiter
- Atelier de dépannage/SAV: 4 rue de Romelet, 21600 Longvic, téléphone 03 80 59 62 20, courriel enviedijon.atelier@envie.org. Horaires officiels: lundi, mardi, jeudi, vendredi 8h15-11h30 puis 12h30-16h15; mercredi 8h15-11h30; fermé samedi et dimanche. Distinguer les horaires du magasin de vente de Marsannay.
- Envie indique ne pas pouvoir dépanner un appareil déjà ouvert ou démonté. Expliquer cette limite avant d'orienter vers une tentative de démontage préalable, sans laisser croire qu'elle concerne les cafés réparation indépendants.
- La page « Nos services » annonce une possibilité de location d'électroménager. La présenter comme piste à demander à l'atelier pour traverser une panne ou une immobilisation longue, sans inventer prix, stock, conditions ni éligibilité au prêt. Conserver la distinction entre prêt temporaire annoncé avec caution et location commerciale.
- Conserver les comparaisons complètes entre réparation, bonus QualiRépar et remplacement, les prix et les réserves existantes, le droit à la garantie, la livraison et la reprise, ainsi que l'information sur les pièces d'occasion. Les grilles Envie datées de 2023 doivent rester explicitement à confirmer, tout comme les éventuels délais. Éviter les répétitions ou une réécriture sans bénéfice.
- La page KAYAK actuelle est bien consacrée à la location de fourgonnettes et utilitaires à Dijon; conserver le lien existant seulement dans son contexte logistique.

## Sources de départ
- Envie Dijon, ateliers et horaires: https://dijon.envie.org/magasins
- Envie Dijon, nos services et conditions de dépannage: https://dijon.envie.org/content/295-nos-services
- Envie Dijon, prix de diagnostic et main-d’œuvre: https://dijon.envie.org/content/284-depannage
- Envie Dijon, livraison et conditions affichées depuis 2023: https://dijon.envie.org/content/279-livraison-installation
- Ministère de l'Économie, Bonus Réparation, mise à jour 11 septembre 2026: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche

## Affiliation
Le comparateur KAYAK des utilitaires déjà présent correspond à un besoin secondaire réel lorsque la famille doit transporter un gros appareil. Aucun hébergement pertinent pour cette démarche locale: n'en ajouter aucun.

## Continuations internes
- Conserver le lien vers le guide existant de don et d'enlèvement d'électroménager à Dijon pour la fin de vie de l'appareil.
- Ne pas dupliquer les règles détaillées du Bonus Réparation au-delà de celles nécessaires pour comparer les coûts.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/maison/(2026)/(11)/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/index.md

---
title: "Électroménager en panne à Dijon: réparer ou acheter reconditionné"
subtitle: Du petit appareil à apporter en atelier au réfrigérateur à remplacer, les solutions dans l’agglomération dijonnaise.
summary: "Café réparation à Marsannay, dépannage à Longvic ou achat reconditionné: les coûts, délais et garanties à comparer dans l’agglomération dijonnaise."
slug: electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne
status: published
publishedAt: 2026-11-09T13:09:07+01:00
updatedAt: 2026-11-22T15:52:27.519Z
category: maison
readingTime: 6
publicationOrigin: region
location:
  city: Dijon
  department: Côte-d'Or
  region: Bourgogne-Franche-Comté
topic:
  key: maison|dijon|electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne|2026
  keywords:
    - réparation électroménager Dijon
    - électroménager reconditionné Marsannay
    - café réparation Marsannay
image:
  src: /images/articles/2026/11/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne.webp
  alt: Réparation collective d'un appareil électrique dans un Repair Café à Trèves, en Allemagne, illustration du principe d'un atelier de réparation.
sources:
  - title: "Les Répar’Acteurs de Marsannay: cafés réparation et fonctionnement"
    url: https://lesreparacteurs.fr/
  - title: "Envie Dijon: dépannage"
    url: https://dijon.envie.org/content/284-depannage
  - title: "Envie Dijon: magasins et ateliers"
    url: https://dijon.envie.org/magasins
  - title: "Envie Dijon: garantie et SAV"
    url: https://dijon.envie.org/content/285-garantie-envie
  - title: "ADEME: réparation de l’électroménager et Bonus Réparation"
    url: https://quefairedemesdechets.ademe.fr/reduction-des-dechets/reparation-objets/reparateur-electromenager/
  - title: "Service Public: garantie légale de conformité"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F11094
  - title: "Envie Dijon: livraison et installation"
    url: https://dijon.envie.org/content/279-livraison-installation
  - title: "Service Public: reprise des équipements électriques et électroniques"
    url: https://www.service-public.gouv.fr/particuliers/vosdroits/F31955
  - title: "Ministère de l’Économie: conditions du Bonus Réparation (11 septembre 2026)"
    url: https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche
  - title: "Envie Dijon: conditions du service de dépannage"
    url: https://dijon.envie.org/content/295-nos-services
affiliate:
  enabled: true
  type: travel
  destination: Dijon
---

<!-- article-image-credit -->
*Photo: [RaMa2016](https://commons.wikimedia.org/wiki/File:Repair_Caf%C3%A9_Trier_Reparatur.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Dans l’agglomération de Dijon, plusieurs solutions permettent de faire face à une panne d’électroménager: tenter une réparation avec des bénévoles, confier l’appareil à un professionnel ou le remplacer par un modèle reconditionné. Pour une famille, le choix dépend du coût total, mais aussi du temps pendant lequel on peut se passer du lave-linge ou du réfrigérateur.

Avant de contacter un atelier, photographiez la plaque portant la référence de l’appareil et notez les symptômes ou le code d’erreur. Retrouvez aussi la facture: si une garantie est encore en cours, adressez-vous d’abord au vendeur ou au service qui la prend en charge.

## Petit appareil transportable: réparer avec des bénévoles

À Marsannay-la-Côte, les cafés réparation des [Répar’Acteurs de Marsannay](https://lesreparacteurs.fr/) permettent de chercher une panne et de tenter une réparation avec des bénévoles. Les participants prennent part à l’intervention, sans avoir besoin de connaissances préalables.

Cette formule convient au petit électroménager. Les ateliers excluent les objets volumineux ou nécessitant une alimentation en eau ou en carburant: **n’y apportez pas un lave-linge ou un congélateur**.

La participation est gratuite, mais une pièce à remplacer peut rester à votre charge. Les bénévoles vous orientent pour la trouver. Prévoyez du temps sur place, sans compter sur une réparation systématique pendant la séance. Les enfants accompagnés sont bienvenus.

L’accès aux cafés réparation est généralement libre. Toutefois, le calendrier publié comporte des incohérences entre jours et dates: utilisez le formulaire du site pour faire confirmer la prochaine séance, son horaire et son adresse, en précisant l’appareil concerné.

## Gros électroménager: demander un devis et un délai

<!-- article-image-body:01 -->

![Réparation d'un lave-linge à deux cuves en Zambie, photographie illustrative sans lien avec Envie Dijon.](/images/articles/2026/11/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne-body-01.webp)

*Photo: [Silwimba Felix](https://commons.wikimedia.org/wiki/File:Washing_machine_repairs.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le [service de dépannage d’Envie Dijon](https://dijon.envie.org/content/284-depannage) accepte aussi les appareils achetés ailleurs. Il intervient sur les équipements de lavage, de cuisson et de froid, notamment les lave-linge, lave-vaisselle, fours et réfrigérateurs.

Le dépôt s’effectue à **l’atelier de Longvic, 4 rue de Romelet**, joignable au **03 80 59 62 20**. Ses [horaires d’ouverture](https://dijon.envie.org/magasins) diffèrent de ceux du magasin de vente: l’atelier est notamment fermé le mercredi après-midi et le week-end.

Envie affiche une prise en charge pour diagnostic de **50 € TTC par appareil**, payable au dépôt, puis établit un devis. Le tarif de main-d’œuvre annoncé est de **50 € TTC par heure**. Des pièces d’occasion peuvent être proposées lorsqu’elles sont disponibles.

La [page des services d’Envie Dijon](https://dijon.envie.org/content/295-nos-services) précise que les 50 € de diagnostic sont déduits du montant de la réparation si le devis est accepté et l’appareil réparable. Elle évoque aussi une déduction de 40 € sur l’achat d’un appareil d’au moins 180 €, dans les deux mois suivant le devis. Ces conditions figurent dans une documentation tarifaire ancienne: **faites-les confirmer avant le dépôt**, ainsi que le montant qui reste dû si vous refusez le devis.

Demandez également le coût de récupération à domicile et de retour si vous ne pouvez pas transporter l’appareil, ainsi que le délai prévisible selon la panne et la disponibilité des pièces. La documentation d’Envie mentionne un devis sous cinq jours ouvrables et, selon les appareils, un prêt temporaire de lave-linge ou de réfrigérateur/congélateur contre un chèque de caution de 230 €. Elle annonce aussi une garantie de six mois sur les réparations. Ces conditions figurent sur une page comportant des tarifs de 2023: vérifiez leur application actuelle et les modalités du prêt auprès de l’atelier. Pour comparer réparation et remplacement, retenez le coût final de la réparation après remise réellement applicable, les frais de transport et les dépenses éventuelles pendant l’immobilisation.

Si vous pouvez déplacer l’appareil avec de l’aide mais manquez d’un véhicule adapté, vous pouvez [comparer les locations d’utilitaires à Dijon sur KAYAK](https://www.kayak.fr/Dijon-Locations-de-Fourgonnette.9226.cvn.ksp). Vérifiez les dimensions utiles et comparez le coût total, carburant et trajets de dépôt puis de récupération compris, au transport proposé par l’atelier.

Sur sa [page consacrée au SAV](https://dijon.envie.org/content/285-garantie-envie), Envie mentionne une durée moyenne de réparation de sept à dix jours, selon l’approvisionnement en pièces. Ce repère ne garantit pas le délai de votre intervention. Pour un lave-linge, ajoutez les éventuelles dépenses de laverie au budget de réparation.

### Bonus Réparation: vérifier ce qui est réellement déduit

Envie Dijon annonce être labellisé QualiRépar. L’[ADEME indique un bonus de 50 € pour un lave-linge et de 25 € pour un réfrigérateur](https://quefairedemesdechets.ademe.fr/reduction-des-dechets/reparation-objets/reparateur-electromenager/), sous réserve d’éligibilité.

La réparation doit être réalisée par un professionnel labellisé sur un appareil éligible, hors garantie et non couvert par une assurance. La réduction est directement déduite de la facture: vous n’avez pas de demande de remboursement à effectuer.

**Attention: le diagnostic seul n’ouvre pas droit au bonus.** Le [ministère de l’Économie](https://www.economie.gouv.fr/particuliers/mes-droits-conso/bien-consommer/bonus-reparation-comment-ca-marche) précise également que le bonus ne peut être accordé lorsque la facture TTC de réparation est inférieure au montant du bonus. Ne soustrayez donc pas automatiquement 50 € des frais de diagnostic annoncés par Envie.

Le ministère indique qu’une majoration de **20 % du bonus** peut s’appliquer si une pièce issue de l’économie circulaire est utilisée pour une réparation éligible. Ce n’est pas une réduction systématique: demandez au réparateur de confirmer l’éligibilité de l’appareil, de la panne et des pièces, puis de faire apparaître le bonus effectivement appliqué sur le devis. Vous pourrez alors comparer le **reste à payer** avec un remplacement reconditionné.

## Remplacer un appareil: comparer le reconditionné à service égal

Le **magasin Envie de Marsannay-la-Côte, 4 route de Beaune**, est joignable au **03 80 59 96 80**. Ce [site de vente](https://dijon.envie.org/magasins) est distinct de l’atelier de dépannage à Longvic.

Pour un réfrigérateur à remplacer rapidement, demandez d’abord quels modèles sont disponibles et à quelle date ils peuvent être livrés. Comparez ensuite le prix livré à celui d’un appareil neuf de capacité et de consommation proches.

Venez avec les dimensions de l’emplacement et des passages jusqu’à la cuisine. Pour un réfrigérateur, vérifiez le volume utile, le sens d’ouverture des portes et la consommation annuelle en kWh. Choisissez une capacité adaptée au foyer plutôt que le plus grand modèle disponible.

Envie annonce une [garantie de 24 mois, pièces et main-d’œuvre](https://dijon.envie.org/content/285-garantie-envie), sur ses appareils d’occasion rénovés, à compter du retrait ou de la livraison. Sa page prévoit aussi des conditions tarifaires de déplacement du SAV et une option à souscrire à l’achat. Faites expliquer par écrit ce que cette option couvre.

**Ces conditions commerciales ne remplacent pas la garantie légale de conformité.** Celle-ci s’applique aussi aux appareils reconditionnés achetés auprès d’un professionnel. Lorsqu’une panne relève de cette garantie, la réparation ou le remplacement doit intervenir sans frais pour le consommateur, y compris les frais de livraison, comme le rappelle [Service Public](https://www.service-public.gouv.fr/particuliers/vosdroits/F11094).

## Livraison: préciser jusqu’où l’appareil sera transporté

La [grille de livraison affichée par Envie Dijon](https://dijon.envie.org/content/279-livraison-installation) distingue, en zone 1, **20 € en pied d’immeuble** et **40 € avec mise en service pour un appareil standard**. Cette grille porte toujours la date du 1er janvier 2023: faites confirmer le tarif actuel et la zone de votre adresse avant l’achat. Le service annonce une limite de déplacement de 25 km depuis l’atelier de Longvic.

Précisez l’étage, l’ascenseur, les passages étroits et les possibilités de stationnement. Les réfrigérateurs américains ou multiportes font l’objet de tarifs et de restrictions d’accès particuliers.

Pour la mise en service, les raccordements doivent être conformes et accessibles: les livreurs ne modifient pas l’installation du logement.

Prévoyez aussi la reprise de l’ancien appareil au moment de la commande. La [reprise gratuite lors d’un achat de remplacement](https://www.service-public.gouv.fr/particuliers/vosdroits/F31955) est prévue par la réglementation. Envie annonce cet enlèvement lors de la livraison, selon le principe du « 1 pour 1 »: faites-le inscrire au rendez-vous et rendez l’appareil facilement accessible.

Si vous devez vous séparer d’un appareil sans livraison d’un remplaçant, notre guide pour [donner ou faire enlever un appareil électroménager à Dijon](https://www.fam-space.fr/articles/maison/canape-matelas-ou-electromenager-a-dijon-donner-faire-enlever-ou-aller-en-dechetterie/) présente les solutions locales selon son état et vos possibilités de transport.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/maison/canape-matelas-ou-electromenager-a-dijon-donner-faire-enlever-ou-aller-en-dechetterie/ | Canapé, matelas ou électroménager à Dijon: donner, faire enlever ou aller en déchetterie ? | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | Meubles d'occasion en Meurthe-et-Moselle: où acheter, donner et réparer ? | maison | Meurthe-et-Moselle, Grand Est
- /articles/maison/repair-cafes-en-touraine-ou-faire-reparer-ses-objets-en-famille/ | Repair Cafés en Touraine: où faire réparer ses objets en famille ? | maison | Indre-et-Loire, Centre-Val de Loire
- /articles/maison/reparer-ses-objets-dans-l-herault-repair-cafes-et-bonus-reparation/ | Réparer ses objets dans l’Hérault: Repair Cafés et bonus réparation | maison | Hérault, Occitanie
- /articles/maison/donner-acheter-d-occasion-ou-reparer-dans-le-val-d-oise-cinq-adresses-utiles/ | Donner, acheter d’occasion ou réparer dans le Val-d’Oise: cinq adresses utiles | maison | Cergy, Val-d'Oise, Île-de-France
- /articles/maison/lit-superpose-ou-mezzanine-pour-un-enfant-les-verifications-avant-d-acheter/ | Lit superposé ou mezzanine pour un enfant: les vérifications avant d'acheter | maison
- /articles/cuisine/gouter-breton-aux-halles-des-lices-a-vannes-quoi-acheter-et-quand-venir/ | Goûter breton aux Halles des Lices à Vannes: quoi acheter et quand venir? | cuisine | Vannes, Morbihan, Bretagne
- /articles/maison/encombrants-a-bastia-ou-deposer-meubles-electromenager-et-dechets-verts/ | Encombrants à Bastia: où déposer meubles, électroménager et déchets verts | maison | Bastia, Haute-Corse, Corse
- /articles/activites/jeux-de-piste-a-dijon-en-famille-de-la-chouette-aux-enquetes-grandeur-nature/ | Jeux de piste à Dijon en famille: de la Chouette aux enquêtes grandeur nature | activites | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/a-pas-contes-2027-a-dijon-quels-spectacles-choisir-en-famille/ | À pas contés 2027 à Dijon: quels spectacles choisir en famille? | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | Électroménager en panne à Dijon: réparer ou acheter reconditionné | maison | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | Festival des Petits Explorateurs 2026 à Dijon: ateliers, horaires et tarifs | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | Marché de Noël 100 % Côte-d’Or à Dijon 2026: horaires, spectacles et Père Noël | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | Fête foraine de Dijon 2026: dates, horaires et budget avec les enfants | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/cuisine/a-beaune-fabriquer-sa-moutarde-en-famille-et-l-utiliser-en-cuisine/ | À Beaune, fabriquer sa moutarde en famille et l’utiliser en cuisine | cuisine | Beaune, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/voyages/week-end-dans-l-auxois-en-famille-chateau-de-bussy-rabutin-et-semur-en-auxois/ | Week-end dans l'Auxois en famille: château de Bussy-Rabutin et Semur-en-Auxois | voyages | Côte-d'Or, Bourgogne-Franche-Comté
- /articles/sorties/visiter-l-abbaye-de-fontenay-avec-des-enfants-meme-en-hiver/ | Visiter l'abbaye de Fontenay avec des enfants, même en hiver | sorties | Marmagne, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | Foire de Dijon 2026 avec les enfants: gratuités, ateliers et Ferme Côte-d'Or | evenements | Dijon, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/maison/composter-en-famille-dans-le-grand-reims-avec-ou-sans-jardin/ | Composter en famille dans le Grand Reims, avec ou sans jardin | maison | Marne, Grand Est
- /articles/maison/garder-sa-maison-fraiche-en-martinique-ombre-ventilation-et-brasseurs-d-air/ | Garder sa maison fraîche en Martinique: ombre, ventilation et brasseurs d'air | maison | Martinique, Martinique
- /articles/maison/composter-en-charente-maritime-quelles-solutions-avec-ou-sans-jardin/ | Composter en Charente-Maritime: quelles solutions avec ou sans jardin ? | maison | Charente-Maritime, Nouvelle-Aquitaine
- /articles/maison/composter-en-ariege-quelles-solutions-avec-ou-sans-jardin/ | Composter en Ariège: quelles solutions avec ou sans jardin ? | maison | Ariège, Occitanie

### Historique Radar lié

- refresh | /articles/maison/electromenager-en-panne-a-dijon-reparer-ou-acheter-reconditionne/ | 2026-11-22T15:52:27.624Z
- opportunity | /articles/evenements/festival-des-petits-explorateurs-2026-a-dijon-quels-ateliers-choisir-en-famille/ | 2026-10-30T03:27:02.483Z
- opportunity | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-10-25T17:34:53.718Z
- refresh | /articles/evenements/fete-foraine-de-dijon-2026-en-famille-horaires-maneges-et-budget/ | 2026-11-12T12:32:06.313Z
- opportunity | /articles/evenements/foire-de-dijon-2026-en-famille-dates-ateliers-animaux-et-gratuites/ | 2026-10-21T16:31:41.000Z
- opportunity | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-10-29T14:26:32.277Z
- refresh | /articles/evenements/marche-de-noel-100-cote-d-or-2026-a-dijon-samedi-ou-dimanche-avec-les-enfants/ | 2026-11-28T09:34:30.839Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-12T01:28:37.978Z
- refresh | /articles/maison/meubles-d-occasion-en-meurthe-et-moselle-ou-acheter-donner-et-reparer/ | 2026-11-27T17:41:58.650Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
