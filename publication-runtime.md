# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `activites`
- Description: Des activités simples et enrichissantes pour tous les âges.
- Portée: locale
- Département: Côte-d'Or
- Région: Bourgogne-Franche-Comté

## Brief du rédacteur en chef

## Sujet retenu

Titre de travail : « Jeux de piste à Dijon en famille : de la Chouette aux enquêtes grandeur nature ». Comparer les façons de transformer une promenade dans le centre historique en activité participative, du parcours patrimonial libre aux véritables énigmes sur smartphone. Activités permanentes, praticables en hiver par temps favorable.

## Besoin du lecteur

Choisir une formule selon l'âge, l'endurance, le budget, le temps disponible et l'envie d'utiliser un écran. Comprendre comment démarrer, ce qu'il faut acheter, comment jouer ensemble et prévoir une solution de repli par mauvais temps.

## Valeur éditoriale

Comparer le parcours de la Chouette (22 étapes, livret à 4 €, environ une heure de marche hors pauses), Urban Quest (29,90 € par équipe de 2 à 4, dès 7 ans, une heure de défis, environ 3,4 km), et L'Alchimiste de Coddy (39,99 € par équipe jusqu'à six, dès 12 ans, environ deux heures et 2,8 km). Distinguer une promenade balisée d'un jeu avec scénario ou classement. Comparer les coûts pour quatre personnes, les contraintes de taille d'équipe, les pavés, la météo, la lumière hivernale et la batterie du téléphone. Ne pas présenter les âges comme interchangeables. En cas de pluie, mentionner brièvement le Défi des Ducs et son scénario Nautilus dès 7 ans accompagné. Reconfirmer les prix à la rédaction. Les résultats existants sont surtout des fiches individuelles de prestataires ou des guides touristiques généraux : la comparaison familiale est la valeur ajoutée. Autres candidats examinés : planétarium et muséum de l'Arquebuse (activité permanente intéressante, exposition temporaire proche de sa fin), escape games en salle. Aucun doublon avec les sujets récents ; écarter les ateliers de moutarde et de pain d'épices déjà traités.

## Affiliation

Booking.com : Hôtel des Ducs, chambres familiales et appartements au centre historique, pertinent pour un week-end consacré aux jeux et visites à pied. Offre vérifiée : https://www.booking.com/hotel/fr/des-ducs-dijon.tl.html (fiche partenaire consultée, utiliser la version française si vérifiée à la phase suivante). Aucun tarif ni disponibilité pour une date particulière garanti. Recherche de billetterie sur GetYourGuide, Tiqets et Klook sans offre correspondante identifiée pour les jeux retenus ; les offres trouvées chez les opérateurs directs ne sont pas des partenaires du runtime. Ne pas remplacer un jeu par une visite sans rapport. Pour les autres candidats, aucune billetterie partenaire précise identifiée dans les résultats ; l'hébergement central reste une piste secondaire naturelle pour un séjour à Dijon.

## Sources de départ

- Office de tourisme, parcours de la Chouette : https://www.destinationdijon.com/sejourner/on-a-teste-pour-vous/le-parcours-de-la-chouette-a-dijon/
- Office de tourisme, parcours urbains et livrets : https://www.destinationdijon.com/destination/dijon-destination-durable/nos-activites-bas-carbone/
- Urban Quest, jeu de piste Dijon : https://urbanquest.fr/jeux-de-piste/dijon/jeu-de-piste-a-dijon/
- Coddy, L'Alchimiste Dijon : https://www.coddygames.com/en/family-friends/game/the-alchemist-dijon
- Défi des Ducs, conditions d'âge et salles : https://www.ledefidesducs.com/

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
