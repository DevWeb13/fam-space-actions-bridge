# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `bons-plans`
- Description: Réductions, gratuités, pass et aides pratiques pour économiser en famille.
- Portée: locale
- Département: Maine-et-Loire
- Région: Pays de la Loire

## Brief du rédacteur en chef

## Sujet retenu
Angers City Pass en famille : comment organiser un week-end culturel sans trop dépenser ? Le pass touristique de Destination Angers permet de choisir plusieurs visites dans Angers et ses environs sur 24, 48 ou 72 heures. Angle : combiner visites payantes, gratuités des enfants et sorties libres, sans acheter un pass inutile.

## Besoin du lecteur
Comprendre les formules, choisir des visites adaptées aux enfants, comparer le coût réel pour les adultes et les enfants, organiser un séjour hivernal réaliste en tenant compte des fermetures et des réservations.

## Valeur éditoriale
Tarifs hiver confirmés le 5 décembre 2026 jusqu'au 31 mars 2027 : 19, 26 et 35 euros pour respectivement 3, 4 et 6 sites. Les visites guidées de Destination Angers ne consomment pas le quota. Le pass est nominatif, déclenché à la première visite, valable six mois après achat avant activation et non proposé aux enfants. Comparer avec les gratuités des musées municipaux pour les moins de 26 ans et pour tous de 17h à 18h, le billet découverte à 12 euros et le pass Tapisserie à 15 euros. Vérifier séparément les conditions du château. Proposer des exemples de journées avec muséum, galerie David et musée Jean-Lurçat, en recalculant les coûts et en vérifiant leur inclusion et ouverture. Ne pas reprendre les exemples estivaux de la boutique sans vérifier les fermetures saisonnières. Musée-château de Villevêque temporairement fermé. Les musées gratuits et les rallyes patrimoniaux gratuits ont aussi été étudiés, mais le pass permet un traitement plus complet du budget d'un séjour. Ne pas refaire les articles récents sur Soleils d'hiver, Terra Botanica ou Monument Jeu d'Enfant.

## Affiliation
Recherche du pass auprès de Go City, Tiqets, GetYourGuide et Klook : aucune offre exacte confirmée. Besoin secondaire naturel pour un séjour de plusieurs jours : Booking.com, Appart'City Confort Angers, appartements avec cuisine et options familiales, https://www.booking.com/hotel/fr/appart-city-angers.fr.html ; vérifier capacité et prix aux dates du lecteur, ne pas annoncer de disponibilité ou de tarif garanti. La cuisine permet de maîtriser le budget repas. Ne pas présenter cet hébergement comme nécessaire pour les habitants locaux.

## Sources de départ
- Destination Angers, formules, tarifs et bonus : https://www.destination-angers.com/tourisme/sejour-facile-angers/angers-city-pass/
- Boutique officielle, quotas et prix : https://boutique.destination-angers.com/angers-city-pass/angers-city-pass/
- Conditions du pass : https://boutique.destination-angers.com/angers-city-pass/angers-city-pass/angers-city-pass-24h
- Musées d'Angers, tarifs : https://musees.angers.fr/infos-pratiques/tarifs/index.html
- Horaires et fermetures : https://musees.angers.fr/infos-pratiques/horaires/
- Activités familiales : https://musees.angers.fr/activites/enfants-ados-famille/index.html
- Alternatives gratuites : https://www.destination-angers.com/tourisme/inspirations/angers-en-famille/activites-gratuites-avec-enfants-angers/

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
