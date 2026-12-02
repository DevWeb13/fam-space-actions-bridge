# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `vie-pratique`
- Description: Des repères concrets pour faciliter le quotidien des familles.
- Portée: locale
- Département: Corse-du-Sud
- Région: Corse

## Brief du rédacteur en chef

## Sujet retenu

« Arriver à Ajaccio en famille sans voiture : navette, taxi et bagages ». Guide pratique pour organiser les premiers et derniers kilomètres entre l'aéroport Napoléon Bonaparte, le centre-ville et les correspondances ferroviaires ou maritimes. La nouvelle tarification de la navette depuis janvier 2026 rend la comparaison particulièrement utile aux familles, résidentes comme visiteuses.

## Besoin du lecteur

Choisir un transport adapté au nombre de voyageurs, aux bagages, aux enfants et à l'heure d'arrivée ; savoir acheter les titres avant de monter, prévoir les correspondances et trouver une solution pour les valises entre deux transports. Distinguer les droits des résidents accrédités des tarifs visiteurs.

## Valeur éditoriale

Comparer le bus ligne 11 (8 € par voyage pour les non-résidents, achat préalable par application ou SMS MUVI8 au 93020) et le taxi ou transfert réservé, sans promettre de tarif fixe non vérifié. Illustrer le budget de quatre voyageurs payant chacun plein tarif (32 €), vérifier les éventuelles exemptions enfants avant rédaction. Expliquer les fréquences annoncées par CAPAMOVE (15 minutes en journée du lundi au samedi, 30 minutes le soir, dimanche et jours fériés), distinguer fréquence et amplitude réelle, vérifier les horaires hivernaux et les arrêts. Prévoir sièges enfants, capacité bagages et correspondances, sans garantir leur disponibilité. Angle distinct de l'article récent sur la location de voiture à Ajaccio et de celui sur Porto-Vecchio sans voiture. Autres candidats étudiés : transports scolaires (CAPAMOVE, Collectivité de Corse, Sud Corse ; démarches principales déjà passées pour 2026-2027), réemploi des jouets et encombrants (SYVADEC et CAPA ; utile mais sans offre partenaire naturelle). 

## Affiliation

- Welcome Pickups : transfert aéroport à Ajaccio, offre locale vérifiée sur https://www.welcomepickups.com/ajaccio/ ; demander un devis selon trajet, date, nombre de passagers et besoins de sièges enfants. Ne pas reprendre les informations de bus anciennes du partenaire.
- Radical Storage : consigne près du port d'Ajaccio, réservation en ligne, https://radicalstorage.com/fr/consigne-a-bagages/ajaccio/gare-ferroviaire/consigne-bagages-pres-du-port-d-x27-ajaccio ; vérifier horaires et prix pour la date choisie. Besoin secondaire naturel pour une correspondance ou une attente avant départ.
- Pas d'hébergement ajouté artificiellement : le besoin traité est le transfert, y compris pour les résidents, et non le choix d'un séjour.

## Sources de départ

- CAPAMOVE, nouvelle tarification et modalités d'achat : https://www.capamove.corsica/nouvelle-tarification-pour-la-navette-bus-aeroport-centre-ville-dajaccio/
- Office de tourisme d'Ajaccio, transports urbains et périurbains : https://www.ajaccio-tourisme.com/organiser-mon-sejour/se-deplacer/transports-urbains-et-navette-maritime/
- Air Corsica, services et situation de l'aéroport : https://www.aircorsica.com/ajaccio/aeroport-ajaccio.html
- Ajaccio Radio Taxis, service aéroport : https://www.taxis-ajaccio.fr/services/taxi-aeroport-ajaccio
- Ajaccio Radio Taxis, correspondances ports et gares : https://www.allo-taxis-ajaccio.com/transfert-ports-gares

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
