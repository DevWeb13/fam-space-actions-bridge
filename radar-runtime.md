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
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: Les démarches 2026-2027, les trajets autorisés par la carte et les solutions pour les familles éloignées d'un arrêt
summary: En Ariège, vérifiez le réseau scolaire de votre enfant, les frais d'inscription tardive et les aides possibles lorsque le domicile est mal desservi.
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Ariège
  region: Occitanie
topic:
  key: vie-pratique|ariege|transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile|2026
  keywords:
    - transport scolaire Ariège 2026-2027
    - car scolaire liO gratuit
    - aide individuelle transport scolaire Ariège
image:
  src: /images/articles/2026/11/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile.webp
  alt: Vue de la ville de Foix depuis son château, illustration géographique du département de l'Ariège sans représentation du transport scolaire
sources:
  - title: liO Occitanie - Transport scolaire régional
    url: https://www.lio-occitanie.fr/transport-scolaire
  - title: liO Occitanie - Inscriptions 2026-2027
    url: https://www.lio-occitanie.fr/inscription-transport-scolaire-2026
  - title: liO Occitanie - Carte scolaire et vacances 2026-2027
    url: https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/
  - title: liO Occitanie - FAQ transport scolaire
    url: https://www.lio-occitanie.fr/faq-transport-scolaire/
  - title: liO Occitanie - Contact et aide
    url: https://www.lio-occitanie.fr/contact-et-aide/
  - title: liO Occitanie - Annuaire des services régionaux des mobilités
    url: https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md
  targetSha: 2bfcb14b30bf245515c86f2dcac2854119f55bdc
  targetUrl: /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/
  decision: Identifier le bon organisme selon le domicile et l'établissement, puis déposer le dossier ou demander l'aide individuelle sans attendre inutilement.
  affiliationPotential: Aucune affiliation naturelle pour cette démarche administrative.
  gsc:
    retrievedAt: 2026-11-30T06:32:01.254Z
    dataThrough: 2026-11-28
    signal: uncertain
    basis: "Visibilité récente : 32 impressions sur trois jours, puis 7 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-23
    peakEnd: 2026-11-25
    recentStart: 2026-11-26
    recentEnd: 2026-11-28
    peakImpressions: 32
    recentImpressions: 7
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.25
    focusQueries:
      - lio ariege
      - transport scolaire
      - transport scolaire foix
---

## Mission retenue
Actualiser le guide du transport scolaire en Ariège pour 2026-2027.

## Pourquoi cette mission
Premier candidat rapidDrop du snapshot. La cause de la baisse reste inconnue. Deux lacunes indépendantes sont vérifiées : le guide ne détaille pas les démarches propres à Foix-Varilhes et annonce encore le formulaire régional d'aide comme à venir, alors que la page liO affiche désormais son téléchargement.

## Décision du lecteur
Savoir auprès de quel organisme inscrire son enfant, quels frais et justificatifs prévoir, et comment demander une aide en l'absence de desserte.

## Faits à traiter
- Distinguer les élèves domiciliés et scolarisés dans les 42 communes de l'agglomération (établissements concernés, distance supérieure à 3 km) des élèves scolarisés hors agglomération, orientés vers la Région. Donner le portail local https://lagglo.montransportscolaire.net/transcol/web/ et le contact 05 34 09 09 39, transport-scolaire@agglo-pfv.fr.
- Préciser les justificatifs locaux (domicile de moins de trois mois, photo récente), les frais tardifs de 25 euros, le duplicata de 10 euros et les exceptions tarifaires locales (BTS, non ayants droit), sans les confondre avec les règles régionales.
- La page régionale affiche le téléchargement du formulaire d'aide 2026-2027 : vérifier son accès et les pièces et échéances exactes avant rédaction. Conserver les conditions de distance, la signature du chef d'établissement et le versement au troisième trimestre.
- Expliciter les conditions régionales de gratuité, notamment la sectorisation et l'usage régulier (70 % des trajets hebdomadaires). Conserver garde alternée, carte vacances, horaires, création d'arrêt, contacts et crédits existants. Vérifier la distinction entre carte régionale et locale, sans étendre les avantages liO à la carte locale sans preuve.

## Sources de départ
- https://www.lio-occitanie.fr/transport-scolaire
- https://www.agglo-foix-varilhes.fr/transports-scolaires/46/
- https://www.lio-occitanie.fr/faq-transport-scolaire/
- Conserver et revérifier les autres sources de l'article original.

## Affiliation
Aucune : démarche de service public.

## Continuations internes
Ne pas ajouter de liens vers d'autres départements sans utilité directe.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/vie-pratique/(2026)/(11)/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/index.md

---
title: "Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile"
subtitle: Les démarches 2026-2027, les trajets autorisés par la carte et les solutions pour les familles éloignées d'un arrêt
summary: En Ariège, vérifiez le réseau scolaire de votre enfant, les frais d'inscription tardive et les aides possibles lorsque le domicile est mal desservi.
slug: transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile
status: published
publishedAt: 2026-11-06T13:59:34+01:00
updatedAt: null
category: vie-pratique
readingTime: 4
location:
  city: ""
  department: Ariège
  region: Occitanie
topic:
  key: vie-pratique|ariege|transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile|2026
  keywords:
    - transport scolaire Ariège 2026-2027
    - car scolaire liO gratuit
    - aide individuelle transport scolaire Ariège
image:
  src: "/images/articles/2026/11/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile.webp"
  alt: "Vue de la ville de Foix depuis son château, illustration géographique du département de l'Ariège sans représentation du transport scolaire"
sources:
  - title: liO Occitanie - Transport scolaire régional
    url: https://www.lio-occitanie.fr/transport-scolaire
  - title: liO Occitanie - Inscriptions 2026-2027
    url: https://www.lio-occitanie.fr/inscription-transport-scolaire-2026
  - title: liO Occitanie - Carte scolaire et vacances 2026-2027
    url: https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/
  - title: liO Occitanie - FAQ transport scolaire
    url: https://www.lio-occitanie.fr/faq-transport-scolaire/
  - title: liO Occitanie - Contact et aide
    url: https://www.lio-occitanie.fr/contact-et-aide/
  - title: liO Occitanie - Annuaire des services régionaux des mobilités
    url: https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/
---
<!-- article-image-credit -->
*Photo: [Joan](https://commons.wikimedia.org/wiki/File:Foix.jpg) - [CC BY 3.0](https://creativecommons.org/licenses/by/3.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En Ariège, le transport scolaire régional liO peut permettre aux enfants de rejoindre gratuitement leur établissement, de la maternelle au lycée, sous conditions. Encore faut-il vérifier quel organisme dessert votre commune. Pour l'année 2026-2027, voici comment inscrire votre enfant, utiliser sa carte et demander une aide si aucun car ne passe à proximité.

## Vérifier d'abord le réseau compétent

Commencez par le [simulateur officiel de transport scolaire liO](https://www.lio-occitanie.fr/transport-scolaire). Selon votre domicile et l'établissement fréquenté, il vous oriente vers la Région ou vers un autre organisateur. C'est notamment important dans l'agglomération Pays de Foix-Varilhes, où les règles régionales ne s'appliquent pas automatiquement à toutes les situations.

Le simulateur donne une indication, pas une décision définitive. Seule l'instruction du dossier confirme l'éligibilité au transport régional et à sa gratuité.

## Gratuité et inscription tardive en 2026-2027

Le transport scolaire régional est **gratuit pour les élèves qui remplissent les conditions du règlement**. Les inscriptions et renouvellements étaient prévus du 15 juin au 31 juillet 2026. Depuis le 1er août, une **participation de 25 € par élève** est demandée pour toute inscription tardive. Il s'agit de frais liés au retard d'inscription, pas d'un abonnement mensuel.

Si votre enfant n'est pas encore inscrit, rendez-vous sur la [page officielle du transport scolaire](https://www.lio-occitanie.fr/transport-scolaire) pour accéder à la plateforme et déposer ou suivre son dossier. Après traitement, une première carte est envoyée au domicile; en cas de renouvellement, la carte existante peut être rechargée. La [notice d'inscription 2026-2027](https://www.lio-occitanie.fr/inscription-transport-scolaire-2026) confirme ces modalités.

En cas de **garde alternée**, une démarche de seconde carte existe. Déclarez les deux domiciles et faites vérifier les dessertes: les deux trajets ne sont pas automatiquement accordés.

## La carte sert aussi pendant les vacances

Pour les déplacements scolaires, l'abonnement couvre le trajet domicile-établissement attribué, à raison d'un aller-retour par jour pour les externes et demi-pensionnaires ou d'un aller-retour par semaine pour les internes, selon le calendrier scolaire.

Il permet aussi de voyager **gratuitement et sans limitation sur les lignes régulières de cars liO jusqu'au 31 août 2027**, y compris les week-ends et pendant les vacances. Cette possibilité ne concerne pas les cars réservés exclusivement au transport scolaire. Pour ces déplacements de loisirs, un enfant de moins de 11 ans doit être accompagné d'un adulte ou d'un membre de sa famille de plus de 15 ans. Ces règles ont été rappelées par [liO le 2 octobre 2026](https://www.lio-occitanie.fr/actualites/le-saviez-vous-labonnement-au-transport-scolaire-vous-permet-dutiliser-les-cars-lio-meme-en-vacances/).

Selon le circuit, la carte est en papier ou sans contact. Sur les véhicules équipés, la carte sans contact doit être validée; la carte papier doit être présentée lors des contrôles. Pour connaître l'horaire du car scolaire, recherchez la commune, le point de montée ou l'établissement dans la plateforme d'inscription plutôt que de consulter uniquement les horaires des lignes régulières.

## Aucun car ou arrêt à plus de 3 km: l'aide individuelle

Si vous devez conduire votre enfant faute de desserte adaptée, une **aide individuelle au transport** peut être accordée sous conditions. La Région prévoit notamment l'examen des situations où aucun service de transport n'est accessible, où l'arrêt le plus proche est à plus de 3 km du domicile ou où le dernier arrêt du trajet est à plus de 3 km de l'établissement.

Les demandes se font **entre octobre et mars**. La procédure annoncée consiste à remplir le formulaire dédié, le faire signer par le chef d'établissement puis l'adresser avec les justificatifs au service régional des mobilités avant la date indiquée. Au moment de cette vérification, la [page officielle liO](https://www.lio-occitanie.fr/transport-scolaire) indiquait toujours que le formulaire serait disponible prochainement. Si vous ne le trouvez pas, contactez le service plutôt que d'attendre la fin de la période de demande.

L'aide n'est pas automatique et son montant n'est pas garanti. Après instruction, la Région décide de la solution retenue ou de l'attribution d'une allocation. Si une allocation est accordée, son versement est annoncé en une seule fois au troisième trimestre de l'année scolaire.

Si votre difficulté vient de l'emplacement d'un arrêt existant, la demande de création d'un nouvel arrêt passe d'abord par **la mairie**, qui la transmet au service régional des mobilités. La [FAQ liO](https://www.lio-occitanie.fr/faq-transport-scolaire/) précise cette procédure.

## Qui contacter en Ariège?

Pour une inscription, un trajet, une carte ou une demande d'aide, contactez liO au **0 806 800 350** (service gratuit, coût d'un appel local) ou utilisez le [formulaire de contact](https://www.lio-occitanie.fr/contact-et-aide/).

Le service régional des mobilités de l'Ariège reçoit également les familles à la **Maison de Ma Région, 21 cours Gabriel-Fauré, 09122 Foix**. Selon l'[annuaire officiel](https://www.lio-occitanie.fr/contact-et-aide/lannuaire-des-services-regionaux-des-mobilites/), l'accueil physique est ouvert du lundi au vendredi de 8 h 30 à 12 h et de 13 h 30 à 17 h 30. L'accueil téléphonique local se termine à 16 h 30 l'après-midi. Vérifiez les horaires avant de vous déplacer.

Pour faciliter le traitement de votre demande, indiquez le domicile, l'établissement, la classe de l'élève et, si nécessaire, les deux adresses de garde alternée ou la distance jusqu'à l'arrêt le plus proche.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/vie-pratique/transport-scolaire-en-aveyron-que-faire-apres-la-date-limite-d-inscription/ | Transport scolaire en Aveyron: que faire après la date limite d'inscription ? | vie-pratique | Rodez, Aveyron, Occitanie
- /articles/vie-pratique/prendre-le-car-lio-dans-le-tarn-avec-des-enfants-tarifs-billets-et-reflexes-utiles/ | Prendre le car liO dans le Tarn avec des enfants: tarifs, billets et réflexes utiles | vie-pratique | Albi, Tarn, Occitanie
- /articles/vie-pratique/transport-scolaire-dans-l-eure-nomad-epn-ou-semo-quel-reseau-choisir/ | Transport scolaire dans l'Eure: NOMAD, EPN ou SEMO, quel réseau choisir ? | vie-pratique | Eure, Normandie
- /articles/bons-plans/packs-sites-touristiques-ariege-2026/ | Packs Ariège 2026: jusqu'à cinq sites au prix de trois | bons-plans | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/voyages/foix-comme-camp-de-base-en-ariege-chateau-labouiche-et-ax-les-thermes/ | Foix comme camp de base en Ariège: château, Labouiche et Ax-les-Thermes | voyages | Foix, Ariège, Occitanie
- /articles/vie-pratique/cars-lio-dans-l-herault-en-famille-billets-tram-et-poussettes/ | Cars liO dans l'Hérault en famille: billets, tram et poussettes | vie-pratique | Montpellier, Hérault, Occitanie
- /articles/voyages/tarascon-sur-ariege-en-famille-niaux-parc-de-la-prehistoire-ou-les-deux-quel-budget-prevoir/ | Tarascon-sur-Ariège en famille: Niaux, Parc de la Préhistoire ou les deux, quel budget prévoir | voyages | Tarascon-sur-Ariège, Ariège, Occitanie
- /articles/vie-pratique/transport-scolaire-remi-41-que-faire-apres-la-rentree/ | Transport scolaire Rémi 41: que faire après la rentrée ? | vie-pratique | Romorantin-Lanthenay, Loir-et-Cher, Centre-Val de Loire
- /articles/vie-pratique/transport-scolaire-en-ariege-gratuite-lio-inscription-et-aide-si-aucun-car-ne-dessert-votre-domicile/ | Transport scolaire en Ariège: gratuité liO, inscription et aide si aucun car ne dessert votre domicile | vie-pratique | Ariège, Occitanie
- /articles/activites/parc-animalier-de-lapenne-en-famille-a-pied-ou-avec-la-visite-en-tracteur/ | Parc animalier de Lapenne en famille: à pied ou avec la visite en tracteur ? | activites | Lapenne, Ariège, Occitanie
- /articles/evenements/foire-de-la-barguillere-a-foix-samedi-ou-dimanche-avec-des-enfants/ | Foire de la Barguillère à Foix: samedi ou dimanche avec des enfants ? | evenements | Foix, Ariège, Occitanie
- /articles/vie-pratique/location-de-velos-familiaux-a-bourg-en-bresse-tester-le-cargo-au-quotidien/ | Location de vélos familiaux à Bourg-en-Bresse: tester le cargo au quotidien | vie-pratique | Bourg-en-Bresse, Ain, Auvergne-Rhône-Alpes
- /articles/vie-pratique/transports-scolaires-optymo-dans-le-territoire-de-belfort-quelle-carte-choisir/ | Transports scolaires Optymo dans le Territoire de Belfort: quelle carte choisir ? | vie-pratique | Territoire de Belfort, Bourgogne-Franche-Comté
- /articles/vie-pratique/mediatheques-escales-dans-les-vosges-emprunter-des-livres-et-des-jeux-en-famille/ | Médiathèques Escales dans les Vosges: emprunter des livres et des jeux en famille | vie-pratique | Vosges, Grand Est
- /articles/vie-pratique/se-deplacer-en-famille-en-haute-saone-sans-voiture-au-quotidien/ | Se déplacer en famille en Haute-Saône sans voiture au quotidien | vie-pratique | Haute-Saône, Bourgogne-Franche-Comté
- /articles/vie-pratique/metz-en-famille-sans-voiture-train-bus-et-bagages/ | Metz en famille sans voiture: train, bus et bagages | vie-pratique | Metz, Moselle, Grand Est
- /articles/vie-pratique/ludotheques-en-sarthe-ou-jouer-et-emprunter-des-jeux-avec-les-enfants/ | Ludothèques en Sarthe: où jouer et emprunter des jeux avec les enfants ? | vie-pratique | Sarthe, Pays de la Loire
- /articles/vie-pratique/ludotheques-du-val-de-marne-ou-jouer-en-famille-et-emprunter-des-jeux/ | Ludothèques du Val-de-Marne: où jouer en famille et emprunter des jeux ? | vie-pratique | Val-de-Marne, Île-de-France
- /articles/vie-pratique/aides-caf-en-charente-maritime-financer-meubles-electromenager-et-ordinateur/ | Aides Caf en Charente-Maritime: financer meubles, électroménager et ordinateur | vie-pratique | Charente-Maritime, Nouvelle-Aquitaine
- /articles/vie-pratique/littoral-des-alpes-maritimes-en-famille-se-deplacer-sans-voiture/ | Littoral des Alpes-Maritimes en famille: se déplacer sans voiture | vie-pratique | Alpes-Maritimes, Provence-Alpes-Côte d’Azur
- /articles/vie-pratique/transaltitude-hiver-2026-2027-partir-a-la-neige-en-isere-sans-voiture/ | Transaltitude hiver 2026-2027: partir à la neige en Isère sans voiture | vie-pratique | Isère, Auvergne-Rhône-Alpes
- /articles/vie-pratique/ordi-lot-2026-2027-prix-demarches-et-delais-pour-les-familles/ | Ordi'Lot 2026-2027: prix, démarches et délais pour les familles | vie-pratique | Lot, Occitanie

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
