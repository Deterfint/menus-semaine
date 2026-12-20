# Meny

Planificateur de menus familiaux : semaine, recettes, équilibre (groupes d'aliments, féculents, légumes, goûts) et liste de courses partagée (liste ou tuiles, articles libres ou tirés des menus).

En ligne : https://deterfint.github.io/menus-semaine/

## Partage familial
Les données sont synchronisées via Supabase (`config.js` : URL du projet + clé publique).
Chaque famille a une clé secrète, transmise par le lien d'invitation (`#k=…`) et jamais stockée dans ce dépôt.

Table et règle d'accès : voir `supabase.sql`.
