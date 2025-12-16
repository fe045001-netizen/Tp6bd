SELECT 
    et.nom AS etudiant,
    c.titre AS cours,
    ex.date_examen,
    ex.score
FROM EXAMEN ex
INNER JOIN INSCRIPTION i ON ex.inscription_id = i.id
INNER JOIN ETUDIANT et ON i.etudiant_id = et.id
INNER JOIN ENSEIGNEMENT ens ON i.enseignement_id = ens.id
INNER JOIN COURS c ON ens.cours_id = c.id;

SELECT 
    et.id AS etudiant_id,
    et.nom,
    COUNT(ex.id) AS nb_examens
FROM ETUDIANT et
LEFT JOIN INSCRIPTION i ON i.etudiant_id = et.id
LEFT JOIN EXAMEN ex ON ex.inscription_id = i.id
GROUP BY et.id, et.nom;

SELECT 
    c.id AS cours_id,
    c.titre,
    COUNT(DISTINCT i.etudiant_id) AS nb_etudiants
FROM COURS c
RIGHT JOIN ENSEIGNEMENT ens ON ens.cours_id = c.id
LEFT JOIN INSCRIPTION i ON i.enseignement_id = ens.id
GROUP BY c.id, c.titre;


SELECT 
    et.nom AS etudiant,
    p.nom AS professeur
FROM ETUDIANT et
CROSS JOIN PROFESSEUR p
LIMIT 20;


CREATE VIEW vue_performances AS
SELECT 
    et.id AS etudiant_id,
    et.nom,
    AVG(ex.score) AS moyenne_score
FROM ETUDIANT et
LEFT JOIN INSCRIPTION i ON i.etudiant_id = et.id
LEFT JOIN EXAMEN ex ON ex.inscription_id = i.id
GROUP BY et.id, et.nom;

WITH top_cours AS (
    SELECT 
        ens.cours_id,
        AVG(ex.score) AS moyenne_score
    FROM ENSEIGNEMENT ens
    JOIN INSCRIPTION i ON i.enseignement_id = ens.id
    JOIN EXAMEN ex ON ex.inscription_id = i.id
    GROUP BY ens.cours_id
    ORDER BY moyenne_score DESC
    LIMIT 3
)
SELECT 
    c.titre,
    c.credits,
    t.moyenne_score
FROM top_cours t
JOIN COURS c ON t.cours_id = c.id;
