-- =============================================
-- Script de correction : Nettoyer la table aircraft_seat
-- Supprimer les colonnes obsolètes (id_aircraft, id_seat_class, id_aircraft_seat)
-- =============================================

-- Supprimer les anciennes données et recréer la table avec le bon schéma
DROP TABLE IF EXISTS aircraft_seat CASCADE;

-- Recréer la table avec le schéma correct
CREATE TABLE aircraft_seat (
    id_seat SERIAL PRIMARY KEY,
    seat_number VARCHAR(5) NOT NULL,
    seat_class VARCHAR(20) NOT NULL,
    is_window_seat BOOLEAN DEFAULT FALSE,
    is_aisle_seat BOOLEAN DEFAULT FALSE,
    is_emergency_exit BOOLEAN DEFAULT FALSE,
    is_available BOOLEAN DEFAULT TRUE,
    base_price NUMERIC(10, 2),
    airplane_id INTEGER NOT NULL,
    notes VARCHAR(500),
    
    -- Contrainte de clé étrangère
    CONSTRAINT fk_aircraft_seat_airplane 
        FOREIGN KEY (airplane_id) 
        REFERENCES airplane(id_airplane) 
        ON DELETE CASCADE,
    
    -- Contrainte unique : un numéro de siège par avion
    CONSTRAINT uk_airplane_seat_number 
        UNIQUE (airplane_id, seat_number),
    
    -- Contrainte de vérification pour la classe de siège
    CONSTRAINT chk_seat_class 
        CHECK (seat_class IN ('ECONOMY', 'PREMIUM_ECONOMY', 'BUSINESS', 'FIRST')),
    
    -- Contrainte pour le prix positif
    CONSTRAINT chk_base_price 
        CHECK (base_price IS NULL OR base_price >= 0)
);

-- Index pour améliorer les performances
CREATE INDEX idx_aircraft_seat_airplane ON aircraft_seat(airplane_id);
CREATE INDEX idx_aircraft_seat_class ON aircraft_seat(seat_class);
CREATE INDEX idx_aircraft_seat_available ON aircraft_seat(is_available);
CREATE INDEX idx_aircraft_seat_number ON aircraft_seat(seat_number);

-- Commentaires
COMMENT ON TABLE aircraft_seat IS 'Table contenant les sièges des avions';
COMMENT ON COLUMN aircraft_seat.id_seat IS 'Identifiant unique du siège';
COMMENT ON COLUMN aircraft_seat.seat_number IS 'Numéro du siège (ex: 12A, 5C)';
COMMENT ON COLUMN aircraft_seat.seat_class IS 'Classe du siège (ECONOMY, PREMIUM_ECONOMY, BUSINESS, FIRST)';
COMMENT ON COLUMN aircraft_seat.is_window_seat IS 'Indique si le siège est côté hublot';
COMMENT ON COLUMN aircraft_seat.is_aisle_seat IS 'Indique si le siège est côté allée';
COMMENT ON COLUMN aircraft_seat.is_emergency_exit IS 'Indique si le siège est une sortie de secours';
COMMENT ON COLUMN aircraft_seat.is_available IS 'Indique si le siège est disponible pour réservation';
COMMENT ON COLUMN aircraft_seat.base_price IS 'Prix de base du siège en euros';
COMMENT ON COLUMN aircraft_seat.airplane_id IS 'Référence vers l''avion (clé étrangère)';
COMMENT ON COLUMN aircraft_seat.notes IS 'Notes ou remarques spéciales sur le siège';

-- Recréer les index si nécessaires
DROP INDEX IF EXISTS idx_aircraft_seat_airplane;
CREATE INDEX IF NOT EXISTS idx_aircraft_seat_airplane ON aircraft_seat(airplane_id);
