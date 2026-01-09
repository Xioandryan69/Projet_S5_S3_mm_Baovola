package com.airline.management.service;

import com.airline.management.dto.AirportDto;
import com.airline.management.model.Airport;

import java.util.List;

public interface AirportService {

    // =====================
    // API REST (DTO)
    // =====================
    Airport createAirport(AirportDto dto);

    Airport updateAirport(Long id, AirportDto dto);

    // =====================
    // MVC / JSP (Entity)
    // =====================
    Airport createAirport(Airport airport);

    Airport updateAirport(Airport airport);

    Airport getById(Long id);

    // =====================
    // Commun
    // =====================
    void deleteAirport(Long id);

    List<Airport> getAllAirports();

    List<Airport> searchAirports(String keyword);

    // Filtrage
    List<Airport> filterByCountry(String country);

    List<Airport> filterByCity(String city);

    List<String> getAllCountries();

    List<String> getAllCities();
}
