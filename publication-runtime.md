# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `vie-pratique`
- Description: Des repères concrets pour faciliter le quotidien des familles.
- Portée: locale
- Département: Alpes-Maritimes
- Région: Provence-Alpes-Côte d’Azur

## Brief du rédacteur en chef

## Sujet retenu

Alpes-Maritimes, vie pratique. Titre de travail : « Aller à la neige sans voiture depuis Nice en famille : les bus de l'hiver 2026-2027 ». Guide pratique des transports saisonniers vers les stations de montagne, notamment Auron, Isola 2000, La Colmiane, et des alternatives régionales vers Valberg et Gréolières. Le réseau 100% Neige propose des cars réservables et des navettes locales pendant la saison hivernale.

## Besoin du lecteur

Choisir une station accessible selon son calendrier, organiser un aller-retour ou un séjour sans voiture avec des enfants, anticiper les bagages, les horaires de retour, les réservations et les déplacements entre hébergement et pistes. Le sujet est distinct du guide déjà publié sur le littoral sans voiture.

## Valeur éditoriale

Comparer les dessertes quotidiennes et celles limitées aux week-ends, jours fériés et vacances scolaires. Distinguer les cars 100% Neige, les lignes régulières et les navettes internes, ainsi que les réseaux ZOU et Lignes d'Azur. L'office de tourisme annonce 10 euros l'aller, 14 euros l'aller-retour et 7 euros par bagage supplémentaire pour les cars 100% Neige : vérifier les conditions exactes, notamment enfants, équipement et réservation, auprès du transporteur avant rédaction. Illustrer le budget familial et les contraintes d'une journée par rapport à un week-end. Les services saisonniers sont annoncés dès le 5 décembre 2026 pour les principales stations et jusqu'en mars ou avril 2027 ; ne pas garantir l'ouverture effective des pistes ni l'enneigement.

## Affiliation

Aucune offre équivalente aux cars publics confirmée dans les recherches ciblées GetYourGuide, Tiqets, Klook, Welcome Pickups et Kiwitaxi ; conserver la réservation officielle du transport. Besoin secondaire naturel pour un week-end : Booking.com, Beau deux pièces Isola 2000, appartement avec cuisine équipée et local à skis au Hameau, capacité annoncée de quatre voyageurs sur la fiche française : https://www.booking.com/hotel/fr/isola-2000-isola.fr.html . Vérifier capacité pour la composition familiale, frais de linge, accès aux navettes et disponibilité aux dates choisies ; aucun prix ni disponibilité garantis. Ne pas ajouter de location de voiture qui contredirait l'angle.

## Sources de départ

- Lignes d'Azur, dessertes hivernales, calendrier, navettes et réservation : https://www.lignesdazur.com/preparer-mon-voyage/aller-a-la-montagne/dans-les-stations-de-ski/
- Office de tourisme Nice Côte d'Azur, synthèse des cars 100% Neige, tarifs et réservation : https://www.explorenicecotedazur.com/pratique/se-deplacer/bus-stations-de-ski/
- Région Sud, fiches horaires ZOU 2026-2027, notamment lignes 652, 670 et 83 : https://zou.maregionsud.fr/fiches-horaires-des-bus-zou/alpes-maritimes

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
