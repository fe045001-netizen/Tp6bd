-- 1️⃣ Création de la base de données
CREATE DATABASE universite
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Sélection de la base
USE universite;

-- 2️⃣ Création des tables

-- Table ETUDIANT
CREATE TABLE ETUDIANT (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- Table PROFESSEUR
CREATE TABLE PROFESSEUR (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    departement VARCHAR(100) NOT NULL
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- Table COURS
CREATE TABLE COURS (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    code VARCHAR(20) NOT NULL UNIQUE,
    credits INT NOT NULL
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- Table ENSEIGNEMENT
CREATE TABLE ENSEIGNEMENT (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cours_id INT NOT NULL,
    professeur_id INT,
    semestre VARCHAR(20) NOT NULL,
    FOREIGN KEY (cours_id) REFERENCES COURS(id) ON DELETE CASCADE,
    FOREIGN KEY (professeur_id) REFERENCES PROFESSEUR(id) ON DELETE SET NULL
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

-- Table INSCRIPTION
CREATE TABLE INSCRIPTION (
    id INT AUTO_INCREMENT PRIMARY KEY,
    etudiant_id INT NOT NULL,
    enseignement_id INT NOT NULL,
    date_inscription DATE NOT NULL,
    FOREIGN KEY (etudiant_id) REFERENCES ETUDIANT(id) ON DELETE CASCADE,
    FOREIGN KEY (enseignement_id) REFERENCES ENSEIGNEMENT(id) ON DELETE CASCADE,
    UNIQUE(etudiant_id, enseignement_id)  -- Empêche double inscription
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;


CREATE TABLE EXAMEN (
    id INT AUTO_INCREMENT PRIMARY KEY,
    inscription_id INT NOT NULL,
    date_examen DATE NOT NULL,
    score DECIMAL(4,2) NOT NULL CHECK(score BETWEEN 0 AND 20),
    FOREIGN KEY (inscription_id) REFERENCES INSCRIPTION(id) ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci;

INSERT INTO PROFESSEUR (nom, email, departement)
VALUES 
('Dr. Martin', 'martin@univ.com', 'Informatique'),
('Dr. Dupont', 'dupont@univ.com', 'Mathématiques');


INSERT INTO ETUDIANT (nom, email)
VALUES 
('Alice', 'alice@univ.com'),
('Bob', 'bob@univ.com');


INSERT INTO COURS (titre, code, credits)
VALUES
('Algorithmique', 'CS101', 5),
('Bases de données', 'CS102', 4),
('Calcul', 'MATH101', 5);


INSERT INTO ENSEIGNEMENT (cours_id, professeur_id, semestre)
VALUES
(1, 1, 'S1'),
(2, 1, 'S1');

INSERT INTO INSCRIPTION (etudiant_id, enseignement_id, date_inscription)
VALUES
(1,1,'2025-09-01'),
(1,2,'2025-09-02'),
(2,1,'2025-09-01'),
(2,2,'2025-09-02');


INSERT INTO EXAMEN (inscription_id, date_examen, score)
VALUES
(1, '2025-12-16', 18),
(2, '2025-12-16', 15),
(3, '2025-12-16', 17),
(4, '2025-12-16', 19);

SELECT e.nom, e.email
FROM ETUDIANT e
JOIN INSCRIPTION i ON e.id = i.etudiant_id
JOIN ENSEIGNEMENT ens ON i.enseignement_id = ens.id
JOIN COURS c ON ens.cours_id = c.id
WHERE c.code = 'CS101';

SELECT nom, email
FROM PROFESSEUR
WHERE departement = 'Informatique';

SELECT *
FROM INSCRIPTION i
JOIN ETUDIANT e ON i.etudiant_id = e.id
WHERE e.nom = 'Alice'
ORDER BY i.date_inscription DESC;

SELECT c.titre, COUNT(i.id) AS nb_inscriptions
FROM COURS c
LEFT JOIN ENSEIGNEMENT ens ON ens.cours_id = c.id
LEFT JOIN INSCRIPTION i ON i.enseignement_id = ens.id
GROUP BY c.id, c.titre;

SELECT c.titre, COUNT(i.id) AS nb_inscriptions
FROM COURS c
LEFT JOIN ENSEIGNEMENT ens ON ens.cours_id = c.id
LEFT JOIN INSCRIPTION i ON i.enseignement_id = ens.id
GROUP BY c.id, c.titre
HAVING COUNT(i.id) > 10;

SELECT ens.semestre, ROUND(AVG(ex.score),2) AS moyenne_score
FROM EXAMEN ex
JOIN INSCRIPTION i ON ex.inscription_id = i.id
JOIN ENSEIGNEMENT ens ON i.enseignement_id = ens.id
GROUP BY ens.semestre;

ALTER TABLE EXAMEN
ADD COLUMN commentaire TEXT;
