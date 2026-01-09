-- =====================================================
-- DATABASE : Airline Management System
-- SGBD     : PostgreSQL
-- Objectif : Gestion complète d’une compagnie aérienne
-- =====================================================

-- =====================================================
-- 1. TABLES DE RÉFÉRENCE (Données stables)
-- =====================================================

-- -----------------------------------------------------
-- Table : airport
-- Rôle  : Référentiel des aéroports desservis
-- Utilité métier :
--   - Définir les routes aériennes
--   - Normaliser les villes et pays
--   - Utiliser les codes IATA / ICAO
-- -----------------------------------------------------
CREATE TABLE airport (
    id_airport SERIAL PRIMARY KEY,
    code_iata VARCHAR(3) UNIQUE NOT NULL,     -- Code IATA (ex: TNR, CDG)
    code_icao VARCHAR(4),                     -- Code ICAO (ex: FMMI)
    name VARCHAR(150) NOT NULL,               -- Nom de l'aéroport
    city VARCHAR(100) NOT NULL,               -- Ville
    country VARCHAR(100) NOT NULL              -- Pays
);

-- -----------------------------------------------------
-- Table : seat_class
-- Rôle  : Classes de voyage
-- Utilité métier :
--   - Gestion des tarifs
--   - Répartition des sièges
--   - Statistiques par classe
-- -----------------------------------------------------
CREATE TABLE seat_class (
    id_seat_class SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,          -- ECONOMY, BUSINESS, FIRST
    label VARCHAR(50)                          -- Libellé affiché
);

-- =====================================================
-- 2. FLOTTE & CONFIGURATION DES AVIONS
-- =====================================================

-- -----------------------------------------------------
-- Table : aircraft
-- Rôle  : Avions réels appartenant à la compagnie
-- Utilité métier :
--   - Affectation aux vols
--   - Suivi de la maintenance
--   - Gestion de la flotte
-- -----------------------------------------------------
CREATE TABLE aircraft (
    id_aircraft SERIAL PRIMARY KEY,
    registration VARCHAR(20) UNIQUE NOT NULL, -- Immatriculation réelle
    manufacturer VARCHAR(100),                -- Airbus, Boeing, etc.
    model VARCHAR(100),                       -- A320, B737...
    capacity INTEGER NOT NULL,                -- Capacité maximale
    status VARCHAR(20) DEFAULT 'ACTIVE'       -- ACTIVE, MAINTENANCE, RETIRED
);

-- -----------------------------------------------------
-- Table : aircraft_seat
-- Rôle  : Répartition des sièges par classe pour un avion
-- Utilité métier :
--   - Définir la configuration cabine
--   - Base du calcul des places disponibles
-- -----------------------------------------------------
CREATE TABLE aircraft_seat (
    id_aircraft_seat SERIAL PRIMARY KEY,
    id_aircraft INTEGER NOT NULL,
    id_seat_class INTEGER NOT NULL,
    seat_count INTEGER NOT NULL,

    CONSTRAINT fk_aircraft_seat_aircraft
        FOREIGN KEY (id_aircraft)
        REFERENCES aircraft(id_aircraft),

    CONSTRAINT fk_aircraft_seat_class
        FOREIGN KEY (id_seat_class)
        REFERENCES seat_class(id_seat_class),

    CONSTRAINT uq_aircraft_seat UNIQUE (id_aircraft, id_seat_class)
);

-- =====================================================
-- 3. VOLS
-- =====================================================

-- -----------------------------------------------------
-- Table : flight
-- Rôle  : Vol théorique (ligne aérienne régulière)
-- Utilité métier :
--   - Définir les routes
--   - Horaires standards
--   - Numéro de vol officiel
-- -----------------------------------------------------
CREATE TABLE flight (
    id_flight SERIAL PRIMARY KEY,
    flight_number VARCHAR(20) NOT NULL,        -- Ex: MD123
    departure_airport INTEGER NOT NULL,
    arrival_airport INTEGER NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'SCHEDULED',    -- SCHEDULED, CANCELLED

    CONSTRAINT fk_flight_departure_airport
        FOREIGN KEY (departure_airport)
        REFERENCES airport(id_airport),

    CONSTRAINT fk_flight_arrival_airport
        FOREIGN KEY (arrival_airport)
        REFERENCES airport(id_airport),

    CONSTRAINT chk_airport_diff
        CHECK (departure_airport <> arrival_airport)
);

-- -----------------------------------------------------
-- Table : flight_instance
-- Rôle  : Vol réel à une date donnée
-- Utilité métier :
--   - Vente des billets
--   - Affectation avion
--   - Suivi opérationnel
-- -----------------------------------------------------
CREATE TABLE flight_instance (
    id_instance SERIAL PRIMARY KEY,
    id_flight INTEGER NOT NULL,
    flight_date DATE NOT NULL,
    id_aircraft INTEGER NOT NULL,

    CONSTRAINT fk_instance_flight
        FOREIGN KEY (id_flight)
        REFERENCES flight(id_flight),

    CONSTRAINT fk_instance_aircraft
        FOREIGN KEY (id_aircraft)
        REFERENCES aircraft(id_aircraft),

    CONSTRAINT uq_flight_instance
        UNIQUE (id_flight, flight_date)
);

-- =====================================================
-- 4. GESTION DES SIÈGES PAR VOL
-- =====================================================

-- -----------------------------------------------------
-- Table : flight_instance_seat
-- Rôle  : Nombre de sièges par classe pour un vol réel
-- Utilité métier :
--   - Vente par classe
--   - Contrôle des disponibilités
-- -----------------------------------------------------
CREATE TABLE flight_instance_seat (
    id_instance INTEGER NOT NULL,
    id_seat_class INTEGER NOT NULL,
    total_seats INTEGER NOT NULL,
    remaining_seats INTEGER NOT NULL,

    PRIMARY KEY (id_instance, id_seat_class),

    CONSTRAINT fk_fis_instance
        FOREIGN KEY (id_instance)
        REFERENCES flight_instance(id_instance),

    CONSTRAINT fk_fis_seat_class
        FOREIGN KEY (id_seat_class)
        REFERENCES seat_class(id_seat_class)
);

-- =====================================================
-- 5. PASSAGERS
-- =====================================================

-- -----------------------------------------------------
-- Table : passenger
-- Rôle  : Informations personnelles des voyageurs
-- Utilité métier :
--   - Identification légale
--   - Historique des voyages
-- -----------------------------------------------------
CREATE TABLE passenger (
    id_passenger SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    passport_number VARCHAR(50),
    nationality VARCHAR(50)
);

-- =====================================================
-- 6. RÉSERVATIONS & BILLETS
-- =====================================================

-- -----------------------------------------------------
-- Table : booking
-- Rôle  : Réservation commerciale
-- Utilité métier :
--   - Regrouper plusieurs billets
--   - Gérer annulation / paiement
-- -----------------------------------------------------
CREATE TABLE booking (
    id_booking SERIAL PRIMARY KEY,
    booking_ref VARCHAR(30) UNIQUE NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'CONFIRMED'     -- CONFIRMED, CANCELLED
);

-- -----------------------------------------------------
-- Table : ticket
-- Rôle  : Billet individuel
-- Utilité métier :
--   - Lien passager / vol / réservation
--   - Prix réel payé
-- -----------------------------------------------------
CREATE TABLE ticket (
    id_ticket SERIAL PRIMARY KEY,
    id_booking INTEGER NOT NULL,
    id_passenger INTEGER NOT NULL,
    id_instance INTEGER NOT NULL,
    id_seat_class INTEGER NOT NULL,
    price NUMERIC(10,2) NOT NULL,

    CONSTRAINT fk_ticket_booking
        FOREIGN KEY (id_booking)
        REFERENCES booking(id_booking),

    CONSTRAINT fk_ticket_passenger
        FOREIGN KEY (id_passenger)
        REFERENCES passenger(id_passenger),

    CONSTRAINT fk_ticket_instance
        FOREIGN KEY (id_instance)
        REFERENCES flight_instance(id_instance),

    CONSTRAINT fk_ticket_seat_class
        FOREIGN KEY (id_seat_class)
        REFERENCES seat_class(id_seat_class)
);

-- =====================================================
-- 7. PAIEMENTS
-- =====================================================

-- -----------------------------------------------------
-- Table : payment
-- Rôle  : Paiements liés aux réservations
-- Utilité métier :
--   - Suivi comptable
--   - Paiement partiel ou multiple
-- -----------------------------------------------------
CREATE TABLE payment (
    id_payment SERIAL PRIMARY KEY,
    id_booking INTEGER NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(10,2) NOT NULL,
    method VARCHAR(20),                        -- CARD, CASH, MOBILE
    status VARCHAR(20) DEFAULT 'PAID',         -- PAID, PENDING, FAILED

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (id_booking)
        REFERENCES booking(id_booking)
);

-- =====================================================
-- FIN DU SCRIPT
-- =====================================================
