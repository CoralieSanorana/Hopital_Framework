-- 1. Médecins
CREATE TABLE medecin (
    id SERIAL PRIMARY KEY,
    matricule VARCHAR(50) NOT NULL UNIQUE,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    date_naissance DATE,
    sexe VARCHAR(15),
    telephone VARCHAR(30),
    email VARCHAR(100),
    adresse VARCHAR(150),
    specialite VARCHAR(150),
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. Établissements médicaux
CREATE TABLE etablissement_medical (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(120) NOT NULL,
    adresse VARCHAR(150) NOT NULL,
    telephone VARCHAR(30),
    descriptions TEXT,
    date_creation TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 3. Médicaments (simple : nom, prix + description optionnelle)
CREATE TABLE medicament (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(120) NOT NULL UNIQUE,
    prix NUMERIC(12, 2) NOT NULL CHECK (prix >= 0),
    descriptions TEXT
);

-- 4. Consultations (liée au patient, au médecin et à l'établissement)
CREATE TABLE consultation (
    id SERIAL PRIMARY KEY,
    patient_id INT NOT NULL REFERENCES patient(id) ON DELETE CASCADE,
    medecin_id INT NOT NULL REFERENCES medecin(id) ON DELETE RESTRICT,
    etablissement_id INT NOT NULL REFERENCES etablissement_medical(id) ON DELETE RESTRICT,
    motif VARCHAR(255),
    diagnostique TEXT,
    date_heure TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 5. Paramètres vitaux relevés lors d'une consultation
CREATE TABLE parametre (
    id SERIAL PRIMARY KEY,
    consultation_id INT NOT NULL UNIQUE REFERENCES consultation(id) ON DELETE CASCADE,
    temperature NUMERIC(4, 1),          -- ex: 37.5 (°C)
    tension VARCHAR(20),                -- ex: "12/8" ou "120/80"
    poids NUMERIC(6, 2),                -- ex: 68.50 (kg)
    battement_coeur INT                 -- ex: 72 (bpm)
);

-- 6. Ordonnance liée à une consultation
CREATE TABLE ordonnance (
    id SERIAL PRIMARY KEY,
    consultation_id INT NOT NULL UNIQUE REFERENCES consultation(id) ON DELETE CASCADE,
    date_heure TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    remarques TEXT
);

-- 7. Détails de l'ordonnance : médicaments, fréquence et durée de prise
CREATE TABLE detail_ordonnance (
    id SERIAL PRIMARY KEY,
    ordonnance_id INT NOT NULL REFERENCES ordonnance(id) ON DELETE CASCADE,
    medicament_id INT NOT NULL REFERENCES medicament(id) ON DELETE RESTRICT,
    frequence VARCHAR(100) NOT NULL,    -- ex: "1 comprimé matin et soir" ou "3 fois / jour"
    duree INT NOT NULL CHECK (duree > 0),
    unite_duree VARCHAR(10) NOT NULL CHECK (unite_duree IN ('jours', 'semaines', 'mois', 'annees'))
);

-- Index utiles pour charger rapidement la fiche d'un patient
CREATE INDEX idx_consultation_patient_date ON consultation(patient_id, date_heure DESC);
CREATE INDEX idx_detail_ordonnance_ord ON detail_ordonnance(ordonnance_id);