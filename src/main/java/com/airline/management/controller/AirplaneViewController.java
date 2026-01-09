package com.airline.management.controller;

import com.airline.management.model.Airplane;
import com.airline.management.service.AirplaneService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/airplanes")
public class AirplaneViewController {

    private final AirplaneService airplaneService;

    public AirplaneViewController(AirplaneService airplaneService) {
        this.airplaneService = airplaneService;
    }

    // ============================
    // Liste des avions
    // ============================
    @GetMapping
    public String list(Model model) {
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        return "airplane/airplane-list";
    }

    // ============================
    // Formulaire d'ajout
    // ============================
    @GetMapping("/new")
    public String createForm(Model model) {
        model.addAttribute("airplane", new Airplane());
        return "airplane/airplane-form";
    }

    // ============================
    // Sauvegarde (ajout / modification)
    // ============================
    @PostMapping("/save")
    public String save(@ModelAttribute("airplane") Airplane airplane) {
        if (airplane.getIdAirplane() == null) {
            airplaneService.createAirplane(airplane);
        } else {
            airplaneService.updateAirplane(airplane);
        }
        return "redirect:/airplanes";
    }

    // ============================
    // Formulaire d'édition
    // ============================
    @GetMapping("/edit/{id}")
    public String editForm(@PathVariable("id") Long id, Model model) {
        Airplane airplane = airplaneService.getAirplaneById(id)
                .orElseThrow(() -> new RuntimeException("Avion non trouvé : " + id));
        model.addAttribute("airplane", airplane);
        return "airplane/airplane-form";
    }

    // ============================
    // Suppression
    // ============================
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable("id") Long id) {
        airplaneService.deleteAirplane(id);
        return "redirect:/airplanes";
    }
}
