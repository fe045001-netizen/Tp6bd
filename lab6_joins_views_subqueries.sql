USE bibliotheque;
SELECT e.id, a.nom, e.date_debut
FROM emprunt e
INNER JOIN abonne a 
  ON e.abonne_id = a.id;
SELECT o.titre, MAX(e.date_debut) AS dernier_emprunt
FROM ouvrage o
LEFT JOIN emprunt e 
  ON e.ouvrage_id = o.id
GROUP BY o.id, o.titre;
SELECT a.nom AS abonne, au.nom AS auteur
FROM abonne a
CROSS JOIN auteur au;
CREATE VIEW vue_emprunts_par_abonne AS
SELECT 
    a.id, 
    a.nom, 
    COUNT(e.ouvrage_id) AS total_emprunts
FROM abonne a
LEFT JOIN emprunt e 
  ON e.abonne_id = a.id
GROUP BY a.id, a.nom;
SELECT * 
FROM vue_emprunts_par_abonne
WHERE total_emprunts > 5;
DROP VIEW vue_emprunts_par_abonne;
SELECT 
  titre,
  (SELECT COUNT(*) 
   FROM emprunt e 
   WHERE e.ouvrage_id = o.id
  ) AS nb_emprunts
FROM ouvrage o;

SELECT nom, email
FROM abonne
WHERE id IN (
  SELECT abonne_id
  FROM emprunt
  GROUP BY abonne_id
  HAVING COUNT(*) > 3
);

SELECT a.nom,
  (SELECT o.titre 
   FROM emprunt e2 
   JOIN ouvrage o ON e2.ouvrage_id = o.id
   WHERE e2.abonne_id = a.id
   ORDER BY e2.date_debut
   LIMIT 1
  ) AS premier_titre
FROM abonne a;
CREATE VIEW vue_emprunts_mensuels AS
SELECT 
  YEAR(date_debut) AS annee,
  MONTH(date_debut) AS mois,
  COUNT(*) AS total_emprunts
FROM emprunt
GROUP BY annee, mois;
SELECT v.annee, v.mois, v.total_emprunts
FROM vue_emprunts_mensuels v
WHERE v.total_emprunts = (
  SELECT MAX(total_emprunts)
  FROM vue_emprunts_mensuels
  WHERE annee = v.annee
);
SELECT a.id, a.nom
FROM AUTEUR a
LEFT JOIN OUVRAGE o 
  ON o.auteur_id = a.id
WHERE o.id IS NULL;

CREATE VIEW vue_abonnes_actifs_mensuel AS
SELECT 
    YEAR(e.date_debut) AS annee,
    MONTH(e.date_debut) AS mois,
    COUNT(DISTINCT e.abonne_id) AS abonnes_actifs
FROM EMPRUNT e
GROUP BY YEAR(e.date_debut), MONTH(e.date_debut);

SELECT 
    o.id AS ouvrage_id,
    o.titre,
    e.abonne_id,
    e.date_debut AS derniere_date_emprunt
FROM OUVRAGE o
JOIN EMPRUNT e 
  ON e.ouvrage_id = o.id
WHERE e.date_debut = (
    SELECT MAX(e2.date_debut)
    FROM EMPRUNT e2
    WHERE e2.ouvrage_id = o.id
);
