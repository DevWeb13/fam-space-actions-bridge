# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `cuisine`
- Description: Des idées et conseils pour cuisiner simplement en famille.
- Portée: locale
- Département: Doubs
- Région: Bourgogne-Franche-Comté

## Brief du rédacteur en chef

## Sujet retenu
Mont d’Or du Haut-Doubs : préparer un repas d’hiver gourmand en famille, sans vin. Le Mont d’Or AOP est un fromage au lait cru produit dans le Haut-Doubs, affiné dans le bois d’épicéa et vendu du 10 septembre au 10 mai. Décembre est donc particulièrement propice à un article de cuisine consacré à sa boîte chaude.

## Besoin du lecteur
Comprendre comment choisir le fromage, prévoir les quantités, préparer une boîte chaude sans alcool, organiser les accompagnements et adapter le repas aux différents convives. Donner des repères pour la cuisson, la conservation et les précautions alimentaires.

## Valeur éditoriale
Relier le terroir du Doubs à une recette réalisable à domicile. Partir de la recette du syndicat (500 g pour quatre, pommes de terre, cuisson au four), mais proposer une adaptation sans vin clairement distincte de la recette officielle, avec légumes et charcuterie facultative bien cuite. Expliquer le rôle de l’épicéa, la saison et les différences avec une raclette. Prévoir des tâches simples pour les enfants loin du four et une alternative au fromage au lait cru pour les personnes sensibles ; ne pas assimiler fromage simplement fondu et cuisson suffisante. Vérifier les recommandations ANSES, notamment pour les enfants jusqu’à dix ans. La cancoillotte IGP et la saucisse de Morteau IGP ont également été étudiées ; le Mont d’Or est plus directement saisonnier. Aucun doublon dans les neuf articles récents fournis.

## Affiliation
Aucune offre pertinente identifiée. Les recherches ciblées sur GetYourGuide, Tiqets, Klook, KKday et Wegotrip pour ateliers culinaires et dégustations dans le Doubs n’ont pas fait ressortir d’offre adaptée. Les dégustations ponctuelles repérées sont passées et la fromagerie de Métabief propose une visite gratuite. L’action principale est de cuisiner à domicile ; les partenaires disponibles ne vendent pas les ingrédients et aucun déplacement, hébergement, transport ou pass n’est nécessaire. Ne pas ajouter de lien commercial artificiel.

## Sources de départ
- INAO, caractéristiques et saison : https://inao.gouv.fr/produit/mont-dor-ou-vacherin-du-haut-doubs-21970
- Syndicat du Mont d’Or, recette de référence : https://www.mont-dor.com/recette/la-boite-chaude/
- Syndicat, règles de fabrication : https://www.mont-dor.com/les-regles-du-mont-dor/
- Ministère de l’Agriculture, saucisse de Morteau : https://agriculture.gouv.fr/le-fume-de-morteau-tradition-du-haut-doubs
- ANSES, précautions alimentaires par âge : https://www.anses.fr/fr/article/toxi-infections-alimentaires-quels-sont-les-risques-et-comment-les-prevenir
- ANSES, cuisson et conservation des fromages au lait cru : https://www.anses.fr/fr/actualite/fromage-lait-cru-nouvelles-pistes-eviter-intoxications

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
