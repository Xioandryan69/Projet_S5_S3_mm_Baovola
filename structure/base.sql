-- ================================
-- DATABASE : Airline Management
-- SGBD     : PostgreSQL
-- ================================

-- ================================
-- 1. RÉFÉRENTIELS
-- ================================

CREATE TABLE airport (
    id_airport SERIAL PRIMARY KEY,
    code_iata VARCHAR(3) UNIQUE NOT NULL,
    code_icao VARCHAR(4),
    name VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL
);

-- ========================================
-- Table AIRPLANE (Avions)
-- ========================================
CREATE TABLE IF NOT EXISTS airplane (
    id_airplane SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    manufacturer VARCHAR(100) NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity > 0),
    registration_number VARCHAR(50) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'MAINTENANCE', 'RETIRED'))
);

-- Données de test pour les avions
INSERT INTO airplane (model, manufacturer, capacity, registration_number, status) VALUES
('Boeing 737-800', 'Boeing', 189, 'F-GTAQ', 'ACTIVE'),
('Airbus A320', 'Airbus', 180, 'F-GKXY', 'ACTIVE'),
('Boeing 777-300ER', 'Boeing', 396, 'F-GSQJ', 'ACTIVE'),
('Airbus A350-900', 'Airbus', 315, 'F-HTYA', 'ACTIVE'),
('Boeing 787-9 Dreamliner', 'Boeing', 290, 'F-HRBA', 'MAINTENANCE')
ON CONFLICT (registration_number) DO NOTHING;

CREATE TABLE seat_class (
    id_seat_class SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL, -- ECONOMY, BUSINESS, FIRST
    label VARCHAR(50)
);

-- ================================
-- 2. FLOTTE & AVIONS
-- ================================

CREATE TABLE aircraft (
    id_aircraft SERIAL PRIMARY KEY,
    registration VARCHAR(20) UNIQUE NOT NULL,
    manufacturer VARCHAR(100),
    model VARCHAR(100),
    capacity INTEGER NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE' -- ACTIVE, MAINTENANCE, RETIRED
);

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
        REFERENCES seat_class(id_seat_class)
);

-- ================================
-- 3. VOLS
-- ================================

CREATE TABLE flight (
    id_flight SERIAL PRIMARY KEY,
    flight_number VARCHAR(20) NOT NULL,
    departure_airport INTEGER NOT NULL,
    arrival_airport INTEGER NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NOT NULL,
    status VARCHAR(20) DEFAULT 'SCHEDULED', -- SCHEDULED, DELAYED, CANCELLED

    CONSTRAINT fk_flight_departure_airport
        FOREIGN KEY (departure_airport)
        REFERENCES airport(id_airport),

    CONSTRAINT fk_flight_arrival_airport
        FOREIGN KEY (arrival_airport)
        REFERENCES airport(id_airport)
);

CREATE TABLE flight_instance (
    id_instance SERIAL PRIMARY KEY,
    id_flight INTEGER NOT NULL,
    flight_date DATE NOT NULL,
    id_aircraft INTEGER NOT NULL,
    available_seats INTEGER NOT NULL,

    CONSTRAINT fk_instance_flight
        FOREIGN KEY (id_flight)
        REFERENCES flight(id_flight),

    CONSTRAINT fk_instance_aircraft
        FOREIGN KEY (id_aircraft)
        REFERENCES aircraft(id_aircraft),

    CONSTRAINT uq_flight_instance UNIQUE (id_flight, flight_date)
);

-- ================================
-- 4. PASSAGERS
-- ================================

CREATE TABLE passenger (
    id_passenger SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    passport_number VARCHAR(50),
    nationality VARCHAR(50)
);

-- ================================
-- 5. RÉSERVATIONS
-- ================================

CREATE TABLE booking (
    id_booking SERIAL PRIMARY KEY,
    booking_ref VARCHAR(30) UNIQUE NOT NULL,
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'CONFIRMED' -- CONFIRMED, CANCELLED
);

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

-- ================================
-- 6. PAIEMENTS
-- ================================

CREATE TABLE payment (
    id_payment SERIAL PRIMARY KEY,
    id_booking INTEGER NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC(10,2) NOT NULL,
    method VARCHAR(20), -- CARD, CASH, MOBILE
    status VARCHAR(20) DEFAULT 'PAID',

    CONSTRAINT fk_payment_booking
        FOREIGN KEY (id_booking)
        REFERENCES booking(id_booking)
);

-- ================================
-- FIN DU SCRIPT
-- ================================
