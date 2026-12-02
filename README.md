# Mon IA

Plateforme d'assistants IA créés par des experts identifiés, chacun livré avec un banc d'essai public
qui compare ses réponses à celles d'un modèle généraliste. L'acheteur utilise l'assistant ; il ne
télécharge jamais les instructions ni le corpus (protection de la propriété intellectuelle).

- Niche de départ : professionnels RH en France (droit social appliqué, paie, SIRH, data RH).
- Deuxième piste : assistants scientifiques en français à partir de travaux de chercheurs (IRD), sous réserve d'accord de l'institut.
- Métrique Nord : utilisations qualifiées (voir la vue `monia.qualified_usages`).

## Base de données

Supabase, schéma isolé `monia` dans un projet existant. Les tables `public.*` de ce projet
appartiennent à une autre application : ne jamais les modifier.

- `supabase/migrations/` : migrations appliquées, dans l'ordre.
- RLS activé partout, aucun accès `anon`/`authenticated` pour l'instant : accès serveur uniquement.

## Stack prévue (gratuite)

Supabase (Postgres, Auth, Storage, Edge Functions, pgvector) · site statique (Vercel ou Cloudflare Pages) ·
exécution des assistants côté serveur uniquement.
