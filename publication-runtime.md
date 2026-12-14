# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `vie-pratique`
- Description: Des repères concrets pour faciliter le quotidien des familles.
- Portée: locale
- Département: Yonne
- Région: Bourgogne-Franche-Comté

## Brief du rédacteur en chef

## Sujet retenu
Lieux d'accueil enfants-parents dans l'Yonne: où aller avec un enfant de moins de 6 ans?
Guide pratique départemental des LAEP, espaces de jeu libre et de rencontre où l'enfant reste accompagné de son adulte référent. Angle: préparer une première visite et trouver un accueil adapté près de chez soi.

## Besoin du lecteur
Comprendre la différence avec une crèche ou une halte-garderie, savoir qui peut venir, si une inscription ou une participation est nécessaire, comment se déroule une séance et comment trouver les coordonnées et créneaux locaux.

## Valeur éditoriale
Articuler les règles nationales de la Caf avec les possibilités concrètes dans l'Yonne: Auxerre, Avallon, Joigny, Migennes, Sens et secteurs ruraux recensés par la Caf. Expliquer le rôle de l'adulte accompagnateur et des accueillants, le jeu libre et les échanges entre parents, sans présenter le dispositif comme une garde d'enfant. Donner un exemple opérationnel particulièrement actuel: Espaces Parenthèses de Pont-sur-Yonne et Villeneuve-la-Guyard, dont le calendrier officiel couvre décembre 2026 à juillet 2027. Vérifier les dates encore futures à la rédaction, distinguer les deux adresses et ne pas extrapoler les horaires ou la gratuité à toutes les structures sans contrôle. Inviter à vérifier les éventuelles fermetures de vacances. Ne pas confondre avec l'article récent sur la Maison des adolescents, qui vise un autre public et un autre service.

## Affiliation
Aucune offre pertinente dans les catégories de partenaires disponibles: accueil parental de proximité, accès libre et généralement gratuit, sans billetterie commerciale ni réservation touristique. Les partenaires d'hébergement, de transport touristique, de visites et de location ne répondent pas au besoin principal ni à un besoin secondaire naturel. Conserver les liens publics utiles, sans ajouter artificiellement une offre commerciale.

## Sources de départ
- Caf de l'Yonne, annuaire local et contacts: https://caf.fr/allocataires/caf-de-lyonne/offre-de-service/vie-personnelle/les-lieux-d-accueil-enfants-parents-laep
- Caf, fonctionnement et conditions d'accès: https://caf.fr/allocataires/aides-et-demarches/thematique-libre/lieu-d-accueil-enfants-parents-laep
- Caf, référentiel et rôle du dispositif: https://www.caf.fr/professionnels/offres-et-services/dispositifs-partenaires/lieu-d-accueil-enfants-parents
- Communauté de communes Yonne Nord, Espaces Parenthèses, adresses et calendrier 2026-2027: https://yonne-nord.fr/vivre/petite-enfance/lieux-daccueil-enfants-parents/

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
