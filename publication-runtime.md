# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `sorties`
- Description: Des idées de sorties à partager en famille, près de chez vous.
- Portée: locale
- Département: La Réunion
- Région: La Réunion

## Brief du rédacteur en chef

## Sujet retenu
Explorer les tunnels de lave de la coulée de 2004 à Sainte-Rose en famille. Titre de travail : « Tunnels de lave à Sainte-Rose : quelle exploration choisir avec des enfants ? ». Dans le Grand Brûlé, des galeries formées par le refroidissement de la lave du Piton de la Fournaise se découvrent avec des professionnels diplômés en spéléologie.

## Besoin du lecteur
Comprendre la formation des tunnels, choisir un parcours adapté à l'âge et à l'aisance des enfants dans l'obscurité, anticiper la durée, le budget, l'équipement et les conditions de réservation. Distinguer une exploration souterraine d'une promenade sur la route des laves.

## Valeur éditoriale
Comparer deux exemples concrets : Bazaltik annonce un parcours découverte dès 6 ans (environ 2h30) et sportif dès 10 ans (3h30) ; Spéléo' Lave annonce respectivement 3h30 et 4h30 dès 6 et 10 ans. Les seuils et durées varient selon le prestataire, ne pas généraliser. Expliquer les passages courbés, l'obscurité, l'absence d'accès poussette, le matériel et la nécessité de confirmer météo, accès, tarifs et disponibilité auprès du guide. Ne jamais encourager une exploration autonome. Sujet distinct de la Cité du Volcan déjà traitée : ici expérience physique accompagnée dans une coulée réelle. Jardin des parfums et épices également envisagé (visites quotidiennes annoncées), mais angle souterrain plus distinctif. Kélonia moins prioritaire compte tenu des sujets récents sur les musées et le milieu marin.

## Affiliation
Recherche GetYourGuide, Tiqets, Klook et KKday : aucune fiche précise de réservation du parcours 2004 confirmée dans les résultats obtenus ; ne pas inventer d'offre ni conclure à une absence absolue. Hébergement secondaire vérifié sur Booking.com : sélection d'hébergements à Sainte-Rose comprenant Matilona, Ô Balcon et La kazolie : https://www.booking.com/city/re/sainte-rose.fr.html . Utile pour un séjour dans l'Est, pas pour une simple sortie locale. Vérifier capacité familiale et disponibilités avant de recommander un établissement précis. Aucun prix ni créneau garanti.

## Sources de départ
- Office de tourisme de l'Est, parcours et conditions : https://reunionest.fr/lest-de-lile-de-la-reunion/les-volcans-et-pitons-de-lest-de-la-reunion/tunnel-de-lave
- Comité réunionnais du tourisme, Bazaltik : https://www.reunion.fr/offres/bazaltik-reunion-saint-gilles-les-bains-saint-paul-fr-2710707/
- Comité réunionnais du tourisme, Spéléo' Lave : https://www.reunion.fr/offres/speleo-lave-saint-joseph-fr-558360/
- Comité réunionnais du tourisme, contexte et accès routier : https://www.reunion.fr/organisez/vos-activites/le-tour-de-l-ile-de-la-reunion/route-des-laves/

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
