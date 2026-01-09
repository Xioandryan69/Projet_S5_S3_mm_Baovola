-- ================================
-- SEAT CLASSES
-- ================================
INSERT INTO seat_class (code, label) VALUES
('ECONOMY', 'Economy Class'),
('BUSINESS', 'Business Class'),
('FIRST', 'First Class')
ON CONFLICT (code) DO NOTHING;


-- ================================
-- AIRPORTS
-- ================================
INSERT INTO airport (code_iata, code_icao, name, city, country) VALUES

-- France
('CDG', 'LFPG', 'Charles de Gaulle Airport', 'Paris', 'France'),
('ORY', 'LFPO', 'Orly Airport', 'Paris', 'France'),
('NCE', 'LFMN', 'Nice Cote d Azur Airport', 'Nice', 'France'),
('LYS', 'LFLL', 'Lyon Saint Exupery Airport', 'Lyon', 'France'),

-- United States
('JFK', 'KJFK', 'John F Kennedy International Airport', 'New York', 'United States'),
('LAX', 'KLAX', 'Los Angeles International Airport', 'Los Angeles', 'United States'),
('MIA', 'KMIA', 'Miami International Airport', 'Miami', 'United States'),

-- United Kingdom
('LHR', 'EGLL', 'London Heathrow Airport', 'London', 'United Kingdom'),
('LGW', 'EGKK', 'London Gatwick Airport', 'London', 'United Kingdom'),

-- Germany
('FRA', 'EDDF', 'Frankfurt Airport', 'Frankfurt', 'Germany'),
('MUC', 'EDDM', 'Munich Airport', 'Munich', 'Germany'),

-- Spain
('MAD', 'LEMD', 'Madrid Barajas Airport', 'Madrid', 'Spain'),
('BCN', 'LEBL', 'Barcelona El Prat Airport', 'Barcelona', 'Spain'),

-- Italy
('FCO', 'LIRF', 'Rome Fiumicino Airport', 'Rome', 'Italy'),
('MXP', 'LIMC', 'Milan Malpensa Airport', 'Milan', 'Italy'),

-- Middle East / Asia
('DXB', 'OMDB', 'Dubai International Airport', 'Dubai', 'United Arab Emirates'),
('SIN', 'WSSS', 'Singapore Changi Airport', 'Singapore', 'Singapore'),
('HKG', 'VHHH', 'Hong Kong International Airport', 'Hong Kong', 'China'),
('NRT', 'RJAA', 'Narita International Airport', 'Tokyo', 'Japan')

ON CONFLICT (code_iata) DO NOTHING;

SELECT 'Initial data inserted successfully' AS status;
SELECT * FROM seat_class;
SELECT code_iata, name, city, country FROM airport ORDER BY country, city;

-- Insertion de données dans la table airplane
INSERT INTO airplane (model, manufacturer, capacity, registration_number, status) VALUES
('A320', 'Airbus', 180, 'F-GKXL', 'ACTIVE'),
('B737-800', 'Boeing', 189, 'N12345', 'ACTIVE'),
('A350-900', 'Airbus', 325, 'F-WWCF', 'MAINTENANCE'),
('B787-9', 'Boeing', 290, 'N67890', 'ACTIVE'),
('ATR 72-600', 'ATR', 70, 'F-HBTR', 'RETIRED'),
('A330-300', 'Airbus', 300, 'F-GZCD', 'ACTIVE'),
('B747-400', 'Boeing', 416, 'N747BA', 'MAINTENANCE'),
('Embraer E190', 'Embraer', 100, 'PR-EMB', 'ACTIVE');
