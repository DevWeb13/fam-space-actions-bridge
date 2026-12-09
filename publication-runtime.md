# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `vie-pratique`
- Description: Des repères concrets pour faciliter le quotidien des familles.
- Portée: locale
- Département: Puy-de-Dôme
- Région: Auvergne-Rhône-Alpes

## Brief du rédacteur en chef

## Sujet retenu
Transport scolaire dans le Puy-de-Dôme: profiter de Scolaire+ toute l'année. L'abonnement régional permet aux élèves inscrits de voyager au-delà de leur trajet scolaire, sans supplément sur les lignes éligibles. Angle: utiliser ce droit pendant les vacances et les week-ends.

## Besoin du lecteur
Identifier les bénéficiaires, activer la carte Oùra, obtenir les billets à zéro euro, préparer un trajet et comprendre les exclusions et le coût des accompagnants. Expliquer les démarches si la carte manque ou ne fonctionne pas.

## Valeur éditoriale
Droit valable du 1er septembre 2026 au 31 août 2027. Distinguer validation dans les cars Région et billet à zéro euro obligatoire pour les trajets occasionnels en TER et cars Région Express, avec carte Oùra chargée. Expliquer les exclusions (réseaux urbains, certaines lignes saisonnières, transport à la demande), les périmètres scolaires locaux et les limites du titre provisoire. Illustrer par un trajet régional concret dont les horaires seront vérifiés en rédaction, sans promettre de gratuité aux parents. Mentionner la gratuité T2C le week-end, dispositif distinct, hors jours fériés en semaine. Vérifier les tarifs et conditions 2026-2027 dans les documents officiels. Sujet durable et utile avant Noël. Aucun doublon dans les 14 articles récents. Autre candidat vérifié: gratuité T2C seule, moins riche et de portée plus étroite.

## Affiliation
Aucune offre pertinente identifiée. Recherches ciblées GetYourGuide, Tiqets et Klook pour le transport régional scolaire: aucune offre correspondant au droit Scolaire+ ou à son billet à zéro euro identifiée. Location de voiture, vols, transferts, vélo et consigne ne répondent pas à la démarche. Pas de séjour ni de destination touristique principale justifiant un hébergement. Conserver les liens institutionnels nécessaires.

## Sources de départ
- Région, inscriptions et fonctionnement: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/inscriptions-horaires-et-espace-transports-scolaires-du-puy-de-dome/
- Région, FAQ et conditions: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/contact-et-question-du-transport-scolaire-du-puy-de-dome/
- Région, règlements et tarifs 2026-2027: https://www.laregionvoustransporte.fr/transport-scolaire/transport-scolaire-du-puy-de-dome/infos-et-documents-du-transport-scolaire-du-puy-de-dome/
- Dépliant régional: https://storage.googleapis.com/is-wp-170-prod/uploads-prod/2026/06/cars_region_63_Depliant-puy-de-dome-famille-VF_2026-2027.pdf
- Oùra, réseau départemental: https://www.oura.com/?reseaux_de_transport=cars-region-puy-de-dome
- T2C, gratuité le week-end: https://www.t2c.fr/page/la-gratuite-les-samedis-et-dimanches

## Écrire l'article

Lis le brief, puis fais les recherches nécessaires auprès de sources officielles ou directement responsables. Le brief donne une direction, pas un plan obligatoire. S'il contient un angle trop étroit ou une mauvaise formulation, corrige-la sans changer le sujet.

Écris pour quelqu'un qui peut découvrir le sujet. Dans les premières lignes, donne le contexte indispensable: ce que c'est, où cela se trouve lorsque c'est pertinent, ce qu'on y fait ou y trouve et pourquoi cela peut intéresser une famille. Une ou deux phrases peuvent suffire pour un sujet déjà très connu. Si un nom local, touristique ou géographique n'est pas évident pour un lecteur extérieur au territoire, explique-le immédiatement ou remplace-le par une formulation plus claire.

Sélectionne l'information au lieu de l'épuiser. Garde ce qui aide réellement à comprendre, choisir, préparer ou éviter une mauvaise surprise. Renvoie vers la source pour les détails secondaires au lieu de recopier une page officielle.

Respecte l'intelligence du lecteur. Ne détaille pas un calcul ou un raisonnement évident qui n'aide aucune décision, mais conserve les comparaisons chiffrées lorsqu'elles apportent une information utile. Ne répète pas une information sous plusieurs formes.

Une information importante doit normalement apparaître une seule fois. L'introduction, les sections et la fin ne doivent pas redire la même chose. La structure doit découler du sujet, pas d'un gabarit, et une conclusion n'est pas obligatoire si elle ne fait que résumer ce qui vient d'être lu.

Il n'existe aucun objectif de longueur. Développe ce qui est utile au lecteur et arrête-toi lorsque le sujet est traité complètement, sans remplissage.

N'utilise pas de tableau Markdown: sur Fam Space, ils nuisent à la lecture sur téléphone. Pour une comparaison, préfère quelques paragraphes courts, une liste simple ou de petits blocs successifs.

Chaque source réellement utilisée doit apparaître naturellement dans le corps sous forme de lien Markdown au passage qu'elle documente. Recopie ces sources dans le frontmatter `sources`.

Vérifie seulement les informations pratiques pertinentes pour ce sujet: dates, horaires, tarifs, réservation, âges, accessibilité, poussettes, accès, transports, stationnement, équipements ou contacts. Ne transforme pas cette liste en checklist à remplir.

À cette phase, concentre-toi sur la qualité journalistique. La phase suivante s'occupera de l'affiliation et des liens internes.

## Format du candidat

Produis un article complet avec ce frontmatter, puis le corps Markdown après le second `---`:

```yaml
---
category: "<catégorie assignée>"
title: "Titre direct et informatif"
subtitle: "Précision différente du titre"
summary: "Résumé de 90 à 180 caractères"
keywords:
  - "mot-clé principal"
  - "mot-clé secondaire"
location:
  city: "Ville"
  department: "Département assigné"
  region: "Région assignée"
sources:
  - title: "Page officielle utilisée"
    url: "https://..."
---
```

La localisation doit correspondre au sujet : si l'article concerne tout le département, omets `city` ; n'invente pas de ville. Pour une affectation nationale, supprime entièrement `location`. Ajoute `eventEndsAt: "YYYY-MM-DD"` seulement lorsqu'une date de fin réelle rend le contenu obsolète après cette date. Une fermeture saisonnière d'un lieu ou d'une activité qui rouvre ensuite n'est pas une date de fin du sujet.

Ne crée pas de H1 dans le corps et ne crée pas de section `Sources`.

## Contexte mécanique du passage

- Phase préparée mécaniquement: 2/4
- L'affectation issue de la rotation est déjà fournie dans ce fichier.
- Les règles partenaires nécessaires sont intégrées directement lorsqu'elles sont utiles à la phase.
- Le travail validé de la phase précédente est intégré directement pour les phases 2 à 4.

Ce runtime est le seul fichier interne d'instructions à lire pour ce passage. Fais uniquement le travail éditorial ou de recherche demandé ci-dessous.

## Remettre le résultat

Toute la plomberie technique est gérée mécaniquement. Ne cherche aucune branche, aucun commit et aucun état Git. Ne modifie aucun fichier de DevWeb13/fam-space-qwik. Pour écrire publication-request.md sur main de DevWeb13/fam-space-actions-bridge, lis uniquement ce fichier avec GitHub afin d’obtenir son SHA courant s’il existe, puis remplace-le avec update_file en fournissant ce SHA. Si le fichier n’existe pas, crée-le avec create_file. Ne lis ni ne modifie aucun autre fichier pour cette opération.

Écris uniquement publication-request.md sur la branche main de DevWeb13/fam-space-actions-bridge avec le résultat éditorial demandé dans ce runtime. Le pipeline mécanique se charge de la phase, de la branche de travail, des commits, de la validation et de la suite du cycle.

Utilise:

~~~yaml
---
action: advance
---

<article complet demandé ci-dessus, frontmatter compris>
~~~

Rends toujours l'article complet, même si cette phase ne nécessite que peu de corrections. Une fois publication-request.md écrit, termine le passage.

## Rapport final

Reste factuel et court. Le rapport sert uniquement à contrôler le travail éditorial effectué pendant cette phase.

Indique le sujet et l'angle conservés, ce que l'article apporte concrètement, les principales informations couvertes, les sources utilisées et les éventuelles faiblesses du brief corrigées.
