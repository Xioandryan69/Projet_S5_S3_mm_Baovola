# Script PowerShell pour initialiser la structure du projet Spring Boot
# Compagnie Aérienne - Airline Management System

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Configuration du projet Spring Boot  " -ForegroundColor Cyan
Write-Host "  Airline Management System            " -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Création des dossiers principaux
Write-Host "Création de la structure des dossiers..." -ForegroundColor Yellow

# Dossiers Java
mkdir -Force src\main\java\com\airline\management
mkdir -Force src\main\java\com\airline\management\model
mkdir -Force src\main\java\com\airline\management\repository
mkdir -Force src\main\java\com\airline\management\service
mkdir -Force src\main\java\com\airline\management\controller
mkdir -Force src\main\java\com\airline\management\dto
mkdir -Force src\main\java\com\airline\management\enums
mkdir -Force src\main\java\com\airline\management\exception

# Dossiers Resources
mkdir -Force src\main\resources
mkdir -Force src\main\resources\static
mkdir -Force src\main\resources\templates

# Dossiers Test
mkdir -Force src\test\java\com\airline\management

Write-Host "✓ Dossiers créés avec succès" -ForegroundColor Green
Write-Host ""

# Création des fichiers Model
Write-Host "Création des fichiers Model..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\model\Flight.java
New-Item -Force src\main\java\com\airline\management\model\Passenger.java
New-Item -Force src\main\java\com\airline\management\model\Booking.java
New-Item -Force src\main\java\com\airline\management\model\Airport.java
New-Item -Force src\main\java\com\airline\management\model\Aircraft.java
Write-Host "✓ Fichiers Model créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers Enum
Write-Host "Création des fichiers Enum..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\enums\FlightStatus.java
New-Item -Force src\main\java\com\airline\management\enums\BookingStatus.java
Write-Host "✓ Fichiers Enum créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers Exception
Write-Host "Création des fichiers Exception..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\exception\GlobalExceptionHandler.java
New-Item -Force src\main\java\com\airline\management\exception\ResourceNotFoundException.java
New-Item -Force src\main\java\com\airline\management\exception\BusinessException.java
New-Item -Force src\main\java\com\airline\management\exception\ErrorResponse.java
Write-Host "✓ Fichiers Exception créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers Repository
Write-Host "Création des fichiers Repository..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\repository\FlightRepository.java
New-Item -Force src\main\java\com\airline\management\repository\PassengerRepository.java
New-Item -Force src\main\java\com\airline\management\repository\BookingRepository.java
New-Item -Force src\main\java\com\airline\management\repository\AirportRepository.java
New-Item -Force src\main\java\com\airline\management\repository\AircraftRepository.java
Write-Host "✓ Fichiers Repository créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers Service
Write-Host "Création des fichiers Service..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\service\FlightService.java
New-Item -Force src\main\java\com\airline\management\service\PassengerService.java
New-Item -Force src\main\java\com\airline\management\service\BookingService.java
New-Item -Force src\main\java\com\airline\management\service\AirportService.java
New-Item -Force src\main\java\com\airline\management\service\AircraftService.java
Write-Host "✓ Fichiers Service créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers Controller
Write-Host "Création des fichiers Controller..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\controller\FlightController.java
New-Item -Force src\main\java\com\airline\management\controller\PassengerController.java
New-Item -Force src\main\java\com\airline\management\controller\BookingController.java
New-Item -Force src\main\java\com\airline\management\controller\AirportController.java
New-Item -Force src\main\java\com\airline\management\controller\AircraftController.java
Write-Host "✓ Fichiers Controller créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers DTO
Write-Host "Création des fichiers DTO..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\dto\FlightDTO.java
New-Item -Force src\main\java\com\airline\management\dto\BookingDTO.java
New-Item -Force src\main\java\com\airline\management\dto\PassengerDTO.java
Write-Host "✓ Fichiers DTO créés" -ForegroundColor Green
Write-Host ""

# Création de la classe principale
Write-Host "Création de la classe principale..." -ForegroundColor Yellow
New-Item -Force src\main\java\com\airline\management\AirlineManagementApplication.java
Write-Host "✓ Classe principale créée" -ForegroundColor Green
Write-Host ""

# Création des fichiers de configuration
Write-Host "Création des fichiers de configuration..." -ForegroundColor Yellow
New-Item -Force src\main\resources\application.properties
New-Item -Force src\main\resources\application-dev.properties
New-Item -Force src\main\resources\application-prod.properties
Write-Host "✓ Fichiers de configuration créés" -ForegroundColor Green
Write-Host ""

# Création des fichiers racine
Write-Host "Création des fichiers racine..." -ForegroundColor Yellow
New-Item -Force pom.xml
New-Item -Force .gitignore
New-Item -Force README.md
Write-Host "✓ Fichiers racine créés" -ForegroundColor Green
Write-Host ""

# Création du fichier de test
Write-Host "Création des fichiers de test..." -ForegroundColor Yellow
New-Item -Force src\test\java\com\airline\management\AirlineManagementApplicationTests.java
Write-Host "✓ Fichiers de test créés" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Structure du projet créée avec succès!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Prochaines étapes:" -ForegroundColor Yellow
Write-Host "1. Copier le contenu de pom.xml" -ForegroundColor White
Write-Host "2. Copier le contenu de application.properties" -ForegroundColor White
Write-Host "3. Remplir les fichiers Java avec le code" -ForegroundColor White
Write-Host "4. Exécuter: mvn clean install" -ForegroundColor White
Write-Host "5. Créer la base de données PostgreSQL" -ForegroundColor White
Write-Host ""
Write-Host "Pour afficher la structure:" -ForegroundColor Yellow
Write-Host "tree /f" -ForegroundColor White
Write-Host ""