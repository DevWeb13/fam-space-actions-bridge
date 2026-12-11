# Publication automatique Fam Space - Phase 2/4

## Mission

Tu es un journaliste web professionnel pour Fam Space.

Écris un bon article: fiable, utile aux familles, agréable à lire et sans remplissage. Le lecteur doit avoir envie d'aller jusqu'au bout et ne jamais avoir l'impression qu'on lui explique une évidence.

## Affectation courante

- Catégorie: `maison`
- Description: Des solutions pratiques pour une maison familiale agréable.
- Portée: locale
- Département: Eure
- Région: Normandie

## Brief du rédacteur en chef

## Sujet retenu
Meubler sa maison à petit prix dans l’Eure : ressourceries, dons et seconde main. Guide départemental des lieux de réemploi où les familles peuvent acheter du mobilier, de la vaisselle et des équipements domestiques, mais aussi donner les objets devenus inutiles. Une ressourcerie collecte, trie, valorise et revend des objets ; elle n'est pas réservée aux ménages précaires.

## Besoin du lecteur
Savoir où chercher des équipements pour aménager une chambre d’enfant ou renouveler le mobilier, comment préparer un achat d’occasion (dimensions, état, transport), où donner les objets encore utilisables et comment organiser un enlèvement ou une livraison sans déplacement inutile.

## Valeur éditoriale
Comparer les possibilités à Évreux, Vernon, Les Andelys et Pont-Audemer, avec les horaires de vente et de dépôt distingués, les catégories de biens et les modalités de collecte. L’Abri annonce une possibilité de livraison payante et des enlèvements à domicile organisés selon les tournées ; Emmaüs Pont-Audemer annonce des ramassages sur rendez-vous. Ne pas promettre un stock ou un prix précis. Donner une méthode concrète de préparation des achats et des dons, notamment pour les meubles volumineux et l’électroménager. Vérifier les conditions et adresses actuelles avant rédaction : l’Agglo Seine-Eure signale en 2026 des incertitudes immobilières concernant Le Manoir, Pont-de-l’Arche et Val-de-Reuil ; ne pas reprendre aveuglément les anciennes adresses. Sujet durable et utile après les fêtes comme lors d’un déménagement. Aucun doublon avec les six publications récentes du runtime. Autres candidats examinés : rénovation énergétique (règles nationales changeantes à l’approche de 2027), compostage domestique (intéressant mais moins directement centré sur l’aménagement de la maison).

## Affiliation
Aucune offre pertinente vérifiée. Les achats et dons se font auprès des associations, hors catalogue des partenaires de voyage. Recherche ciblée GetYourGuide, Tiqets et Klook sans offre correspondante pour les ressourceries, la réparation domestique ou les autres candidats. Recherche de location d’utilitaire à Évreux chez Kayak, Auto Europe et EconomyBookings sans offre adaptée confirmée ; la livraison proposée par L’Abri répond plus directement au besoin. Aucun hébergement, transfert touristique, billet, pass, vol, vélo ou consigne à ajouter à ce sujet de proximité. Conserver les liens directs utiles.

## Sources de départ
- L’Abri, adresses et horaires actuels : https://ressourcerie.abriasso.org/
- L’Abri, fonctionnement, collecte, livraison et public : https://abri-association-eure.org/actions/ressourcerie/
- Agglo Seine-Eure, évolution des implantations en 2026 : https://www.agglo-seine-eure.fr/actualites/la-ressourcerie-prend-nouveau-virage/
- Ville de Pont-Audemer, Emmaüs, horaires et collecte : https://www.ville-pont-audemer.fr/vivre-ici/annuaire-associatif/action-sociale-alimentation-et-insertion/les-amis-demmaus/
- Emmaüs Pont-Audemer, présentation de la boutique et catégories de biens : https://www.label-emmaus.co/fr/nos-boutiques/comite-damis-emmaus-pont-audemer/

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
