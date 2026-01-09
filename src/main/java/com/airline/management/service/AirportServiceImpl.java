package com.airline.management.service;

import com.airline.management.dto.AirportDto;
import com.airline.management.model.Airport;
import com.airline.management.repository.AirportRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AirportServiceImpl implements AirportService {

    private final AirportRepository airportRepository;

    public AirportServiceImpl(AirportRepository airportRepository) {
        this.airportRepository = airportRepository;
    }

    // =====================
    // API REST (DTO)
    // =====================
    @Override
    public Airport createAirport(AirportDto dto) {
        String codeIata = dto.getCodeIata().toUpperCase();

        if (airportRepository.existsByCodeIataIgnoreCase(codeIata)) {
            throw new RuntimeException("Code IATA déjà existant");
        }

        Airport airport = new Airport();
        airport.setCodeIata(codeIata);
        airport.setName(dto.getName());
        airport.setCity(dto.getCity());
        airport.setCountry(dto.getCountry());

        return airportRepository.save(airport);
    }

    @Override
    public Airport updateAirport(Long id, AirportDto dto) {
        Airport airport = getById(id);

        airport.setName(dto.getName());
        airport.setCity(dto.getCity());
        airport.setCountry(dto.getCountry());

        return airportRepository.save(airport);
    }

    // =====================
    // MVC / JSP (Entity)
    // =====================
    @Override
    public Airport createAirport(Airport airport) {
        airport.setCodeIata(airport.getCodeIata().toUpperCase());

        if (airportRepository.existsByCodeIataIgnoreCase(airport.getCodeIata())) {
            throw new RuntimeException("Code IATA déjà existant");
        }

        return airportRepository.save(airport);
    }

    @Override
    public Airport updateAirport(Airport airport) {
        Airport existing = getById(airport.getIdAirport());

        existing.setName(airport.getName());
        existing.setCity(airport.getCity());
        existing.setCountry(airport.getCountry());

        return airportRepository.save(existing);
    }

    @Override
    public Airport getById(Long id) {
        return airportRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Aéroport introuvable"));
    }

    // =====================
    // Commun
    // =====================
    @Override
    public void deleteAirport(Long id) {
        Airport airport = getById(id);
        airportRepository.delete(airport);
    }

    @Override
    public List<Airport> getAllAirports() {
        return airportRepository.findAll();
    }

    @Override
    public List<Airport> searchAirports(String keyword) {
        return airportRepository
                .findByCodeIataContainingIgnoreCaseOrCityContainingIgnoreCase(keyword, keyword);
    }

    @Override
    public List<Airport> filterByCountry(String country) {
        return airportRepository.findByCountryIgnoreCase(country);
    }

    @Override
    public List<Airport> filterByCity(String city) {
        return airportRepository.findByCityIgnoreCase(city);
    }

    @Override
    public List<String> getAllCountries() {
        return airportRepository.findDistinctCountries();
    }

    @Override
    public List<String> getAllCities() {
        return airportRepository.findDistinctCities();
    }
}
