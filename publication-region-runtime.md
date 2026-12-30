# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `voyages`
- Description: Des conseils et inspirations pour voyager sereinement en famille.
- Portée: régionale
- Région: Hauts-de-France
- Département: facultatif, si le sujet concerne un département précis de cette région
- Ville: facultative, si le sujet concerne une commune précise
- Conserver la même affectation et le même sujet pendant les quatre phases.

## Brief du rédacteur en chef

## Sujet retenu
Sujet : la Villa Cavrois à Croix (Nord), en famille, dans la catégorie voyages, pour la région Hauts-de-France.
Titre de travail : Villa Cavrois en famille : visiter le château moderne de Mallet-Stevens avec des enfants
Angle principal : découvrir une maison pensée dès 1929 pour une famille de sept enfants, en suivant ce que les pièces des parents, des enfants et des domestiques, le parc et le miroir d'eau racontent de la vie quotidienne de 1932, plutôt qu'un cours d'architecture abstrait.
Ce que c'est réellement : la Villa Cavrois est la demeure moderniste conçue par Robert Mallet-Stevens pour l'industriel textile Paul Cavrois, inaugurée le 5 juillet 1932, classée monument historique, restaurée par l'Etat et gérée par le Centre des monuments nationaux, ouverte au public depuis 2015. Elle se visite en environ une heure, au 60 avenue John Fitzgerald Kennedy à Croix.

## Besoin du lecteur
Comprendre ce que l'on voit dans cette grande maison moderne et comment organiser une visite en famille : durée réaliste, ce qui parle aux enfants (aile des enfants, salle à manger des enfants, parc et miroir d'eau, piscine), ce qui parle aux parents et aux ados, horaires, jours de fermeture, tarifs et gratuités, accès en tramway ou en voiture, et contraintes concrètes comme l'interdiction des poussettes à l'intérieur de la villa.

## Valeur éditoriale
Distinguer la visite libre d'environ une heure de la visite commentée, expliquer pourquoi les moins de 18 ans entrent gratuitement alors que le billet adulte est à 11 euros, signaler la gratuité du premier dimanche du mois en janvier, février, mars et novembre selon la page officielle, et le billet jumelé avec La Piscine de Roubaix vendu seulement à la billetterie. Fam Space peut apporter un parcours de visite par âge et un enchaînement simple avec Roubaix, au lieu de reprendre la seule notice d'architecture.

## Affiliation
- Tiqets, billet d'entrée Villa Cavrois, offre retrouvée en stock sur la page Lille de Tiqets : https://www.tiqets.com/fr/activites-attractions-croix-c67008/billets-pour-villa-cavrois-billet-d-entree-p974881/?partner=vizeo
- GetYourGuide, France: Villa Cavrois Entrance Ticket, offre listée dans la sélection billets d'entrée Hauts-de-France de GetYourGuide : https://www.getyourguide.com/en-gb/hauts-de-france-l132088/entry-tickets-tc123/
Aucun hébergement retenu : la visite dure environ une heure et se fait naturellement à la demi-journée depuis Lille, Roubaix ou Tourcoing, un hébergement n'est pas un besoin propre au sujet.

## Sources de départ
- Villa Cavrois, informations pratiques officielles (horaires, tarifs, gratuités, accès, poussettes interdites dans la villa, durée moyenne d'une heure) : https://www.villa-cavrois.fr/en/visit/practical-information
- Tiqets, page des activités à Lille listant le billet d'entrée Villa Cavrois : https://www.tiqets.com/fr/activites-attractions-lille-c66858/?partner=Vizeo&tq_campaign=visiter-lille

## Écrire l'article

Lis le brief, puis fais les recherches nécessaires auprès de sources officielles ou directement responsables. Le brief donne une direction, pas un plan obligatoire. S'il contient un angle trop étroit ou une mauvaise formulation, corrige-la sans changer le sujet.

Écris pour quelqu'un qui peut découvrir le sujet. Dans les premières lignes, donne le contexte indispensable: ce que c'est, où cela se trouve lorsque c'est pertinent, ce qu'on y fait ou y trouve et pourquoi cela peut intéresser une famille. Une ou deux phrases peuvent suffire pour un sujet déjà très connu. Si un nom local, touristique ou géographique n'est pas évident pour un lecteur extérieur au territoire, explique-le immédiatement ou remplace-le par une formulation plus claire.

Sélectionne l'information au lieu de l'épuiser. Garde ce qui aide réellement à comprendre, choisir, préparer ou éviter une mauvaise surprise. Renvoie vers la source pour les détails secondaires au lieu de recopier une page officielle.

Respecte l'intelligence du lecteur. Ne détaille pas un calcul ou un raisonnement évident qui n'aide aucune décision, mais conserve les comparaisons chiffrées lorsqu'elles apportent une information utile. Ne répète pas une information sous plusieurs formes.

Une information importante doit normalement apparaître une seule fois. L'introduction, les sections et la fin ne doivent pas redire la même chose. La structure doit découler du sujet, pas d'un gabarit, et une conclusion n'est pas obligatoire si elle ne fait que résumer ce qui vient d'être lu.

Il n'existe aucun objectif de longueur. Développe ce qui est utile au lecteur et arrête-toi lorsque le sujet est traité complètement, sans remplissage.

N'utilise pas de tableau Markdown: sur Fam Space, ils nuisent à la lecture sur téléphone. Pour une comparaison, préfère quelques paragraphes courts, une liste simple ou de petits blocs successifs.

Chaque source réellement utilisée est recopiée dans le frontmatter `sources`. Dans le corps, lie-la au passage qu'elle documente, sauf si c'est une page de billetterie ou de réservation officielle pour une prestation qu'un partenaire vend aussi : celle-ci reste uniquement dans `sources`. Sans partenaire équivalent, garde le lien officiel utile dans le corps.

Vérifie seulement les informations pratiques pertinentes pour ce sujet: dates, horaires, tarifs, réservation, âges, accessibilité, poussettes, accès, transports, stationnement, équipements ou contacts. Ne transforme pas cette liste en checklist à remplir. Pense aussi à la foire aux questions officielle quand elle existe : elle contient souvent des informations utiles aux familles.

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
  department: "Département librement choisi dans la région"
  region: "Région assignée"
sources:
  - title: "Page officielle utilisée"
    url: "https://..."
---
```

La localisation doit correspondre au sujet : si l'article concerne tout le département, omets `city` ; n'invente pas de ville. Cette affectation est régionale : conserve toujours `location.region` égal à la région assignée. Ne renseigne `department` et `city` que si le sujet concerne vraiment ce territoire. Ajoute `eventEndsAt: "YYYY-MM-DD"` seulement lorsqu'une date de fin réelle rend le contenu obsolète après cette date. Si l'article contient des dates de saison, des horaires de fêtes ou des tarifs annuels qui changeront, ajoute `reviewAt: "YYYY-MM-DD"` à la date où il faudra le relire. Une fermeture saisonnière d'un lieu ou d'une activité qui rouvre ensuite n'est pas une date de fin du sujet.

Ne crée pas de H1 dans le corps et ne crée pas de section `Sources`.

## Contexte mécanique du passage

- Phase préparée mécaniquement: 2/4
- L'affectation issue de la rotation est déjà fournie dans ce fichier.
- Les règles partenaires nécessaires sont intégrées directement lorsqu'elles sont utiles à la phase.
- Le travail validé de la phase précédente est intégré directement pour les phases 2 à 4.

Ce runtime est le seul fichier interne d'instructions à lire pour ce passage. Fais uniquement le travail éditorial ou de recherche demandé ci-dessous.

## Remettre le résultat

Toute la plomberie technique est gérée mécaniquement. Ne cherche aucune branche, aucun commit et aucun état Git. Ne modifie aucun fichier de DevWeb13/fam-space-qwik. Pour écrire publication-region-request.md sur main de DevWeb13/fam-space-actions-bridge, lis uniquement ce fichier avec GitHub afin d’obtenir son SHA courant s’il existe, puis remplace-le avec update_file en fournissant ce SHA. Si le fichier n’existe pas, crée-le avec create_file. Ne lis ni ne modifie aucun autre fichier pour cette opération.

Écris uniquement publication-region-request.md sur la branche main de DevWeb13/fam-space-actions-bridge avec le résultat éditorial demandé dans ce runtime. Le pipeline mécanique se charge de la phase, de la branche de travail, des commits, de la validation et de la suite du cycle.

Utilise:

~~~yaml
---
action: advance
---

<article complet demandé ci-dessus, frontmatter compris>
~~~

Rends toujours l'article complet, même si cette phase ne nécessite que peu de corrections. Une fois publication-region-request.md écrit, termine le passage.

## Rapport final

Reste factuel et court. Le rapport sert uniquement à contrôler le travail éditorial effectué pendant cette phase.

Indique le sujet et l'angle conservés, ce que l'article apporte concrètement, les principales informations couvertes, les sources utilisées et les éventuelles faiblesses du brief corrigées.
