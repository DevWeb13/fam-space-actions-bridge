# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `sorties`
- Description: Des idées de sorties à partager en famille, près de chez vous.
- Portée: régionale
- Région: Martinique
- Département: facultatif, si le sujet concerne un département précis de cette région
- Ville: facultative, si le sujet concerne une commune précise
- Conserver la même affectation et le même sujet pendant les quatre phases.

## Brief du rédacteur en chef

## Sujet retenu
Saint-Pierre en famille : comprendre 1902 au Mémorial et lire les ruines à pied. Titre de travail : « Saint-Pierre en famille : le Mémorial de 1902 et les ruines à parcourir à pied ». Saint-Pierre, ancienne capitale de la Martinique détruite le 8 mai 1902 par l'éruption de la montagne Pelée, se visite en centre-ville à pied : le Mémorial de la catastrophe de 1902 (musée Frank A. Perret, 169 rue Victor-Hugo) donne les clés, puis les ruines du théâtre et le cachot de Cyparis se découvrent dans les rues voisines, avant la baie et la plage de sable noir.

## Besoin du lecteur
Savoir comment organiser une demi-journée à Saint-Pierre avec des enfants : par où commencer pour comprendre avant de voir les ruines, quel ordre de visite suivre à pied, combien de temps prévoir, ce que coûte le musée selon l'âge, et comment adapter le récit de la catastrophe aux plus jeunes sans le rendre angoissant. Le lecteur doit aussi pouvoir décider entre visite libre et excursion guidée du Nord.

## Valeur éditoriale
Fam Space peut proposer un parcours ordonné et concret, du musée vers les ruines, au lieu d'une simple liste de lieux. Distinctions utiles : commencer par le Mémorial pour donner du sens aux pierres, ruines en accès libre contre musée payant, durée réelle d'environ une heure pour le musée et une demi-journée pour l'ensemble, et fin de visite possible par la baie. Aucun article récent de la rotation ne traite Saint-Pierre ni le Mémorial : les sujets proches déjà publiés portent sur Balata, Clément, le zoo ou les sorties en mer.

## Affiliation
- GetYourGuide, excursion « Shore Excursion: Martinique Authentic North Tour » : circuit guidé en petit groupe au départ de Fort-de-France, avec la route de la Trace, le Saut du Gendarme et les ruines de Saint-Pierre, vérifiée en ligne ce jour, avis récents de décembre 2026. URL exacte : https://www.getyourguide.com/en-gb/fort-de-france-l1606/martinique-authentic-north-tour-t1423065/
- Besoin secondaire naturel : un hébergement dans le Nord ou à Fort-de-France pour les familles qui transforment la sortie en week-end pourra être vérifié en phase de rédaction, sans offre retenue à ce stade.

## Sources de départ
- Mémorial de la catastrophe de 1902, site officiel : https://www.memorial1902.org/
- Guide des musées du Grand Palais RMN, fiche du musée Frank A. Perret (horaires 9 h à 18 h, tarifs : 8 euros adulte, 6 euros de 7 à 17 ans, gratuit avant 7 ans) : https://guidedesmuseesruraux.grandpalaisrmn.fr/fr/musee-frank-a-perret-memorial-catastrophe-1902
- Ville de Saint-Pierre, site officiel (ville d'art et d'histoire, lieux à visiter) : https://saintpierre-martinique.fr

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
