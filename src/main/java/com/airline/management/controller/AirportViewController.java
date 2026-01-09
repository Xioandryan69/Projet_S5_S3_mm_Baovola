package com.airline.management.controller;

import com.airline.management.model.Airport;
import com.airline.management.service.AirportService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/airports")
public class AirportViewController {

    private final AirportService airportService;

    public AirportViewController(AirportService airportService) {
        this.airportService = airportService;
    }

    // ============================
    // Liste des aéroports
    // ============================
    @GetMapping
    public String list(Model model) {
        model.addAttribute("airports", airportService.getAllAirports());
        model.addAttribute("countries", airportService.getAllCountries());
        model.addAttribute("cities", airportService.getAllCities());
        return "airport/airport-list";
    }

    // ============================
    // Formulaire d'ajout
    // ============================
    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("airport", new Airport());
        return "airport/airport-form";
    }

    // ============================
    // Sauvegarde (ajout / modification)
    // ============================
    @PostMapping("/save")
    public String save(@ModelAttribute("airport") Airport airport) {
        if (airport.getIdAirport() == null) {
            airportService.createAirport(airport);
        } else {
            airportService.updateAirport(airport);
        }
        return "redirect:/airports";
    }

    // ============================
    // Formulaire de modification
    // ============================
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        model.addAttribute("airport", airportService.getById(id));
        return "airport/airport-form";
    }

    // ============================
    // Suppression
    // ============================
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        airportService.deleteAirport(id);
        return "redirect:/airports";
    }

    // ============================
    // Recherche
    // ============================
    @GetMapping("/search")
    public String search(@RequestParam("q") String q, Model model) {
        model.addAttribute("airports", airportService.searchAirports(q));
        model.addAttribute("countries", airportService.getAllCountries());
        model.addAttribute("cities", airportService.getAllCities());
        model.addAttribute("searchQuery", q);
        return "airport/airport-list";
    }

    // ============================
    // Filtrage par pays
    // ============================
    @GetMapping("/filter")
    public String filter(@RequestParam(value = "country", required = false) String country,
                         @RequestParam(value = "city", required = false) String city,
                         Model model) {
        List<Airport> airports;
        
        if (country != null && !country.isEmpty()) {
            airports = airportService.filterByCountry(country);
            model.addAttribute("selectedCountry", country);
        } else if (city != null && !city.isEmpty()) {
            airports = airportService.filterByCity(city);
            model.addAttribute("selectedCity", city);
        } else {
            airports = airportService.getAllAirports();
        }
        
        model.addAttribute("airports", airports);
        model.addAttribute("countries", airportService.getAllCountries());
        model.addAttribute("cities", airportService.getAllCities());
        return "airport/airport-list";
    }
    //recherchr vol : 
    @GetMapping("/searchFlight")
    public String searchFlight(
        @RequestParam("depart") String depart,
        @RequestParam("arrive") String arrive,
        Model model
) {
    System.out.println("Départ : " + depart);
    System.out.println("Arrivée : " + arrive);

    model.addAttribute("depart", depart);
    model.addAttribute("arrive", arrive);

    return "flight/result";
}

}
