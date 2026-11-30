# Copa Verde

Application du tournoi Copa Verde (5 décembre) : suivi live des 3 terrains, télécommande sur téléphone, programme et responsables, poules, phases finales, inscriptions (paiement, régime, capitaine).

Tout le monde ayant le lien peut consulter **et modifier**, sans compte.

## Mise en route
1. **Base de données** : dans Supabase, ouvrir *SQL Editor*, coller le contenu de `supabase.sql`, cliquer *Run*.
2. **Clé** : dans `index.html`, remplacer `A_REMPLIR_cle_anon_publique` par la clé *anon / publishable* (Supabase > Project Settings > API). Cette clé est faite pour être publique ; ne jamais mettre la clé `service_role`.
3. **Mise en ligne** : GitHub > Settings > Pages > *Deploy from a branch* > `main` / `/ (root)`. Le site est ensuite à l'adresse `https://<utilisateur>.github.io/copa-verde/`.

## Pages
`#live` suivi (ordi) · `#telecommande` (téléphone) · `#programme` · `#poules` · `#finales` · `#inscriptions` · `#reglages`
