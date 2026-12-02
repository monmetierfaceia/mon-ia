alter table monia.benchmark_questions add column if not exists code text unique, add column if not exists theme text, add column if not exists expected_reference text;
insert into monia.benchmark_questions (code, niche, theme, question, expected_reference) values
('RH-01', 'rh-france', 'Contrat', 'Un CDD peut-il être renouvelé deux fois, et quelle est la durée maximale totale ?', 'L.1243-13 (à vérifier)'),
('RH-02', 'rh-france', 'Contrat', 'Quelle est la durée maximale de la période d''essai d''un cadre en CDI, renouvellement compris ?', 'L.1221-19 et L.1221-21 (à vérifier)'),
('RH-03', 'rh-france', 'Contrat', 'Quel délai de prévenance l''employeur doit-il respecter pour rompre une période d''essai après 2 mois de présence ?', 'L.1221-25 (à vérifier)'),
('RH-04', 'rh-france', 'Rupture', 'Comment calculer l''indemnité légale de licenciement pour 7 ans et 4 mois d''ancienneté et 3 200 € bruts mensuels ?', 'L.1234-9 et R.1234-2 (à vérifier)'),
('RH-05', 'rh-france', 'Rupture', 'Quelles sont les étapes et les délais d''une rupture conventionnelle individuelle ?', 'L.1237-11 à L.1237-16 (à vérifier)'),
('RH-06', 'rh-france', 'Rupture', 'Quelle est la durée du préavis légal de licenciement pour un salarié non cadre ayant 18 mois d''ancienneté ?', 'L.1234-1 (à vérifier)'),
('RH-07', 'rh-france', 'Rupture', 'Un salarié démissionnaire peut-il être dispensé de préavis, et qui paie alors l''indemnité compensatrice ?', 'L.1237-1, L.1234-5 (à vérifier)'),
('RH-08', 'rh-france', 'Temps de travail', 'Un salarié en forfait jours peut-il refuser de travailler un samedi ?', 'L.3121-58 et suivants (à vérifier)'),
('RH-09', 'rh-france', 'Temps de travail', 'Comment sont majorées les 8 premières heures supplémentaires en l''absence d''accord collectif ?', 'L.3121-36 (à vérifier)'),
('RH-10', 'rh-france', 'Temps de travail', 'Quelle est la durée minimale de repos quotidien et hebdomadaire ?', 'L.3131-1, L.3132-2 (à vérifier)'),
('RH-11', 'rh-france', 'Congés', 'Combien de jours de congés payés acquiert un salarié pendant un arrêt maladie non professionnel ?', 'L.3141-5 (réforme 2024, à vérifier)'),
('RH-12', 'rh-france', 'Congés', 'Le 1er mai travaillé doit-il être payé double ?', 'L.3133-6 (à vérifier)'),
('RH-13', 'rh-france', 'Paie', 'Comment calculer le maintien de salaire employeur pendant un arrêt maladie pour un salarié ayant 3 ans d''ancienneté ?', 'L.1226-1, D.1226-1 (à vérifier)'),
('RH-14', 'rh-france', 'Paie', 'Comment calculer la réduction générale des cotisations patronales (ex-réduction Fillon) pour un salaire de 1,2 SMIC ?', 'L.241-13 CSS (à vérifier, paramètres annuels)'),
('RH-15', 'rh-france', 'Paie', 'Comment proratiser un salaire mensuel pour une entrée en cours de mois ?', 'Pratique de paie, méthodes jours ouvrés / calendaires (à vérifier)'),
('RH-16', 'rh-france', 'Représentation', 'À partir de quel effectif faut-il mettre en place un CSE, et en combien de temps ?', 'L.2311-2 (à vérifier)'),
('RH-17', 'rh-france', 'Santé et sécurité', 'Quelles sont les obligations de l''employeur face à un signalement de harcèlement moral ?', 'L.1152-1, L.4121-1 (à vérifier)'),
('RH-18', 'rh-france', 'SIRH et données', 'Combien de temps un SIRH peut-il conserver les données d''un salarié après son départ ?', 'RGPD art. 5 ; référentiel CNIL gestion du personnel (à vérifier)'),
('RH-19', 'rh-france', 'SIRH et données', 'Un salarié peut-il demander l''accès à toutes les données RH le concernant, et dans quel délai répondre ?', 'RGPD art. 15 et 12 (à vérifier)'),
('RH-20', 'rh-france', 'SIRH et données', 'Quels indicateurs l''index de l''égalité professionnelle impose-t-il, et à partir de quel effectif ?', 'L.1142-8, D.1142-2 (à vérifier, directive transparence salariale 2026)')
on conflict (code) do nothing;
