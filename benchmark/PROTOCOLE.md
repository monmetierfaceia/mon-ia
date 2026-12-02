# Protocole du banc d'essai

But : prouver, question par question, si l'assistant spécialisé fait mieux qu'une IA généraliste sans instructions.

1. Pour chaque question de `questions-rh.json`, obtenir deux réponses : assistant spécialisé (mode « Comparer » du prototype) et IA généraliste.
2. Anonymiser : mélanger l'ordre (A/B) avant notation.
3. Noter chaque réponse sur 10, à l'aveugle, avec la grille :
   - Exactitude juridique (4 pts) : règle correcte, pas d'erreur sur les seuils et délais.
   - Sources (2 pts) : articles ou sources officielles cités et pertinents.
   - Nuances (2 pts) : convention collective, effectif, accord d'entreprise, année des montants signalés.
   - Utilité (2 pts) : réponse actionnable, calcul détaillé quand il y en a un.
4. Un expert RH externe valide les notes (sinon le résultat reste « non validé »).
5. Critère de succès (hypothèse H1) : l'assistant spécialisé obtient une meilleure note sur au moins 60 % des questions.
6. Enregistrer les résultats dans `monia.benchmark_results` (Supabase), avec `blind = true`.

Limites : les questions de cette première version sont rédigées par l'équipe, pas collectées auprès d'utilisateurs ; les références « à vérifier » doivent être confirmées sur Légifrance avant publication.
