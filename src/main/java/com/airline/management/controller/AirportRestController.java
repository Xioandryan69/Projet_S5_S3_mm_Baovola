package com.airline.management.controller;

import com.airline.management.dto.AirportDto;
import com.airline.management.model.Airport;
import com.airline.management.service.AirportService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/airports")
@CrossOrigin
public class AirportRestController {

    private final AirportService airportService;

    public AirportRestController(AirportService airportService) {
        this.airportService = airportService;
    }

    @PostMapping
    public Airport create(@RequestBody AirportDto dto) {
        return airportService.createAirport(dto);
    }

    @GetMapping
    public List<Airport> list() {
        return airportService.getAllAirports();
    }

    @GetMapping("/search")
    public List<Airport> search(@RequestParam String q) {
        return airportService.searchAirports(q);
    }

    @PutMapping("/{id}")
    public Airport update(@PathVariable Long id, @RequestBody AirportDto dto) {
        return airportService.updateAirport(id, dto);
    }

    @DeleteMapping("/{id}")
    public void delete(@PathVariable Long id) {
        airportService.deleteAirport(id);
    }
}
