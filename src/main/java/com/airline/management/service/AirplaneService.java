package com.airline.management.service;

import com.airline.management.model.Airplane;

import java.util.List;
import java.util.Optional;

public interface AirplaneService {
    
    List<Airplane> getAllAirplanes();
    
    Optional<Airplane> getAirplaneById(Long id);
    
    Airplane createAirplane(Airplane airplane);
    
    Airplane updateAirplane(Airplane airplane);
    
    void deleteAirplane(Long id);
    
    Optional<Airplane> findByRegistrationNumber(String registrationNumber);
}
