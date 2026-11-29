# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `vie-pratique`
- Description: Des repères concrets pour faciliter le quotidien des familles.
- Portée: locale
- Département: Pyrénées-Orientales
- Région: Occitanie

## Brief du rédacteur en chef

## Sujet retenu

Titre de travail: « Gare de Perpignan en famille: bagages, correspondances et trajets tôt ou tard ». Guide pratique du pôle ferroviaire et routier de Perpignan pour les familles qui arrivent, repartent ou attendent une correspondance. L'angle couvre l'organisation du trajet entier, pas uniquement la consigne.

## Besoin du lecteur

Choisir la bonne sortie, rejoindre son bus ou son car, organiser une attente avec enfants et bagages, savoir où déposer ses affaires si nécessaire et anticiper un départ matinal ou une arrivée tardive.

## Valeur éditoriale

- Distinguer les accès centre-ville (place Salvador Dali) et boulevard Saint-Assiscle, ainsi que la gare routière. La SNCF signale une modification de sortie côté Saint-Assiscle après 22 h: revérifier avant rédaction.
- Expliquer les correspondances Sankéo et liO sans inventer d'horaires; la SNCF identifie notamment les lignes B, C et 1 côté centre-ville. Vérifier les lignes actuelles.
- Présenter le transport Sankéo sur réservation Matins et Soirs: arrivées à 5 h ou 6 h et départs à 21 h 30, 22 h 30 ou 23 h 30 selon les modalités affichées; réservation au moins 30 minutes avant. Vérifier tarifs et conditions.
- Distinguer consignes chez des commerçants et casiers, réservation préalable, horaires réels de restitution, encombrement des poussettes et marge avant le train. La SNCF présente des consignes partenaires à proximité, sans garantir une consigne automatique dans le hall.
- Repérer les services utiles aux familles et l'accessibilité à partir de la fiche SNCF.
- Autre candidat étudié: location longue durée Sankéo (30 € pour un mois, dépôt de garantie de 900 €, réservée aux adultes éligibles). Recherche BikesBooking sans offre locale équivalente identifiée. Le guide de gare apporte une réponse plus transversale et une piste commerciale directement pertinente. Écarter la location automobile déjà traitée et les visites touristiques déjà publiées.

## Affiliation

Radical Storage: consigne chez un commerçant référencé près de la gare, boulevard Saint-Assiscle, réservation en ligne obligatoire: https://radicalstorage.com/fr/consigne-a-bagages/perpignan/gare-de-perpignan/consigne-bagages-gare-de-perpignan . Offre identifiée, disponibilité non garantie pour une date précise; vérifier horaires, prix total et acceptation des objets volumineux avant réservation. Ne pas confondre avec le service partenaire Bounce présenté par la SNCF. Pas d'hébergement ajouté artificiellement: le sujet concerne une correspondance ou un déplacement pratique, non un séjour touristique.

## Sources de départ

- SNCF, gare et accès: https://www.garesetconnexions.sncf/fr/gares-services/perpignan
- SNCF, correspondances: https://www.garesetconnexions.sncf/fr/gares-services/perpignan/intermodalites
- SNCF, services et commerces: https://www.garesetconnexions.sncf/fr/gares-services/perpignan/services-commerces
- SNCF, fonctionnement des consignes partenaires: https://www.garesetconnexions.sncf/fr/gares-services/perpignan/services-commerces/consignes-partenaires
- Sankéo, transport sur réservation Matins et Soirs: https://www.sankeo.com/matins-et-soirs/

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

Toute la plomberie technique est gérée mécaniquement. Ne cherche aucune branche, aucun SHA, aucun commit et aucun état Git. Ne modifie aucun fichier de DevWeb13/fam-space-qwik.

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
