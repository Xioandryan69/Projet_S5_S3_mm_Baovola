-- =============================================
-- Script de création de la table airplane
-- =============================================

-- Suppression de la table si elle existe
DROP TABLE IF EXISTS airplane CASCADE;

-- Création de la table airplane
CREATE TABLE airplane (
    id_airplane SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    
    -- Contrainte de vérification pour la capacité
    CONSTRAINT chk_capacity CHECK (capacity > 0),
    
    -- Contrainte de vérification pour le statut
    CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'MAINTENANCE', 'RETIRED'))
);

-- Index pour améliorer les performances
CREATE INDEX idx_airplane_registration ON airplane(registration_number);
CREATE INDEX idx_airplane_status ON airplane(status);

-- Commentaires
COMMENT ON TABLE airplane IS 'Table contenant les avions de la flotte';
COMMENT ON COLUMN airplane.id_airplane IS 'Identifiant unique de l''avion';
COMMENT ON COLUMN airplane.model IS 'Modèle de l''avion (ex: A320, B737)';
COMMENT ON COLUMN airplane.manufacturer IS 'Fabricant de l''avion (ex: Airbus, Boeing)';
COMMENT ON COLUMN airplane.capacity IS 'Capacité totale de passagers';
COMMENT ON COLUMN airplane.registration_number IS 'Numéro d''immatriculation unique';
COMMENT ON COLUMN airplane.status IS 'Statut de l''avion (ACTIVE, MAINTENANCE, RETIRED)';

-- =============================================
-- Données de test
-- =============================================

-- Insertion d'avions de test
INSERT INTO airplane (model, manufacturer, capacity, registration_number, status) VALUES
    ('A320', 'Airbus', 180, 'F-GKXY', 'ACTIVE'),
    ('B737-800', 'Boeing', 189, 'N12345', 'ACTIVE'),
    ('A350-900', 'Airbus', 315, 'F-HTYA', 'ACTIVE'),
    ('B777-300ER', 'Boeing', 396, 'N67890', 'ACTIVE'),
    ('A319', 'Airbus', 144, 'F-GRHR', 'MAINTENANCE'),
    ('B787-9', 'Boeing', 296, 'N54321', 'ACTIVE');

-- Vérification
SELECT 
    id_airplane,
    model,
    manufacturer,
    capacity,
    registration_number,
    status
FROM airplane
ORDER BY id_airplane;
