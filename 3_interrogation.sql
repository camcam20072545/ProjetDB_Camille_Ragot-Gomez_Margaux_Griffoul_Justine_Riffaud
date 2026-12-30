-- Voir "scenario_utilisation.docx"
-- R1. Données : les événements passés et leurs dates, du plus récent au plus ancien.
-- Pourquoi : choisir les dates des prochains CTF dans le même calendrier.
SELECT nom_evenement, debut, fin
FROM evenement
ORDER BY debut DESC;

-- R2. Données : les pays des joueurs, sans doublons.
-- Pourquoi : savoir dans quels pays communiquer et en quelles langues.
SELECT DISTINCT pays
FROM joueur
ORDER BY pays;

-- R3. Données : les épreuves "Facile" valant au plus 100 points.
-- Pourquoi : s'en inspirer pour une catégorie débutants.
SELECT titre, nom_domaine, points
FROM epreuve
WHERE difficulte = 'Facile' AND points <= 100
ORDER BY points;

-- R4. Données : les épreuves les plus dures ("Difficile" ou "Insane").
-- Pourquoi : préparer des épreuves du même niveau pour les équipes expérimentées.
SELECT titre, nom_domaine, difficulte, points
FROM epreuve
WHERE difficulte = 'Difficile' OR difficulte = 'Insane'
ORDER BY points DESC;

-- R5. Données : les indices qui coûtent au moins 40 points.
-- Pourquoi : vérifier que le prix des indices les plus chers reste raisonnable.
SELECT titre, texte, cout
FROM indice
WHERE cout >= 40
ORDER BY cout DESC;

-- R6. Données : nombre d'épreuves et points moyens par domaine (au moins 3 épreuves).
-- Pourquoi : voir les domaines les plus représentés pour mieux équilibrer.
SELECT nom_domaine, COUNT(*) AS nombre_epreuves, AVG(points) AS points_moyens
FROM epreuve
GROUP BY nom_domaine
HAVING COUNT(*) >= 3
ORDER BY nombre_epreuves DESC;

-- R7. Données : points minimum, maximum et moyens par difficulté.
-- Pourquoi : fixer un barème cohérent (difficultés ayant au moins 2 épreuves).
SELECT difficulte, MIN(points) AS minimum, MAX(points) AS maximum, AVG(points) AS moyenne
FROM epreuve
GROUP BY difficulte
HAVING COUNT(*) >= 2
ORDER BY moyenne;

-- R8. Données : les épreuves ayant reçu au moins 4 soumissions.
-- Pourquoi : identifier les épreuves qui ont le plus intéressé les joueurs.
SELECT titre, COUNT(*) AS nombre_soumissions
FROM soumission
GROUP BY titre
HAVING COUNT(*) >= 4
ORDER BY nombre_soumissions DESC;

-- R9. Données : les équipes ayant participé à au moins 3 événements et leur score total.
-- Pourquoi : inviter en priorité les équipes fidèles.
SELECT nom_equipe, COUNT(*) AS nombre_participants, SUM(score) AS score_total
FROM participer
GROUP BY nom_equipe
HAVING COUNT(*) >= 3
ORDER BY score_total DESC;

-- R10. Données : chaque événement avec l'organisateur qui l'a créé et son email.
-- Pourquoi : recontacter les organisateurs pour la nouvelle saison.
SELECT e.nom_evenement, o.pseudo, o.email
FROM evenement AS e
JOIN organisateur AS o
ON e.pseudo = o.pseudo
ORDER BY e.debut;

-- R11. Données : le classement de chaque événement avec le capitaine de l'équipe.
-- Pourquoi : contacter les capitaines des équipes les mieux classées.
SELECT p.nom_evenement, p.classement, p.nom_equipe, eq.capitaine, p.score
FROM participer AS p
JOIN equipe AS eq
ON p.nom_equipe = eq.nom_equipe
ORDER BY p.nom_evenement, p.classement;

-- R12. Données : les domaines ayant eu au moins 3 mauvaises réponses.
-- Pourquoi : repérer où les joueurs ont des difficultés et proposer des ateliers.
SELECT e.nom_domaine, COUNT(*) AS nombre_echecs
FROM soumission AS s
JOIN epreuve AS e
ON s.titre = e.titre
WHERE s.resultat = FALSE
GROUP BY e.nom_domaine
HAVING COUNT(*) >= 3
ORDER BY nombre_echecs DESC;

-- R13. Données : les épreuves dont les indices ont été débloqués au moins 2 fois.
-- Pourquoi : ces énoncés sont peut-être à clarifier avant d'être réutilisés.
SELECT i.titre, COUNT(*) AS nombre_deblocages
FROM debloquer AS d
JOIN indice AS i
ON d.id_indice = i.id_indice
GROUP BY i.titre
HAVING COUNT(*) >= 2
ORDER BY nombre_deblocages DESC;

-- R14. Données : les joueurs ayant gagné au moins 1000 points avec leurs bonnes réponses.
-- Pourquoi : proposer aux meilleurs joueurs de tester les futures épreuves.
SELECT j.pseudo, j.email, SUM(e.points) AS total_points
FROM joueur AS j
JOIN soumission as s
ON j.pseudo = s.pseudo
JOIN epreuve AS e
ON s.titre = e.titre
WHERE s.resultat = TRUE
GROUP BY j.pseudo, j.email
HAVING SUM(e.points) >= 1000
ORDER BY total_points DESC;

-- R15. Données : les équipes disqualifiées, avec la date et le motif.
-- Pourquoi : garder un suivi des sanctions.
-- (Une date vide (NULL) ne vérifie pas la condition : seules les disqualifications restent.)
SELECT nom_equipe, nom_evenement, date_disqualification, motif_disqualification
FROM participer
WHERE date_disqualification >= '2025-01-01'
ORDER BY date_disqualification;

-- R16. Données : les membres des équipes disqualifiées.
-- Pourquoi : surveiller ces joueurs lors des prochains événements.
SELECT j.pseudo, j.email, a.nom_equipe, p.nom_evenement
FROM participer AS p
JOIN appartenir AS a
ON p.nom_equipe = a.nom_equipe
JOIN joueur AS j
ON a.pseudo = j.pseudo
WHERE p.date_disqualification >= '2025-01-01'
ORDER BY a.nom_equipe, j.pseudo;

-- R17. Données : les joueurs ayant proposé au moins 2 mauvais flags.
-- Pourquoi : repérer d'éventuels essais au hasard.
SELECT pseudo, COUNT(*) AS mauvaises_reponses
FROM soumission
WHERE resultat = FALSE
GROUP BY pseudo
HAVING COUNT(*) >= 2
ORDER BY mauvaises_reponses DESC;

-- R18. Données : qui a résolu l'épreuve "Heap Feast", quand, et dans quelle équipe.
-- Pourquoi : détecter des réussites trop rapprochées (partage de flag).
SELECT s.date_et_heure, s.pseudo, a.nom_equipe
FROM soumission AS s
JOIN appartenir AS a
ON s.pseudo = a.pseudo
WHERE s.titre = 'Heap Feast' AND s.resultat = TRUE
ORDER BY s.date_et_heure;
