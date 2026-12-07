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
title: "Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver"
subtitle: Deux ou trois jours en Savoie, avec des activités adaptées à l'âge des enfants et un budget sans surprise
summary: "Piste de luge à Doucy, bouées sur neige à Valmorel, balades et cinéma: préparez un séjour familial sans skier, selon l'âge et la météo."
slug: valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver
status: published
publishedAt: 2026-11-15T01:00:35+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Les Avanchers-Valmorel
  department: Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|les-avanchers-valmorel|valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver|2026
  keywords:
    - Valmorel sans ski avec enfants
    - Doucy luge famille
    - snowtubing Valmorel
image:
  src: /images/articles/2026/11/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver.webp
  alt: La place du Morel et le front de neige de Valmorel en hiver, en Savoie
sources:
  - title: Valmorel - Piste de luge Gulli à Doucy
    url: https://www.valmorel.com/piste-de-luge-doucy-aventures/
  - title: Valmorel - Espace luge de Doucy
    url: https://www.valmorel.com/espace-luge-de-doucy/
  - title: Valmorel Le Grand Domaine - Snowtubing hiver
    url: https://skipass.valmorel.com/fr/snowtubing-hiver
  - title: Pays d'Albertville - Snowtubing
    url: https://www.pays-albertville.com/fiches/snowtubing/
  - title: Valmorel - Activités hors ski
    url: https://www.valmorel.com/les-activites-hors-ski/
affiliate:
  enabled: true
  type: travel
  destination: Les Avanchers-Valmorel
radar:
  schemaVersion: 1
  phase: 1
  mode: refresh
  targetPath: src/routes/articles/voyages/(2026)/(11)/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/index.md
  targetSha: 6b689dd52ad0769ed4cb648a88e07b888611f669
  targetUrl: /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/
  decision: Choisir entre luge gratuite, piste Gulli et snowtubing selon l'âge et la taille de chaque enfant, connaître le coût complet des remontées et rejoindre les deux stations sans voiture.
  affiliationPotential: Conserver les hébergements existants à Valmorel (Booking.com et Abritel, pages accessibles et pertinentes), en conseillant le secteur selon l'activité; aucun billet snowtubing ou piste Gulli pertinent sur GetYourGuide, Tiqets ou Klook vérifié. Renvoi à la billetterie officielle pour les forfaits piétons et le snowtubing.
  gsc:
    retrievedAt: 2026-12-06T09:42:36.910Z
    dataThrough: 2026-12-04
    signal: uncertain
    basis: "Visibilité récente : 24 impressions sur trois jours, puis 5 sur les trois derniers jours consolidés; cause non établie. Diagnostic sur 0 requête(s) comparable(s) : cause de la baisse non établie; vérifier une lacune éditoriale indépendante."
    peakStart: 2026-11-28
    peakEnd: 2026-11-30
    recentStart: 2026-12-02
    recentEnd: 2026-12-04
    peakImpressions: 24
    recentImpressions: 5
    commonQueries: 0
    positionDelta: null
    impressionRatio: 0.333
    focusQueries:
      - location luge doucy
      - snowtubing valmorel
      - en hiver
      - parent ou chef de famille organisant un séjour à la montagne pour un groupe aux besoins variés. compare les destinations selon la facilité de réservation, les activités pour enfants, la qualité du ski ou du vtt, les services sur place, la sécurité et le rapport entre variété d’offres et simplicité logistique. où emmener mes enfants à la montagne en hiver sans skier avec des activités ludiques et des parcs pour enfants
---

## Mission retenue
Actualiser utilement le guide Valmorel–Doucy sans ski pour l'hiver 2026-2027, en complétant les choix pratiques et le budget des familles. Il ne s'agit pas de rafraîchir la date pour elle-même.

## Pourquoi cette mission
Les premiers candidats à forte chute d'impressions (kig ha farz, bibliothèques de Rouen) viennent d'être améliorés, et le guide de la Vallée des Saints répond déjà aux recherches sur la durée, les tarifs et le stationnement depuis son refresh du 21 novembre. Le signal GSC de Valmorel (24 puis 5 impressions sur trois jours) reste `uncertain`: aucune perte de classement démontrée. Une lacune indépendante, vérifiée sur les sites de l'office de tourisme et du domaine skiable, subsiste: prix des pass piétons et liaison gratuite entre Doucy et Valmorel, décisifs pour choisir une sortie sans ski et sans voiture.

## Décision du lecteur
Savoir quelle activité est accessible à chaque enfant, si la famille a besoin d'une remontée mécanique payante, quel budget prévoir et comment organiser les déplacements entre Doucy et Valmorel sans véhicule.

## Faits à traiter
- Préserver les données utiles déjà publiées: piste Gulli de 2,4 km (dès 3 ans avec adulte; seul si plus de 10 ans et plus de 1,25 m), location obligatoire d'une luge homologuée, casque obligatoire, espace luge gratuit à Doucy; snowtubing dès 1,25 m, gants obligatoires, 16,80 € par personne ou 14,80 € dès trois forfaits, pack piéton + 30 minutes à 27,50 €; météo, hébergements, itinéraire familial, photographies et crédits.
- Ajouter les **pass piétons 2026-2027**, qui donnent notamment accès à Combelouvière et Planchamp: journée adulte 18,90 €, enfant de 5 à 12 ans 15,30 €; forfait piéton Tribu-famille à partir de trois pass achetés ensemble: 16,80 € adulte et 13,80 € enfant. Distinguer ces tarifs d'un aller-retour éventuel et du pack snowtubing; vérifier les modalités pour les moins de 5 ans et l'accès effectif à la piste avant d'affirmer un budget total.
- Expliquer **la Ligne des Cimes**, navette gratuite entre Doucy et Valmorel, annoncée du 19 décembre 2026 au 10 avril 2027 avec quatre allers-retours quotidiens. Avertir que les horaires détaillés sont à confirmer pour le jour de visite, notamment le retour du soir. Distinguer cette liaison du Vallée'BUS payant et des navettes depuis Moûtiers.
- Corriger la fin de saison du snowtubing: le site de l'exploitant consulté actuellement annonce le **10 avril 2027**, et non le 31 mars figurant dans l'article; ouverture le 19 décembre, du mercredi au dimanche sous réserve de météo. Le site de l'office de tourisme affiche le 18 décembre: citer cette divergence et privilégier l'exploitant pour la réservation.
- Comparer sur un exemple familial simple les choix réellement faisables: espace luge gratuit, Gulli (remontée + location et casque), snowtubing (forfait adapté avec montée). Ne pas inventer le prix de location d'une luge ni prétendre que le pass journée est toujours l'option la moins chère.

## Sources de départ
- Exploitant des remontées, tarifs publics hiver 2026-2027: https://skipass.valmorel.com/fr/tarifs-forfaits-valmorel
- Exploitant, snowtubing et pack piéton: https://skipass.valmorel.com/fr/snowtubing-hiver
- Office de tourisme, liaison Doucy–Valmorel et autres navettes: https://www.valmorel.com/guide-et-infos-pratiques/navettes/
- Office de tourisme, piste Gulli: https://www.valmorel.com/piste-de-luge-doucy-aventures/
- Office de tourisme, espace luge gratuit: https://www.valmorel.com/espace-luge-de-doucy/
- Office de tourisme, fiche snowtubing: https://www.valmorel.com/snowtubing/

## Affiliation
Conserver les liens déjà présents vers les locations familiales sur Abritel (https://www.abritel.fr/d/famille/31679/valmorel) et les hébergements Booking.com (https://www.booking.com/accommodation/city/fr/valmorel.fr.html), sans prix inventés ni promesse de disponibilité. Aucune offre de billetterie affiliée correspondant à Gulli/snowtubing n'a été vérifiée; employer l'exploitant officiel pour réserver ces prestations.

## Continuations internes
- Vérifier les prix au moment de la rédaction et ne pas additionner deux fois la montée de Planchamp lorsque le pack inclut déjà la télécabine.
- Ne pas présenter la navette comme un service à fréquence élevée: quatre allers-retours par jour imposent de préparer les trajets et le retour.
- Conserver les parties existantes sur la sécurité et le séjour; ajouter seulement les éléments qui améliorent la décision, sans refaire un guide général de la montagne.

## Article source exact à préserver et améliorer

Chemin: src/routes/articles/voyages/(2026)/(11)/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/index.md

---
title: "Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver"
subtitle: Deux ou trois jours en Savoie, avec des activités adaptées à l'âge des enfants et un budget sans surprise
summary: "Piste de luge à Doucy, bouées sur neige à Valmorel, balades et cinéma: préparez un séjour familial sans skier, selon l'âge et la météo."
slug: valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver
status: published
publishedAt: 2026-11-15T01:00:35+01:00
updatedAt: null
category: voyages
readingTime: 4
location:
  city: Les Avanchers-Valmorel
  department: Savoie
  region: Auvergne-Rhône-Alpes
topic:
  key: voyages|les-avanchers-valmorel|valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver|2026
  keywords:
    - Valmorel sans ski avec enfants
    - Doucy luge famille
    - snowtubing Valmorel
image:
  src: "/images/articles/2026/11/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver.webp"
  alt: "La place du Morel et le front de neige de Valmorel en hiver, en Savoie"
sources:
  - title: Valmorel - Piste de luge Gulli à Doucy
    url: https://www.valmorel.com/piste-de-luge-doucy-aventures/
  - title: Valmorel - Espace luge de Doucy
    url: https://www.valmorel.com/espace-luge-de-doucy/
  - title: Valmorel Le Grand Domaine - Snowtubing hiver
    url: https://skipass.valmorel.com/fr/snowtubing-hiver
  - title: Pays d'Albertville - Snowtubing
    url: https://www.pays-albertville.com/fiches/snowtubing/
  - title: Valmorel - Activités hors ski
    url: https://www.valmorel.com/les-activites-hors-ski/
affiliate:
  enabled: true
  type: travel
  destination: Les Avanchers-Valmorel
---
<!-- article-image-credit -->
*Photo: [Florian Pépellin](https://commons.wikimedia.org/wiki/File:Place_du_Morel_et_front_de_neige_Valmorel_en_hiver_(f%C3%A9vrier_2026).JPG) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image recadrée).*
<!-- /article-image-credit -->

Pas besoin de skier pour profiter de la neige en famille à Valmorel et à Doucy, en Savoie. Entre une longue piste de luge, des descentes en bouée, des promenades et des activités au chaud, deux ou trois jours peuvent suffire pour changer d'air. Mais les deux stations ne proposent pas les mêmes activités: avant de réserver, vérifiez surtout l'âge et la taille des enfants, le coût des remontées et les conditions d'enneigement.

## Doucy: une piste de luge de 2,4 km dès 3 ans

<!-- article-image-body:01 -->

![Vue hivernale du sommet du Cheval Noir depuis le télésiège de Combelouvière, sans montrer la piste de luge](/images/articles/2026/11/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver-body-01.webp)

*Photo: [Rémih](https://commons.wikimedia.org/wiki/File:Cheval_Noir_summit_@_T%C3%A9l%C3%A9si%C3%A8ge_de_Combelouvi%C3%A8re.jpg) - [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) via Wikimedia Commons (image redimensionnée).*

<!-- /article-image-body:01 -->

La piste Gulli, aussi appelée Doucy Aventures, part du sommet de la télécabine de Combelouvière. Ses **2,4 km** alternent portions tranquilles et passages plus rapides. Les enfants peuvent descendre **dès 3 ans accompagnés d'un adulte**. Pour descendre seuls, la fiche officielle exige **plus de 10 ans et plus de 1,25 m**. Une luge accueille deux personnes au maximum.

Le **casque est obligatoire**, ainsi que la **location d'une luge homologuée auprès des commerçants**. L'accès à la piste est gratuit, mais il faut payer le forfait piéton ou de ski nécessaire pour emprunter la télécabine, puis la location du matériel. La [fiche officielle de la piste Gulli](https://www.valmorel.com/piste-de-luge-doucy-aventures/) annonce une ouverture du **18 décembre 2026 au 10 avril 2027**, sous réserve d'enneigement.

Pour les tout-petits, [l'espace luge de Doucy](https://www.valmorel.com/espace-luge-de-doucy/), au cœur de la station, est gratuit et annoncé éclairé jusqu'à 20 h. C'est une solution distincte de la grande descente, à pratiquer sous la surveillance d'un adulte.

## Valmorel: le snowtubing à partir de 1,25 m

Au sommet de la télécabine de Planchamp, vers 1 900 m d'altitude, deux pistes permettent de glisser dans de grandes bouées gonflables. Un tapis roulant facilite les remontées entre les descentes.

Le snowtubing est accessible **à partir de 1,25 m**, sans exception d'âge annoncée. Chaque personne dispose de sa propre bouée, même si plusieurs bouées peuvent être reliées. Les **gants sont obligatoires**, le casque vivement recommandé et l'activité interdite aux femmes enceintes.

Pour l'hiver 2026-2027, l'exploitant affiche **16,80 € les 30 minutes**, ou **14,80 € par personne pour l'achat groupé d'au moins trois forfaits**. Il annonce aussi une formule comprenant la montée piétonne en télécabine de Planchamp et 30 minutes de snowtubing à **27,50 € par personne**. Attention: sa page présente également des encarts promotionnels à d'autres prix, sans cohérence avec le tableau tarifaire. **Vérifiez le prix réellement proposé au moment de l'achat**, notamment si vous avez besoin de la télécabine.

Les dates divergent également selon les sources: [l'exploitant](https://skipass.valmorel.com/fr/snowtubing-hiver) annonce **du 19 décembre 2026 au 31 mars 2027, du mercredi au dimanche de 11 h à 16 h**, tandis que le [Pays d'Albertville](https://www.pays-albertville.com/fiches/snowtubing/) indique **du 18 décembre 2026 au 10 avril 2027**. Pour réserver une journée, retenez les informations confirmées directement par l'exploitant et contrôlez l'ouverture du jour: la météo peut entraîner une fermeture sans préavis.

## Des alternatives pour les plus jeunes et les jours de mauvais temps

Si un enfant mesure moins de 1,25 m, ne prévoyez pas de snowtubing pour lui. Les espaces luge des villages sont plus adaptés à une première découverte de la neige. L'[office de tourisme de Valmorel](https://www.valmorel.com/les-activites-hors-ski/) présente aussi des promenades, des sorties en raquettes accompagnées et le cinéma Le Studio.

Pour les raquettes, demandez à l'accompagnateur la durée, la difficulté et l'âge minimum du parcours. Avec un bébé ou une poussette, vérifiez l'état des chemins: neige, glace et pentes peuvent limiter les déplacements. En cas de vent fort ou de mauvaise visibilité, le cinéma peut remplacer une activité extérieure, selon les séances programmées.

## Un séjour de deux ou trois jours sans forfait de ski

**Jour 1: découverte du village.** Installez-vous, repérez les commerces de location et profitez d'un espace luge proche du logement. Cette première sortie permet d'adapter la suite à la fatigue et au froid.

**Jour 2: une grande activité de glisse.** Choisissez la piste Gulli à Doucy si les enfants remplissent les conditions d'âge et disposent de l'équipement exigé. Optez plutôt pour le snowtubing à Valmorel si chaque participant mesure au moins 1,25 m. Les deux activités se trouvent dans des secteurs différents: mieux vaut en choisir une et prendre le temps d'en profiter.

**Jour 3, en option: balade ou raquettes.** Gardez une activité au chaud en solution de repli si les installations ferment. Aucun forfait de ski de plusieurs jours n'est nécessaire pour suivre ce programme.

## Où dormir et quel budget prévoir?

Pour un séjour de plusieurs nuits, comparez les [locations familiales à Valmorel sur Abritel](https://www.abritel.fr/d/famille/31679/valmorel) ou les [hébergements à Valmorel sur Booking.com](https://www.booking.com/accommodation/city/fr/valmorel.fr.html). Un logement près de Planchamp facilite l'accès au snowtubing; à Doucy, vous serez mieux placés pour la piste Gulli. Vérifiez les trajets entre les secteurs avant de réserver, surtout sans voiture.

Au prix du logement et des déplacements, ajoutez les **remontées mécaniques**, la **location de luge homologuée et du casque** à Doucy, ou le **billet de snowtubing avec l'accès à Planchamp** à Valmorel. Le choix d'un espace luge gratuit plutôt que d'une grande descente payante en remontées peut changer sensiblement le budget d'une famille.

Avant de partir, consultez les ouvertures annoncées par les exploitants, les prévisions météo et les modalités de réservation. Prévoyez des vêtements chauds, des gants et des chaussures adaptées à la neige.

## Contexte éditorial ciblé pour le maillage et les doublons

### Articles proches préparés mécaniquement

- /articles/voyages/les-rousses-en-hiver-avec-des-enfants-ski-luge-et-sorties-sans-neige/ | Les Rousses en hiver avec des enfants: ski, luge et sorties sans neige | voyages | Jura, Bourgogne-Franche-Comté
- /articles/sorties/les-menuires-sans-ski-en-famille-luges-piscines-et-balades-en-hiver/ | Les Menuires sans ski en famille: luges, piscines et balades en hiver | sorties | Les Belleville, Savoie, Auvergne-Rhône-Alpes
- /articles/parentalite/montchavin-les-coches-avec-un-bebe-garderie-horaires-et-sejour-d-hiver/ | Montchavin-Les Coches avec un bébé: garderie, horaires et séjour d'hiver | parentalite | Montchavin-Les Coches, Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/pont-d-espagne-en-hiver-avec-des-enfants-luge-raquettes-et-acces-depuis-cauterets/ | Pont d’Espagne en hiver avec des enfants: luge, raquettes et accès depuis Cauterets | voyages | Cauterets, Hautes-Pyrénées, Occitanie
- /articles/voyages/super-besse-en-famille-premiers-skis-et-activites-sans-ski-en-hiver-2026-2027/ | Super-Besse en famille: premiers skis et activités sans ski en hiver 2026-2027 | voyages | Besse-et-Saint-Anastaise, Puy-de-Dôme, Auvergne-Rhône-Alpes
- /articles/voyages/samoens-en-famille-cet-hiver-un-premier-sejour-a-la-neige-avec-ou-sans-ski/ | Samoëns en famille cet hiver: un premier séjour à la neige avec ou sans ski | voyages | Samoëns, Haute-Savoie, Auvergne-Rhône-Alpes
- /articles/sorties/visiter-l-abbaye-de-fontenay-avec-des-enfants-meme-en-hiver/ | Visiter l'abbaye de Fontenay avec des enfants, même en hiver | sorties | Marmagne, Côte-d'Or, Bourgogne-Franche-Comté
- /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | SnowWorld Amnéville en famille: luge, bouées ou ski ? | activites | Amnéville, Moselle, Grand Est
- /articles/voyages/valmorel-et-doucy-sans-ski-avec-des-enfants-luge-snowtubing-et-sejour-d-hiver/ | Valmorel et Doucy sans ski avec des enfants: luge, snowtubing et séjour d'hiver | voyages | Les Avanchers-Valmorel, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/sculptures-sur-glace-et-neige-a-valloire-en-janvier-2027/ | Sculptures sur glace et neige à Valloire en janvier 2027 | evenements | Valloire, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | Noël 2026 à Chambéry en famille: marchés, Père Noël et ateliers | evenements | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/chambery-en-famille-un-week-end-entre-elephants-et-sciences/ | Chambéry en famille: un week-end entre éléphants et sciences | voyages | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/bons-plans/ski-a-aussois-en-famille-en-2026-2027-forfaits-et-budget/ | Ski à Aussois en famille en 2026-2027: forfaits et budget | bons-plans | Aussois, Savoie, Auvergne-Rhône-Alpes
- /articles/cuisine/visiter-une-cooperative-de-beaufort-avec-des-enfants-a-val-cenis/ | Visiter une coopérative de Beaufort avec des enfants à Val Cenis | cuisine | Val Cenis, Savoie, Auvergne-Rhône-Alpes
- /articles/maison/emprunter-un-broyeur-a-grand-chambery-electrique-ou-thermique-que-choisir/ | Emprunter un broyeur à Grand Chambéry: électrique ou thermique, que choisir? | maison | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | Carte OKAY Savoie 2026-2027: comment obtenir et utiliser les 80 € du collégien | vie-pratique | Chambéry, Savoie, Auvergne-Rhône-Alpes
- /articles/activites/croisiere-a-chanaz-en-famille-tarifs-2026-duree-et-conseils/ | Croisière à Chanaz en famille: tarifs 2026, durée et conseils | activites | Chanaz, Savoie, Auvergne-Rhône-Alpes
- /articles/evenements/grand-bivouac-2026-a-albertville-en-famille-preparer-sa-journee-au-festival/ | Grand Bivouac 2026 à Albertville en famille: préparer sa journée au festival | evenements | Albertville, Savoie, Auvergne-Rhône-Alpes
- /articles/voyages/deux-jours-a-cayenne-en-famille-maisons-creoles-musees-et-marche/ | Deux jours à Cayenne en famille: maisons créoles, musées et marché | voyages | Cayenne, Guyane, Guyane
- /articles/voyages/a-bouillante-rejoindre-les-ilets-pigeon-en-kayak-avec-ses-enfants/ | À Bouillante, rejoindre les îlets Pigeon en kayak avec ses enfants | voyages | Bouillante, Guadeloupe, Guadeloupe
- /articles/voyages/saint-malo-avec-des-ados-le-jeu-de-piste-dans-le-sillage-du-corsaire/ | Saint-Malo avec des ados: le jeu de piste Dans le sillage du Corsaire | voyages | Saint-Malo, Ille-et-Vilaine, Bretagne
- /articles/voyages/le-hameau-duboeuf-en-famille-collections-cinemas-et-spectacle-de-la-gare/ | Le Hameau Dubœuf en famille: collections, cinémas et spectacle de la Gare | voyages | Romanèche-Thorins, Saône-et-Loire, Bourgogne-Franche-Comté

### Historique Radar lié

- refresh | /articles/vie-pratique/carte-okay-savoie-2026-2027-comment-obtenir-et-utiliser-les-80-du-collegien/ | 2026-10-06T08:50:37.159Z
- opportunity | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-01T09:37:48.790Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-11-17T01:29:09.873Z
- refresh | /articles/evenements/noel-2026-a-chambery-en-famille-marche-village-ou-fabrique-de-noel/ | 2026-12-01T18:35:36.741Z
- refresh | /articles/bons-plans/ski-a-aussois-en-famille-en-2026-2027-forfaits-et-budget/ | 2026-11-08T10:32:11.067Z
- refresh | /articles/activites/snowworld-amneville-en-famille-luge-bouees-ou-ski/ | 2026-11-09T17:37:32.610Z

### Phases 2 et 3

Écris `radar-request.md` avec `action: advance`, uniquement les métadonnées éditoriales réellement ajoutées ou modifiées et le corps complet de l'article. **Ne recopie pas les métadonnées inchangées et n'ajoute aucun bloc `radar`.** Le script normalise la syntaxe sûre de la requête, reprend mécaniquement les autres métadonnées et le bloc Radar de la phase précédente, puis incrémente la phase.

Pour un refresh, le script conserve de lui-même les champs protégés de l'article source. Pour une opportunity, il conserve la catégorie, le territoire et le slug choisis en phase 1.

En phase 3 seulement, ajoute `radarReview` avec `summary`, `sources` et, pour un refresh, `regressionCheck`. Une seule correction factuelle vérifiée peut être suffisante.

## Écriture autorisée

N'effectue aucune plomberie Git. Ne crée, ne nomme et ne supprime aucune branche Radar; ne choisis aucun SHA; ne modifie aucun fichier de DevWeb13/fam-space-qwik.

Écris uniquement radar-request.md sur la branche main de DevWeb13/fam-space-actions-bridge selon le format fourni dans ce runtime. Le workflow GitHub se charge du reste. Une fois cette requête écrite, termine le passage.
