# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `maison`
- Description: Des solutions pratiques pour une maison familiale agréable.
- Portée: locale
- Département: Marne
- Région: Grand Est

## Brief du rédacteur en chef

## Sujet retenu
Composter en famille dans le Grand Reims : quelles solutions avec ou sans jardin ?
Un guide maison sur les solutions locales de valorisation des déchets alimentaires, du composteur individuel au compostage partagé et aux bornes de collecte. Angle : choisir selon son logement et installer une routine familiale simple, même en hiver.

## Besoin du lecteur
Comprendre la différence entre compostage et collecte, savoir comment obtenir un composteur ou rejoindre un dispositif partagé, quels déchets déposer selon la solution et comment organiser le tri quotidien avec les enfants.

## Valeur éditoriale
Comparer les parcours maison avec jardin, appartement et copropriété. Expliquer la formation gratuite en ligne ou en atelier, les conditions de remise du composteur (volume inférieur à 450 litres, un gratuit par période de cinq ans selon le règlement 2025), le bioseau, les matières sèches et les erreurs courantes. Distinguer les consignes des bornes de celles du compost domestique. Vérifier les tarifs et points de collecte actuels avant rédaction, sans généraliser à toute la Marne. La distribution ponctuelle de mars 2026 est passée et ne doit pas être présentée comme à venir.

## Affiliation
Aucune offre pertinente identifiée : recherche de prestations compostage/jardinage sur GetYourGuide, Tiqets et Klook sans offre correspondante. Le besoin principal relève d'un service public local et non d'une réservation touristique. Les partenaires d'hébergement, location de vacances, transport, vélo, pass et bagages ne répondent pas à ce besoin domestique ; ne pas ajouter de séjour artificiel. Conserver les liens publics utiles.

## Sources de départ
- Règlement de collecte du Grand Reims, articles 16.1 et 16.2 : https://www.grandreims.fr/fileadmin/grandreims/MEDIA/Les_competences/Gestion_des_dechets/05_Publications_legales/Reglement_de_collecte_-_fevrier_2025.pdf
- Guide pratique du compostage du Grand Reims : https://www.grandreims.fr/fileadmin/grandreims/MEDIA/Les_competences/Gestion_des_dechets/03_Objectif_zero_dechet/Compostage/A_telecharger/Guide_du_compostage_A5_20pages_2019.pdf
- Commune de Prunay-en-Champagne, guide et accompagnement, mise à jour septembre 2026 : https://www.prunay-en-champagne.fr/ordures-menageres/guide-du-compostage
- Commune de Chamery, consignes et fonctionnement du compostage partagé : https://www.chamery.fr/gestion-des-dechets/
- Commune de Branscourt, confirmation des modalités de formation et de remise en 2026 (événement passé, ne pas annoncer) : https://branscourt.fr/2026/03/distribution-de-compost-4/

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
