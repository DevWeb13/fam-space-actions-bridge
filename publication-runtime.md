# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `cuisine`
- Description: Des idées et conseils pour cuisiner simplement en famille.
- Portée: locale
- Département: Alpes-Maritimes
- Région: Provence-Alpes-Côte d’Azur

## Brief du rédacteur en chef

## Sujet retenu

Confiserie Florian des Gorges du Loup à Pont-du-Loup (Tourrettes-sur-Loup) en famille. Titre de travail : « Confiserie Florian aux Gorges du Loup en famille : visite gratuite, dégustation et douceurs aux fleurs ». Angle principal : une fabrique artisanale en activité toute l'année où les enfants voient transformer agrumes et fleurs du pays de Grasse en confitures, fruits confits, fleurs cristallisées et chocolats, avec visite guidée gratuite et dégustation. C'est une visite de fabrique de confiserie provençale, créée en 1949 selon l'office de tourisme du Pays de Grasse, installée entre le torrent des Gorges du Loup et l'arrière-pays grassois.

## Besoin du lecteur

Comprendre ce que l'on voit réellement pendant la visite (étapes de fabrication selon la saison), combien de temps prévoir, ce qui est gratuit, à quel moment venir pour avoir une visite guidée, ce que les enfants peuvent goûter et acheter à prix d'usine, et comment combiner l'arrêt avec le jardin aux agrumes et aux fleurs, Tourrettes-sur-Loup ou les Gorges du Loup. Le lecteur doit aussi savoir les limites pratiques : pas de visite guidée entre 12 h et 14 h, et accessibilité réduite sur ce site, seule la confiserie de Nice disposant de rampes selon l'exploitant.

## Valeur éditoriale

Distinguer le calendrier des fabrications : agrumes et fruits confits en hiver, violette puis rose, jasmin et verveine de février à août, chocolats, confitures et bonbons toute l'année. Expliquer la durée courte annoncée (20 minutes), la dégustation gratuite et l'achat à prix d'usine, au lieu de reprendre la page officielle. Apporter un regard famille : intérêt pour les enfants, goût, budget doux, et place de cette halte dans une journée dans l'arrière-pays grassois. Aucun article récent de la zone ne traite ce lieu ni ce sujet.

## Affiliation

Piste vérifiée : GetYourGuide, excursion privée au départ de Nice « From Nice: Private Day Trip to Tourrettes-sur-Loup and Gourdon », qui prévoit un arrêt d'environ 45 minutes à la Confiserie Florian après Tourrettes-sur-Loup, puis Gourdon. URL exacte : https://www.getyourguide.com/nice-l314/from-nice-tourrettes-sur-loup-confiserie-florian-and-gourdon-t1557739/
C'est un besoin secondaire naturel pour les familles sans voiture qui transforment la visite en journée complète. Aucun hébergement ajouté : le sujet est une halte à la demi-journée, sans raison propre de nuitée. Aucun tarif partenaire affirmé, à vérifier à la réservation.

## Sources de départ

- Office de tourisme du Pays de Grasse, fiche Confiserie Florian des Gorges du Loup : https://www.paysdegrassetourisme.fr/confiserie-florian-des-gorges-du-loup-919530/
- Site officiel de la Confiserie Florian : https://www.confiserieflorian.com/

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
  department: "Département assigné"
  region: "Région assignée"
sources:
  - title: "Page officielle utilisée"
    url: "https://..."
---
```

La localisation doit correspondre au sujet : si l'article concerne tout le département, omets `city` ; n'invente pas de ville. Pour une affectation nationale, supprime entièrement `location`. Ajoute `eventEndsAt: "YYYY-MM-DD"` seulement lorsqu'une date de fin réelle rend le contenu obsolète après cette date. Si l'article contient des dates de saison, des horaires de fêtes ou des tarifs annuels qui changeront, ajoute `reviewAt: "YYYY-MM-DD"` à la date où il faudra le relire. Une fermeture saisonnière d'un lieu ou d'une activité qui rouvre ensuite n'est pas une date de fin du sujet.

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
