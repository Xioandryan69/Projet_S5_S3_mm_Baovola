package com.airline.management.service;

import com.airline.management.model.Airplane;
import com.airline.management.repository.AirplaneRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class AirplaneServiceImpl implements AirplaneService {

    private final AirplaneRepository airplaneRepository;

    public AirplaneServiceImpl(AirplaneRepository airplaneRepository) {
        this.airplaneRepository = airplaneRepository;
    }

    @Override
    public List<Airplane> getAllAirplanes() {
        return airplaneRepository.findAll();
    }

    @Override
    public Optional<Airplane> getAirplaneById(Long id) {
        return airplaneRepository.findById(id);
    }

    @Override
    public Airplane createAirplane(Airplane airplane) {
        return airplaneRepository.save(airplane);
    }

    @Override
    public Airplane updateAirplane(Airplane airplane) {
        return airplaneRepository.save(airplane);
    }

    @Override
    public void deleteAirplane(Long id) {
        airplaneRepository.deleteById(id);
    }

    @Override
    public Optional<Airplane> findByRegistrationNumber(String registrationNumber) {
        return airplaneRepository.findByRegistrationNumber(registrationNumber);
    }
}
