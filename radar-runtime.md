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

Utilise des sources directement responsables. Les sources utilisées figurent dans `sources` et sont liées dans le corps lorsqu'elles ne concurrencent pas une offre partenaire. Dans le frontmatter de l'article, `sources` est **une liste d'objets** avec `title` et `url` (et éventuellement `accessedAt` au format YYYY-MM-DD), jamais une liste d'URL seules. Ne pas confondre avec `radarReview.sources` de la phase 3, qui contient uniquement des URL. Aucun H1, tableau Markdown ou section Sources.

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

### Vérification des hébergements et repli Booking.com

**Obligatoire à chaque phase qui sélectionne, ajoute ou revérifie un hébergement**, y compris pour un lien déjà présent dans un article. Un refus de consultation automatisée de Booking.com n'est ni une preuve de lien cassé ni une raison de renoncer à la vérification.

1. Essaie la fiche partenaire exacte. Si l'accès direct est bloqué (antirobot, 403, challenge ou page illisible), **passe immédiatement à la recherche web** : recherche le nom exact de l'établissement avec la ville et `site:booking.com/hotel/`, puis l'URL ou le slug de la fiche. Compare les résultats pour identifier **le même établissement**, pas seulement un homonyme.
2. À partir de la fiche retrouvée, vérifie les éléments utiles à la décision familiale : identité et adresse, capacité, chambres et couchages, équipements enfants/cuisine/parking, éventuelle caution et conditions particulières. Si un point décisif est ambigu, recoupe-le avec le site de l'établissement, un office de tourisme ou une autre fiche fiable. Une ancienne page indexée ne suffit pas à confirmer une condition susceptible d'avoir changé.
3. **Tarifs par dates, disponibilités et conditions de réservation ou d'annulation :** ne les affirme comme vérifiés que si une consultation actuelle et autorisée les établit réellement. Sinon, conserve une formulation conditionnelle invitant à vérifier à la réservation. Ne prétends pas avoir testé l'attribution d'une commission si le suivi du lien ne peut pas être contrôlé.
4. Si l'identité de la fiche ou un critère familial indispensable reste invérifiable après la recherche alternative, cherche **une autre offre partenaire pertinente et vérifiable**, sans conserver d'affirmation douteuse. En revanche, **ne remplace pas et ne supprime pas un hébergement pertinent uniquement parce que Booking.com refuse l'accès direct**.
5. Contrôle que l'URL retenue correspond bien à l'établissement décrit et préserve le lien partenaire existant lorsqu'il est pertinent. Utilise les sources officielles pour corroborer les faits, sans ajouter dans le corps un lien de réservation officiel concurrent lorsqu'un lien partenaire pertinent existe.

Dans le rapport, indique les vérifications **effectivement obtenues par le repli web**, et signale seulement les informations essentielles qui restent non confirmées. Ne répète pas « Booking.com bloque l'accès » comme unique bilan si la fiche a pu être retrouvée autrement. N'essaie pas de contourner techniquement les protections du site et n'exige aucun abonnement ou service supplémentaire.


Sélectionne seulement les liens internes réellement utiles et vérifie les routes avant usage. Lorsqu'une autre page Fam Space traite déjà correctement un sous-sujet, donne uniquement le contexte nécessaire puis renvoie vers cette page au lieu de refaire son contenu. Dans le texte public, oriente simplement le lecteur vers cette page sans commenter l'organisation éditoriale entre les articles. Le maillage doit prolonger la lecture et réduire les répétitions entre articles, pas seulement ajouter des liens.

Si du contenu temporaire est ajouté à un evergreen, utilise `reviewAt`; pour un événement pur, utilise `eventEndsAt`.

Soumets le résultat via `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées, puis le corps complet. **Ne recopie pas les métadonnées inchangées, aucun bloc `radar`, aucune branche et aucun SHA.** La plomberie mécanique conserve le reste, normalise la syntaxe de la requête et préserve le diagnostic GSC, la cible, le slug et les champs protégés.

## Candidat validé de la phase précédente

---
title: "Carnaval de Guyane 2027 en famille: préparer ses premières sorties"
subtitle: Défilés de rue, personnages traditionnels et conseils pratiques pour découvrir la fête avec les enfants.
summary: Quels défilés choisir pour découvrir le carnaval guyanais avec les enfants? Les repères culturels et pratiques pour préparer vos sorties en 2027.
slug: carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties
status: published
publishedAt: 2026-11-11T19:58:56+01:00
updatedAt: null
eventEndsAt: 2027-02-10
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: ""
  region: Guyane
topic:
  key: evenements|guyane|carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties|2026
  keywords:
    - carnaval de Guyane 2027
    - carnaval en famille
image:
  src: /images/articles/2026/11/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties.webp
  alt: Touloulous costumés défilant au carnaval de Cayenne en 2024
sources:
  - title: Les Ladies de l’EDSS, agenda du carnaval
    url: https://carnavalguyane.fr/agenda
  - title: Association KOUMAN, actualité du carnaval 2027
    url: https://kouman973.e-monsite.com/actualite/
  - title: Académie de Guyane, calendrier scolaire
    url: https://www.ac-guyane.fr/le-calendrier-scolaire-121444
  - title: Les Ladies de l’EDSS, le carnaval de rue
    url: https://carnavalguyane.fr/comprendre/rue
  - title: Ministère de la Culture, inventaire du carnaval de Guyane avec le Touloulou du bal paré-masqué
    url: https://www.culture.gouv.fr/fr/Media/Thematiques/Patrimoine-culturel-immateriel/Files/Fiches-inventaire-du-PCI/Le-carnaval-de-Cayenne-avec-le-touloulou-du-bal-pare-masque
  - title: Les Ladies de l’EDSS, personnages traditionnels
    url: https://carnavalguyane.fr/comprendre/personnages
  - title: Assurance Maladie, protéger du bruit son bébé et son enfant
    url: https://www.ameli.fr/assure/sante/themes/bruit-sante/proteger-du-bruit-son-bebe-et-son-enfant
affiliate:
  enabled: true
  type: travel
  destination: Guyane
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/evenements/(2026)/(11)/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/index.md
  targetSha: 2cbf302c4ec4f27d158c801eb4c413eaa96a0fc6
  targetUrl: /articles/evenements/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/
  decision: Choisir, pour une première sortie en famille au carnaval de Guyane 2027, quelle parade communale datée viser selon le week-end et l'âge des enfants, en distinguant les horaires communiqués des départs encore probables ou à confirmer.
  affiliationPotential: "Conserver le lien Booking.com existant vers l'Eclipse Belle Etoile Appart'hôtel à Cayenne, revérifié par repli web le 20 décembre 2026 sur le site officiel de l'établissement : suites et appartements jusqu'à 4 personnes (lit king size et canapé-lit double), cuisine équipée, lit bébé sur demande ; disponibilités, tarifs et conditions d'annulation à formuler au conditionnel, à vérifier à la réservation."
  gsc:
    retrievedAt: 2026-12-20T00:53:51.095Z
    dataThrough: 2026-12-18
    signal: needs_query_check
    basis: Baisse d'impressions possible; cause non établie, diagnostic par requêtes à effectuer.
    peakStart: 2026-11-29
    peakEnd: 2026-12-05
    recentStart: 2026-12-12
    recentEnd: 2026-12-18
    peakImpressions: 322
    recentImpressions: 179
    commonQueries: null
    positionDelta: null
    impressionRatio: null
    focusQueries:
      - carnaval de Guyane 2027
      - carnaval en famille
---

## Mission retenue
Refresh de l'article « Carnaval de Guyane 2027 en famille : préparer ses premières sorties », publié le 11 novembre 2026. L'article donne les repères culturels et pratiques, mais il a été écrit quand les programmes de rue 2027 étaient incomplets : il ne donne aucune date de parade communale. Le calendrier des parades est désormais communiqué commune par commune.

## Pourquoi cette mission
Les candidats en chute rapide du snapshot ont déjà été rafraîchis les 19 et 20 décembre (Saint-Malo, La Barben, Crozant, Planétarium, Loches, Moufl'et Compagnie, Dinosaures de Marseille mis à jour le 19 au soir) ou écartés faute de fait nouveau (Reims, tarifs inchangés ; Deauville, complet). Parmi les autres baisses significatives, le carnaval de Guyane est le seul dont l'information décisive a réellement changé depuis la publication : les dates des parades 2027 sont maintenant connues, à trois semaines du lancement, alors que l'article dit encore que les programmes « restent incomplets ».

## Décision du lecteur
Permettre à une famille de choisir son week-end et sa parade : une cavalcade de commune en journée pour une première sortie avec de jeunes enfants, ou une grande parade communale datée, en sachant quels horaires sont communiqués et lesquels restent à confirmer avant de prendre la route.

## Faits à traiter
À intégrer, d'après le calendrier 2027 publié par l'association KOUMAN (source déjà citée par l'article, relue le 20 décembre 2026) :
- Saison du samedi 9 janvier (arrivée du Roi Vaval, élection de la Reine) au mercredi des Cendres 10 février 2027 ; cinq week-ends seulement.
- Premières cavalcades de rue en communes le dimanche 10 janvier, généralement à partir de 15 h/16 h, puis le dimanche 17 janvier.
- Samedi 23 janvier : carnaval d'Armire An Tan Lontan à Rémire-Montjoly, parade de 17 h (départ du gymnase du collège A. Dédé) à 22 h via la mairie, selon le communiqué du 8 septembre 2026.
- Dimanche 24 janvier : cavalcades et parade de Saint-Laurent-du-Maroni.
- Samedi 30 janvier : parade de Mana, 15 h à 22 h.
- Dimanche 31 janvier : parade de Kourou, thème « L'éternelle Kourou en Guyane » (rouge, blanc et or), départ probable à 15 h au front de mer : horaire à présenter comme probable, pas comme confirmé.
- Samedi 6 février : parade de Macouria, quartier de Soula, thème « Voyage au coeur de l'Amazonie », départ 15 h à confirmer.
- Dimanche 7 février : parade de Cayenne ; jours gras les 8, 9 et 10 février.
- Avertissement de la source à conserver : les modifications de calendrier sont fréquentes et la communication tardive, vérifier avant de prendre la route.
À préserver : les repères sur les personnages (Bobi, Jé farin, coupeurs de cannes), la distinction bals parés-masqués nocturnes / sorties familiales, les conseils bruit et pauses, les vacances scolaires de l'académie de Guyane à partir du 6 février, et le lien interne vers le zoo-refuge de Macouria. Retirer la mention datée « Au 11 novembre 2026, les programmes de rue consultés restent incomplets » devenue fausse.

## Sources de départ
- Association KOUMAN, calendrier du carnaval 2027 : https://kouman973.e-monsite.com/actualite/
- Les Ladies de l'EDSS, agenda du carnaval : https://carnavalguyane.fr/agenda
- Académie de Guyane, calendrier scolaire : https://www.ac-guyane.fr/le-calendrier-scolaire-121444
- Ministère de la Culture, fiche inventaire du carnaval de Cayenne (déjà citée dans l'article).

## Affiliation
Conserver l'hébergement Booking.com existant à Cayenne (Eclipse Belle Etoile Appart'hôtel), pertinent pour les familles qui prolongent la parade de Cayenne ou enchaînent plusieurs week-ends. Revérifié par repli web le 20 décembre 2026 : le site officiel de l'établissement confirme des suites et appartements jusqu'à 4 personnes avec lit king size, canapé-lit double et cuisine équipée, lit bébé sur demande. Ne pas affirmer de tarif ni de disponibilité ; rappeler de vérifier l'accès au logement pendant les fermetures de rues. Aucune offre de billets partenaire naturelle pour des parades de rue.

## Continuations internes
- L'article zoo-refuge de Guyane à Macouria, déjà lié, prend le relais pour une journée nature en complément, sans le redévelopper.
- L'article Carnaval de Guadeloupe 2027 reste le pendant antillais ; ne pas mélanger les deux calendriers.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/evenements/(2026)/(11)/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties/index.md

---
title: "Carnaval de Guyane 2027 en famille: préparer ses premières sorties"
subtitle: Défilés de rue, personnages traditionnels et conseils pratiques pour découvrir la fête avec les enfants.
summary: Quels défilés choisir pour découvrir le carnaval guyanais avec les enfants? Les repères culturels et pratiques pour préparer vos sorties en 2027.
slug: carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties
status: published
publishedAt: 2026-11-11T19:58:56+01:00
updatedAt: null
eventEndsAt: 2027-02-10
category: evenements
readingTime: 4
publicationOrigin: region
location:
  city: ""
  department: ""
  region: Guyane
topic:
  key: evenements|guyane|carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties|2026
  keywords:
    - carnaval de Guyane 2027
    - carnaval en famille
image:
  src: "/images/articles/2026/11/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties.webp"
  alt: "Touloulous costumés défilant au carnaval de Cayenne en 2024"
sources:
  - title: Les Ladies de l’EDSS, agenda du carnaval
    url: https://carnavalguyane.fr/agenda
  - title: Association KOUMAN, actualité du carnaval 2027
    url: https://kouman973.e-monsite.com/actualite/
  - title: Académie de Guyane, calendrier scolaire
    url: https://www.ac-guyane.fr/le-calendrier-scolaire-121444
  - title: Les Ladies de l’EDSS, le carnaval de rue
    url: https://carnavalguyane.fr/comprendre/rue
  - title: Ministère de la Culture, inventaire du carnaval de Guyane avec le Touloulou du bal paré-masqué
    url: https://www.culture.gouv.fr/fr/Media/Thematiques/Patrimoine-culturel-immateriel/Files/Fiches-inventaire-du-PCI/Le-carnaval-de-Cayenne-avec-le-touloulou-du-bal-pare-masque
  - title: Les Ladies de l’EDSS, personnages traditionnels
    url: https://carnavalguyane.fr/comprendre/personnages
  - title: Assurance Maladie, protéger du bruit son bébé et son enfant
    url: https://www.ameli.fr/assure/sante/themes/bruit-sante/proteger-du-bruit-son-bebe-et-son-enfant
affiliate:
  enabled: true
  type: travel
  destination: Guyane
---
<!-- article-image-credit -->
*Photo: [G.Mannaerts](https://commons.wikimedia.org/wiki/File:Carnaval_Cayenne_2024_touloulou.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

En Guyane, le carnaval se découvre au passage des groupes costumés et des musiciens dans les rues de plusieurs communes. Pour les enfants, c’est l’occasion de regarder les chorégraphies, d’écouter les percussions et de rencontrer des personnages qui racontent l’histoire du territoire. Pour une première sortie en 2027, quelques repères culturels et un programme adapté au rythme familial permettent de profiter de la fête.

## Les dates annoncées pour 2027

Le portail associatif des Ladies de l’EDSS annonce une saison du **9 janvier au 10 février 2027** dans son [agenda du carnaval](https://carnavalguyane.fr/agenda). Au 11 novembre 2026, les programmes de rue consultés restent incomplets: cette période ne confirme pas les dates, les horaires et les parcours de chaque parade.

L’[association KOUMAN](https://kouman973.e-monsite.com/actualite/) distingue d’ailleurs les dates ayant fait l’objet d’une communication de celles déduites des habitudes carnavalesques. Avant de fixer un déplacement pour une grande parade, recherchez donc l’annonce de la commune ou de son organisateur.

Pour les familles scolarisées sur le territoire, les [vacances de carnaval de l’académie de Guyane](https://www.ac-guyane.fr/le-calendrier-scolaire-121444) commencent le **samedi 6 février 2027 après la classe**, avec une reprise le jeudi 18 février au matin. Elles recouvrent la fin de la saison annoncée, mais pas les premières semaines de festivités.

## Pour commencer, choisir un défilé de rue

<!-- article-image-body:01 -->

![Participants costumés de la Grande Parade du carnaval de Kourou en Guyane](/images/articles/2026/11/carnaval-de-guyane-2027-en-famille-preparer-ses-premieres-sorties-body-01.webp)

*Photo: [Lebrouillard](https://commons.wikimedia.org/wiki/File:Grande_Parade_de_Kourou_-_Guyane.JPG) - [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

Le [carnaval de rue](https://carnavalguyane.fr/comprendre/rue) réunit des groupes qui préparent leurs costumes, leurs musiques et leurs chorégraphies pendant plusieurs mois. Percussions, cuivres et instruments à cordes accompagnent leur passage. On peut venir les regarder sans intégrer un groupe. Pour défiler avec l’un d’eux, prenez contact avec ses responsables.

Avec de jeunes enfants, privilégiez un rendez-vous dont le programme confirme un passage en journée. Regardez aussi la durée du trajet et les possibilités de pause: une cavalcade proche peut être un meilleur premier choix qu’une grande parade exigeant beaucoup d’attente et un long retour.

Les **bals parés-masqués** offrent une autre expérience. La [fiche patrimoniale du ministère de la Culture](https://www.culture.gouv.fr/fr/Media/Thematiques/Patrimoine-culturel-immateriel/Files/Fiches-inventaire-du-PCI/Le-carnaval-de-Cayenne-avec-le-touloulou-du-bal-pare-masque) décrit ces rendez-vous nocturnes en dancing, où le Touloulou, femme costumée et masquée, préserve son anonymat et invite les cavaliers à danser. Une annonce de bal ne désigne donc pas nécessairement une animation familiale. Vérifiez les conditions d’admission auprès de l’établissement concerné.

## Trois personnages à reconnaître avec les enfants

Le carnaval guyanais s’enracine dans l’histoire créole du territoire, marquée par l’esclavage et nourrie de traditions diverses. Ses personnages offrent une façon d’aborder cette mémoire avec les enfants.

Quelques silhouettes à repérer, sans garantie de les croiser à chaque sortie:

- **Bobi** est couvert de toile de jute et traditionnellement accompagné d’un dompteur.
- **Jé farin** se reconnaît à son costume blanc, à son long cornet et à son tablier. Son nom signifie « jet de farine ».
- **Les coupeurs et coupeuses de cannes** rappellent l’esclavage et la coupe manuelle de la canne à sucre, comme l’explique la présentation des [personnages traditionnels des Ladies de l’EDSS](https://carnavalguyane.fr/comprendre/personnages).

Ces repères peuvent amorcer une conversation pendant le défilé. Si un masque impressionne votre enfant, laissez-le observer à distance, sans l’obliger à s’approcher.

## Trouver une place pour regarder et faire une pause

Avant de partir, consultez le programme communal ou contactez l’organisateur pour connaître **l’horaire prévu dans le secteur choisi**, plutôt que la seule heure de départ. Repérez également les restrictions de circulation, les toilettes et un endroit où vous pourrez vous éloigner du passage des groupes.

Avec une poussette ou un besoin d’accès sans marche, demandez quel point d’observation convient réellement. Les sources consultées ne confirment pas encore les aménagements d’accessibilité des défilés de 2027.

Le bruit mérite aussi d’être anticipé. Pour les sorties musicales bruyantes, l’[Assurance Maladie recommande un casque antibruit adapté à l’âge de l’enfant](https://www.ameli.fr/assure/sante/themes/bruit-sante/proteger-du-bruit-son-bebe-et-son-enfant). Évitez de vous installer près des enceintes et prévoyez des pauses au calme.

Emportez de quoi boire, une collation et une protection contre une averse. Gardez la possibilité de repartir après quelques passages: une première découverte peut rester courte.

## Dormir à Cayenne si la sortie prolonge la journée

Une nuit sur place peut être utile si le retour est long ou si vous souhaitez assister à plusieurs manifestations pendant le week-end. Attendez toutefois de connaître les horaires et les parcours avant de choisir votre adresse.

Pour une étape dans le centre de Cayenne, l’[Eclipse Belle Etoile Appart’hôtel](https://www.booking.com/hotel/gf/eclipse-apartment.fr.html) propose notamment une suite familiale avec cuisine, pratique pour préparer un repas entre deux sorties. Renseignez le nombre d’enfants et leur âge pour vérifier que le logement proposé convient à votre famille, puis consultez les disponibilités et les conditions d’annulation aux dates retenues. L’établissement demande de communiquer l’heure d’arrivée à l’avance.

Vérifiez aussi **l’accès au logement pendant les fermetures de rues**. Une adresse centrale peut faciliter les pauses à pied tout en compliquant l’arrivée en voiture. Demandez où stationner et comment rejoindre l’hébergement avec vos bagages.

Si vous prolongez le séjour avec une sortie consacrée à la faune guyanaise, nos conseils pour [visiter le zoo-refuge de Guyane à Macouria en famille](/articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/) vous aideront à préparer cette autre journée.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/evenements/carnaval-venitien-de-remiremont-2027-en-famille-preparer-sa-visite/ | Carnaval vénitien de Remiremont 2027 en famille: préparer sa visite | evenements | Remiremont, Vosges, Grand Est
- /articles/evenements/carnaval-de-guadeloupe-2027-preparer-une-premiere-sortie-avec-ses-enfants/ | Carnaval de Guadeloupe 2027: préparer une première sortie avec ses enfants | evenements | Guadeloupe
- /articles/parentalite/zoo-refuge-de-guyane-a-macouria-preparer-une-visite-en-famille/ | Zoo-refuge de Guyane à Macouria: préparer une visite en famille | parentalite | Macouria, Guyane, Guyane
- /articles/evenements/carnaval-2027-a-fort-de-france-preparer-une-premiere-sortie-en-famille/ | Carnaval 2027 à Fort-de-France: préparer une première sortie en famille | evenements | Fort-de-France, Martinique, Martinique
- /articles/voyages/saul-en-famille-preparer-un-sejour-au-coeur-de-la-foret-guyanaise/ | Saül en famille: préparer un séjour au cœur de la forêt guyanaise | voyages | Saül, Guyane, Guyane
- /articles/vie-pratique/louer-une-voiture-en-martinique-en-famille-bien-choisir-et-preparer-ses-trajets/ | Louer une voiture en Martinique en famille: bien choisir et préparer ses trajets | vie-pratique | Martinique
- /articles/evenements/carnaval-de-limoux-2027-en-famille-dates-fecos-et-conseils-pratiques/ | Carnaval de Limoux 2027 en famille: dates, Fécos et conseils pratiques | evenements | Limoux, Aude, Occitanie
- /articles/voyages/visiter-guedelon-avec-des-enfants-preparer-la-journee-en-2026/ | Visiter Guédelon avec des enfants: préparer la journée en 2026 | voyages | Treigny-Perreuse-Sainte-Colombe, Yonne, Bourgogne-Franche-Comté
- /articles/evenements/les-myceliades-a-montauban-en-famille-science-fiction-cinema-et-jeux-video-du-30-janvier-au-14-fevrier-2027/ | Les Mycéliades à Montauban en famille: science-fiction, cinéma et jeux vidéo du 30 janvier au 14 février 2027 | evenements | Montauban, Tarn-et-Garonne, Occitanie
- /articles/evenements/festival-du-cerf-volant-de-chatelaillon-plage-2027-en-famille/ | Festival du cerf-volant de Châtelaillon-Plage 2027 en famille | evenements | Châtelaillon-Plage, Charente-Maritime, Nouvelle-Aquitaine
- /articles/evenements/l-enjambee-creusoise-2027-a-bourganeuf-quelle-randonnee-choisir-en-famille/ | L’Enjambée Creusoise 2027 à Bourganeuf: quelle randonnée choisir en famille ? | evenements | Bourganeuf, Creuse, Nouvelle-Aquitaine
- /articles/evenements/magie-a-la-cite-des-sciences-decouvrir-les-illusions-en-famille-des-9-ans/ | Magie à la Cité des sciences: découvrir les illusions en famille dès 9 ans | evenements | Paris, Paris, Île-de-France
- /articles/evenements/les-rendez-vous-de-l-aventure-2027-a-lons-le-saunier-le-festival-en-famille/ | Les Rendez-Vous de l'Aventure 2027 à Lons-le-Saunier: le festival en famille | evenements | Lons-le-Saunier, Jura, Bourgogne-Franche-Comté
- /articles/evenements/grandes-medievales-d-andilly-2027-en-famille/ | Grandes Médiévales d’Andilly 2027 en famille | evenements | Andilly, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/gamers-assembly-2027-a-poitiers-visiter-le-festival-en-famille/ | Gamers Assembly 2027 à Poitiers: visiter le festival en famille | evenements | Poitiers, Vienne, Nouvelle-Aquitaine
- /articles/evenements/louise-nevelson-a-rodez-une-exposition-a-explorer-en-famille/ | Louise Nevelson à Rodez: une exposition à explorer en famille | evenements | Rodez, Aveyron, Occitanie
- /articles/evenements/carnaval-venitien-d-annecy-2027-en-famille-quel-jour-choisir/ | Carnaval vénitien d’Annecy 2027 en famille: quel jour choisir ? | evenements | Annecy, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/art-deco-au-madoi-une-exposition-a-decouvrir-en-famille-a-saint-louis/ | Art déco au MADOI: une exposition à découvrir en famille à Saint-Louis | evenements | Saint-Louis, La Réunion, La Réunion
- /articles/evenements/festival-plein-sens-a-charleville-mezieres-quels-spectacles-voir-en-famille-en-fevrier-2027/ | Festival Plein sens à Charleville-Mézières: quels spectacles voir en famille en février 2027 ? | evenements | Charleville-Mézières, Ardennes, Grand Est
- /articles/evenements/festival-travelling-2027-a-rennes-quelles-seances-choisir-avec-des-enfants/ | Festival Travelling 2027 à Rennes: quelles séances choisir avec des enfants? | evenements | Rennes, Ille-et-Vilaine, Bretagne
- /articles/evenements/ti-bwa-au-coeur-a-basse-terre-un-conte-musical-a-decouvrir-en-famille/ | Ti Bwa au cœur à Basse-Terre: un conte musical à découvrir en famille | evenements | Basse-Terre, Guadeloupe, Guadeloupe
- /articles/evenements/les-petits-as-2027-a-tarbes-en-famille-onze-jours-de-tennis-en-acces-gratuit/ | Les Petits As 2027 à Tarbes en famille: onze jours de tennis en accès gratuit | evenements | Tarbes, Hautes-Pyrénées, Occitanie

### Historique Radar lié

- Aucun historique lié.

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
