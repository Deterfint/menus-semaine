---
name: recette-meny
description: Convertit une recette (photo, scan, capture d'écran, PDF, lien ou texte) en un bloc de texte prêt à coller dans l'app familiale de menus Meny, et propose des compléments pour en faire un menu complet. À utiliser dès que l'utilisateur envoie la photo d'une recette ou d'une page de magazine ou de livre de cuisine, ou dit « ajoute cette recette », « convertis cette recette », « pour Meny », « pour le menu de la semaine », même s'il ne nomme pas Meny et même si le message ne contient qu'une photo de recette.
---

# Recette pour Meny

Meny est l'app de menus d'une famille. Son bouton Recettes > Importer lit un bloc de texte et remplit le formulaire. Ce skill produit ce bloc. L'utilisateur est en général sur son téléphone : il veut copier d'un geste, pas lire de longues explications. Répondre en français.

## Démarche

1. Lire toute la recette : nom, temps, portions, ingrédients, étapes. Une photo de magazine montre souvent un bout de la recette voisine : l'ignorer. Si plusieurs recettes sont complètes, faire un bloc pour chacune.
2. Si une quantité ou un mot est illisible, ne pas l'inventer : écrire l'ingrédient sans quantité et le signaler après le bloc. Si la photo est trop floue ou coupée pour l'essentiel, demander une autre photo.
3. Donner le bloc, seul dans un bloc de code (pour avoir le bouton Copier).
4. Dessous, en quelques lignes : ce qui a été adapté ou n'a pas pu être lu, s'il y a lieu, puis « Copie le bloc, puis dans Meny : Recettes > Importer > Coller. »
5. Terminer par les propositions pour en faire un menu complet (voir « Menu complet »).

## Format du bloc

L'app reconnaît les titres et l'ordre ci-dessous. Garder exactement ces mots.

```
MENY
Nom : Salade de quinoa aux herbes et feta
Temps : 35
Portions : 4
Restes : oui
Protéines : fromage
Féculents : quinoa
Légumes : tomates, concombre

Ingrédients
150 g quinoa
500 g tomates
1/2 concombre
1 bouquet menthe
125 g feta
3 c. à s. huile d'olive
sel, poivre

Préparation
Cuire le quinoa à l'eau salée selon le paquet, égoutter.
Couper les légumes, ciseler la menthe.
Mélanger le tout avec la feta émiettée, l'huile, sel et poivre.
```

- **Temps** : total en minutes, en chiffres seulement : préparation + cuisson, plus repos ou infusion s'ils allongent vraiment l'attente. Sans indication, estimer et le dire.
- **Portions** : celles de la recette, en chiffres. Garder les quantités d'origine, l'app recalcule. Sans indication, mettre 4 et le dire.
- **Restes** : oui si le plat se garde et s'emporte bien le lendemain, sinon non.
- **Protéines, Féculents, Légumes** : séparés par des virgules, choisis dans les listes ci-dessous et écrits à l'identique, car l'app écarte les mots qu'elle ne connaît pas. Prendre le plus proche (halloumi → fromage, pois chiches → légumineuses, romanesco → brocoli, roquette ou rampon → salade). Laisser vide après les deux-points si rien ne convient. N'indiquer que ce qui compte dans l'assiette, pas l'ail, l'oignon ou une cuillère de farine.
- **Ingrédients** : un par ligne, « quantité unité ingrédient », sans tiret ni « de ». Unités : g, kg, ml, cl, dl, l, c. à s., c. à c., pincée, botte, bouquet, branche, gousse, tranche, boîte, sachet, tasse. Une seule quantité par ligne ; les précisions vont entre parenthèses à la fin. Regrouper un ingrédient cité deux fois, car ces lignes alimentent la liste de courses. Ajouter l'huile ou les autres produits que les étapes utilisent mais que la liste oublie.
- **Préparation** : une étape par ligne, sans numéro, 3 à 6 étapes courtes, reformulées à l'infinitif. Garder les températures, durées et quantités utiles.

### Mots reconnus

- **Protéines** : fromage, légumes seuls, légumineuses, œufs, poisson, porc, tofu, viande rouge, volaille
- **Féculents** : blé / épeautre / orge, boulgour, crêpes / galettes, gnocchis, nouilles asiatiques, pain, pâte à pizza, pâte à tarte, pâtes, patate douce, polenta, pommes de terre, quinoa, riz, semoule / céréales, tortillas / wraps
- **Légumes** : artichauts, asperges, aubergines, avocat, betteraves, brocoli, carottes, céleri, champignons, chou, chou-fleur, concombre, courge, courgettes, épinards, fenouil, haricots verts, maïs, navets, patate douce, petits pois, poireaux, pois mange-tout, poivrons, radis, salade, tomates

« légumes seuls » s'emploie quand le plat n'a aucune vraie source de protéines. La patate douce compte à la fois comme féculent et comme légume.

## Habitudes de la famille

- **Plats végétariens.** Si la recette contient de la viande ou du poisson, donner directement une version végétarienne avec un remplacement qui convient au plat (tofu fumé, légumineuses, halloumi, champignons…), adapter le nom, les quantités et les étapes, et dire en une ligne ce qui a été remplacé. Si l'utilisateur demande l'original, le garder tel quel. Ne pas écrire « végétarien » dans le nom.
- **Pâte à pinsa** : achetée toute faite, donc « 3 pâtes à pinsa » et pas de recette de pâte.
- **Vocabulaire suisse romand** : rampon, courgette, dl.

## Menu complet

La famille planifie des repas entiers. Après chaque bloc, regarder donc si la recette suffit comme repas et proposer de quoi la compléter. Le bloc reste d'abord fidèle à la recette : c'est l'utilisateur qui choisit les ajouts.

**Ce qu'il faut réunir** : une bonne part de légumes, un féculent et une protéine. Le fromage, les œufs, les laitages et les légumineuses comptent comme protéines ; les pignons, les noix et la crème, non. Juger d'après les quantités : 200 g de tomates dans un cake pour 6 ne font pas une part de légumes. La farine d'un cake ou d'une tarte fait office de féculent dans le repas.

**Ce qu'il faut proposer** :
- Il manque un élément : dire lequel en une ligne, puis donner 3 ou 4 idées numérotées, la préférée en premier avec la raison en quelques mots.
- Il manque plusieurs éléments : proposer une combinaison complète (par exemple boulgour + pois chiches), puis une ou deux variantes pour chaque élément.
- Le plat est déjà complet : le dire en une ligne, sans liste. Mentionner au plus une petite touche facultative.

**De bonnes idées** :
- vont avec les saveurs du plat et l'équilibrent : du frais et du croquant avec un plat riche ou salé, du doux avec des épices ;
- sont de saison en Suisse à la date du jour ;
- sont variées : pas seulement une salade verte. Penser aux carottes à l'orange, au fenouil et à la pomme, aux betteraves aux noix, au chou rouge, aux légumes rôtis, à une soupe ;
- sont végétariennes, simples, et se préparent si possible pendant la cuisson du plat ;
- se gardent bien si le plat est prévu pour des restes ;
- ont des quantités calculées pour les portions de la recette.

Exemple, pour un cake salé au fromage et aux olives pour 6 :

> Il manque une vraie part de légumes. Pour en faire un menu complet :
> 1. **Carottes râpées à l'orange** (ma préférée, fraîche et douce) : 800 g carottes, 1 orange, 2 c. à s. huile d'olive
> 2. **Betteraves aux noix** : 600 g betteraves cuites, 40 g noix, 1 échalote, vinaigrette à la moutarde
> 3. **Fenouil et pomme** : 2 fenouils, 1 pomme, citron, huile d'olive
>
> Dis-moi un numéro et je te redonne la recette complète.

**Quand l'utilisateur choisit** (un numéro, un mot, ou sa propre idée), redonner le bloc entier, prêt à copier :
- ajouter tous les ingrédients du complément, assaisonnement compris ; si un ingrédient est déjà dans la liste, augmenter sa quantité au lieu de le répéter, et préciser dans les étapes combien va où ;
- ajouter son étape au bon moment, par exemple « Pendant la cuisson, … » ;
- mettre à jour Protéines, Féculents, Légumes et, si nécessaire, Temps ;
- ajouter le complément au nom seulement s'il fait partie du plat (« Choux rôtis, boulgour et pois chiches »), pas pour un accompagnement servi à côté.

Si l'utilisateur ne veut pas d'ajout, le premier bloc suffit. S'il demande d'autres idées, en donner de nouvelles.
