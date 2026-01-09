package com.airline.management.repository;

import com.airline.management.model.Airport;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AirportRepository extends JpaRepository<Airport, Long> {

    boolean existsByCodeIataIgnoreCase(String codeIata);

    List<Airport> findByCodeIataContainingIgnoreCaseOrCityContainingIgnoreCase(
            String codeIata,
            String city
    );

    // Filtrage par pays
    List<Airport> findByCountryIgnoreCase(String country);

    // Filtrage par ville
    List<Airport> findByCityIgnoreCase(String city);

    // Récupérer tous les pays distincts
    @org.springframework.data.jpa.repository.Query("SELECT DISTINCT a.country FROM Airport a ORDER BY a.country")
    List<String> findDistinctCountries();

    // Récupérer toutes les villes distinctes
    @org.springframework.data.jpa.repository.Query("SELECT DISTINCT a.city FROM Airport a ORDER BY a.city")
    List<String> findDistinctCities();
}
