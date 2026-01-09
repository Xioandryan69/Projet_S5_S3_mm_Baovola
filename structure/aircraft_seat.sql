-- =============================================
-- Script de création de la table aircraft_seat
-- =============================================

-- Suppression de la table si elle existe
DROP TABLE IF EXISTS aircraft_seat CASCADE;

-- Création de la table aircraft_seat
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

-- Commentaires sur la table et les colonnes
COMMENT ON TABLE aircraft_seat IS 'Table contenant les sièges des avions';
COMMENT ON COLUMN aircraft_seat.id_seat IS 'Identifiant unique du siège';
COMMENT ON COLUMN aircraft_seat.seat_number IS 'Numéro du siège (ex: 12A, 5C)';
COMMENT ON COLUMN aircraft_seat.seat_class IS 'Classe du siège (ECONOMY, PREMIUM_ECONOMY, BUSINESS, FIRST)';
COMMENT ON COLUMN aircraft_seat.is_window_seat IS 'Indique si le siège est côté hublot';
COMMENT ON COLUMN aircraft_seat.is_aisle_seat IS 'Indique si le siège est côté allée';
COMMENT ON COLUMN aircraft_seat.is_emergency_exit IS 'Indique si le siège est une sortie de secours';
COMMENT ON COLUMN aircraft_seat.is_available IS 'Indique si le siège est disponible';
COMMENT ON COLUMN aircraft_seat.base_price IS 'Prix de base du siège en euros';
COMMENT ON COLUMN aircraft_seat.airplane_id IS 'Référence vers l''avion';
COMMENT ON COLUMN aircraft_seat.notes IS 'Notes ou remarques sur le siège';

-- =============================================
-- Données de test
-- =============================================

-- Insertion de sièges pour l'avion 1 (si existant)
-- Configuration typique d'un Boeing 737 : 3-3 (ABC-DEF)
-- Rangées 1-3 : Business
-- Rangées 4-30 : Economy

DO $$
DECLARE
    v_airplane_id INTEGER;
    v_row INTEGER;
    v_col CHAR(1);
    v_seat_number VARCHAR(5);
    v_seat_class VARCHAR(20);
    v_is_window BOOLEAN;
    v_is_aisle BOOLEAN;
    v_is_emergency BOOLEAN;
    v_base_price NUMERIC(10, 2);
BEGIN
    -- Vérifier si un avion existe
    SELECT id_airplane INTO v_airplane_id FROM airplane LIMIT 1;
    
    IF v_airplane_id IS NOT NULL THEN
        -- Générer des sièges pour l'avion (configuration 3-3)
        FOR v_row IN 1..30 LOOP
            FOREACH v_col IN ARRAY ARRAY['A', 'B', 'C', 'D', 'E', 'F'] LOOP
                v_seat_number := v_row || v_col;
                
                -- Déterminer la classe
                IF v_row <= 3 THEN
                    v_seat_class := 'BUSINESS';
                    v_base_price := 500.00;
                ELSE
                    v_seat_class := 'ECONOMY';
                    v_base_price := 100.00;
                END IF;
                
                -- Déterminer la position
                v_is_window := v_col IN ('A', 'F');
                v_is_aisle := v_col IN ('C', 'D');
                v_is_emergency := v_row IN (12, 13); -- Sorties de secours typiques
                
                -- Ajustement du prix pour les sorties de secours
                IF v_is_emergency AND v_seat_class = 'ECONOMY' THEN
                    v_base_price := 120.00;
                END IF;
                
                -- Insérer le siège
                INSERT INTO aircraft_seat (
                    seat_number, seat_class, is_window_seat, is_aisle_seat,
                    is_emergency_exit, is_available, base_price, airplane_id
                ) VALUES (
                    v_seat_number, v_seat_class, v_is_window, v_is_aisle,
                    v_is_emergency, TRUE, v_base_price, v_airplane_id
                );
            END LOOP;
        END LOOP;
        
        RAISE NOTICE 'Sièges générés avec succès pour l''avion %', v_airplane_id;
    ELSE
        RAISE NOTICE 'Aucun avion trouvé. Créez d''abord un avion.';
    END IF;
END $$;

-- =============================================
-- Vérification
-- =============================================

-- Afficher le nombre de sièges par classe
SELECT 
    seat_class,
    COUNT(*) as total_seats,
    SUM(CASE WHEN is_available THEN 1 ELSE 0 END) as available_seats
FROM aircraft_seat
GROUP BY seat_class
ORDER BY seat_class;

-- Afficher quelques exemples de sièges
SELECT 
    seat_number,
    seat_class,
    CASE 
        WHEN is_window_seat THEN '🪟 ' 
        ELSE '' 
    END ||
    CASE 
        WHEN is_aisle_seat THEN '🚶 ' 
        ELSE '' 
    END ||
    CASE 
        WHEN is_emergency_exit THEN '🚪 ' 
        ELSE '' 
    END as position,
    base_price,
    CASE WHEN is_available THEN 'Disponible' ELSE 'Occupé' END as status
FROM aircraft_seat
LIMIT 20;
