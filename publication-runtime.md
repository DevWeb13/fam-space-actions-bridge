# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `cuisine`
- Description: Des idées et conseils pour cuisiner simplement en famille.
- Portée: locale
- Département: Indre-et-Loire
- Région: Centre-Val de Loire

## Brief du rédacteur en chef

## Sujet retenu
Cuisine, Indre-et-Loire. « Poires tapées de Rivarennes: comment cuisiner cette spécialité tourangelle en famille ». Fruit entier séché puis aplati, spécialité locale utilisable toute l'année, notamment dans les plats mijotés d'hiver. Angle pratique: comprendre le produit, le choisir et le réhydrater, puis préparer un plat et un dessert sans alcool.

## Besoin du lecteur
Reconnaître les poires sèches et celles déjà réhydratées, savoir où les acheter, adapter les quantités à quatre personnes, anticiper le temps de préparation et proposer des recettes accessibles aux enfants.

## Valeur éditoriale
Expliquer le procédé local sans prétendre reproduire le séchage artisanal chez soi. Proposer une adaptation originale de volaille mijotée au bouillon et aux poires, puis un dessert simple aux poires réhydratées. Vérifier les indications de réhydratation auprès du fabricant, distinguer les variantes au vin des produits sans alcool, vérifier cuisson et conservation auprès des sources compétentes. Donner des quantités et étapes cohérentes sans prétendre avoir testé les recettes. Le sujet est durable et distinct des paniers des Halles de Tours et du pique-nique d'Amboise. Autres candidats: fouées garnies et tarte tourangelle au chèvre, moins distincts des précédents sujets de terroir.

## Affiliation
Aucune offre pertinente identifiée dans les recherches de cours de cuisine et visites sur les partenaires GetYourGuide, Tiqets, Klook, Wegotrip et KKday. Les ingrédients sont vendus directement par les producteurs; aucun partenaire alimentaire correspondant dans la liste. Sujet de cuisine à domicile, sans besoin naturel d'hébergement ni de transport. Ne pas ajouter de réservation touristique artificielle.

## Sources de départ
- Annuaire Terroir de Touraine, producteur de Rivarennes et points de vente: https://www.terroirdetouraine.fr/producteur/detail/Poire-Tapee-a-l-Ancienne/190.html
- Recette professionnelle de géline aux poires tapées et miel, à adapter sans alcool: https://www.terroirdetouraine.fr/recettes/detail/Geline-de-Touraine-aux-poires-tapees-de-Rivarennes-et-au-miel/68.html
- CHRU Tours, présentation du procédé et exemple d'utilisation culinaire: https://www.chu-tours.fr/wp-content/uploads/2020/01/Alchimie09-CHRUTours.pdf#page=16
- Région Centre-Val de Loire, patrimoine culinaire: https://www.centre-valdeloire.fr/sites/default/files/media/document/2020-06/plaquette-patrimoine-culinaire-region-centre.pdf#page=5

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
