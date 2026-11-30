CREATE DATABASE medicextra;
\c medicextra

CREATE SEQUENCE patient_id_seq START 1;

CREATE TABLE patient (
    id_patient VARCHAR(50) PRIMARY KEY
    DEFAULT 'PAT' || LPAD(nextval('patient_id_seq')::text, 4, '0'),
    nom VARCHAR(100),
    prenom VARCHAR(100),
    contact VARCHAR(100),
    email VARCHAR(100)
);

CREATE SEQUENCE medecin_id_seq START 1;

CREATE TABLE medecin (
    id_medecin VARCHAR(50) PRIMARY KEY
    DEFAULT 'MED' || LPAD(nextval('medecin_id_seq')::text, 4, '0'),
    nom VARCHAR(100),
    prenom VARCHAR(100),
    contact VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE utilisateur (
    id_utilisateur SERIAL PRIMARY KEY,
    login VARCHAR(50) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'medecin', 'patient')),
    id_medecin VARCHAR(50) REFERENCES medecin(id_medecin),
    id_patient VARCHAR(50) REFERENCES patient(id_patient)
);

INSERT INTO medecin(nom, prenom, contact, email)
VALUES ('Martin', 'Claire', '0102030405', 'claire.martin@medic.test');

INSERT INTO patient(nom, prenom, contact, email)
VALUES ('Dupont', 'Jean', '0612345678', 'jean.dupont@medic.test');

INSERT INTO utilisateur(login, mot_de_passe, role, id_medecin, id_patient)
SELECT 'admin', 'admin', 'admin', NULL, NULL
UNION ALL
SELECT 'medecin', 'medecin', 'medecin',
       (SELECT id_medecin FROM medecin ORDER BY id_medecin LIMIT 1), NULL
UNION ALL
SELECT 'patient', 'patient', 'patient', NULL,
       (SELECT id_patient FROM patient WHERE email = 'jean.dupont@medic.test' LIMIT 1);
