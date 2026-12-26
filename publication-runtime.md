# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `cuisine`
- Description: Des idées et conseils pour cuisiner simplement en famille.
- Portée: locale
- Département: Pyrénées-Orientales
- Région: Occitanie

## Brief du rédacteur en chef

## Sujet retenu
Visiter la Confiserie du Tech à Cabestany en famille. Titre de travail : « Confiserie du Tech à Cabestany en famille : voir naître rousquilles, tourons et chocolats ». Angle : une sortie cuisine locale, abritée et courte près de Perpignan, qui fait découvrir aux enfants comment se fabriquent les douceurs catalanes, au lieu de seulement les acheter. Maison familiale fondée en 1964, spécialisée dans la rousquille, les croquants, les tourons et le chocolat ; l'agence touristique départementale décrit un parcours de visite d'environ une heure dans la fabrique, avec panneaux sur l'histoire et les procédés, et un tarif adulte à partir de 3 €.

## Besoin du lecteur
Savoir si la visite vaut le déplacement avec des enfants : ce qu'on voit réellement dans l'atelier, combien de temps prévoir, quels jours et horaires choisir (fermé le dimanche selon les horaires publiés), combien cela coûte, s'il faut réserver ou appeler avant, où se garer, et quoi goûter ou rapporter à la boutique. Le lecteur doit aussi comprendre ce que sont rousquilles, tourons et croquants, et à quel âge la visite parle le plus aux enfants.

## Valeur éditoriale
Sujet cuisine ancré dans les Pyrénées-Orientales, sans doublon avec les articles récents (anchois de Collioure, Oniria, compostage). Matière réelle : histoire familiale sur trois générations, fabrication visible, spécialités catalanes expliquées simplement, moulages chocolat de Noël et Pâques décorés à la main, boutique d'usine et dégustation. Fam Space apporte le tri pratique pour les familles : durée réelle, fermeture du dimanche, tarif adulte publié, nécessité de confirmer avant de partir les modalités de visite et le tarif enfant, non publiés dans les sources consultées. Ne pas affirmer un tarif enfant, une gratuité ou une réservation obligatoire sans confirmation officielle en phase suivante.

## Affiliation
Aucune billetterie partenaire vérifiée pour la visite elle-même : les offres GetYourGuide à Perpignan trouvées concernent des visites de ville ou dégustations de vin, sans rapport direct, écartées. Besoin secondaire naturel pour les familles qui transforment la sortie en week-end à Perpignan : expedia.fr, Novotel Suites Perpignan Mediterranée, suite supérieure pour 4 personnes avec lit double et canapé-lit, équipements enfants signalés sur la fiche (lits bébé, livres pour enfants, baignoire pour bébé) : https://www.expedia.fr/Perpignan-Hotel-Novotel-Suites-Perpignan-Mediterranee.h3445562.Description-Hotel . Tarifs et conditions à vérifier à la réservation, ne pas figer un prix daté dans l'article.

## Sources de départ
- Agence de développement touristique des Pyrénées-Orientales, fiche Confiserie du Tech (visite d'environ une heure, tarif adulte à partir de 3 €, horaires toute l'année, adresse avenue de Saint-Gaudérique, zone artisanale du Mas Guérido, Cabestany, parking, accès handicapé, animaux non acceptés) : https://www.tourisme-pyreneesorientales.com/en/destination-en/confiserie-du-tech-cabestany-en-6927989/
- Site officiel de la Confiserie du Tech (fondée en 1964, rousquille, croquants, tourons, moulages chocolat décorés à la main) : http://www.confiseriedutech.com/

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
