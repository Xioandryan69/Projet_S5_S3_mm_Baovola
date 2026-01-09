package com.airline.management.controller;

import com.airline.management.model.AircraftSeat;
import com.airline.management.model.Airplane;
import com.airline.management.model.SeatClass;
import com.airline.management.service.AircraftSeatService;
import com.airline.management.service.AirplaneService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;

/**
 * Contrôleur MVC pour la gestion des sièges via l'interface web JSP.
 */
@Controller
@RequestMapping("/seats")
public class AircraftSeatViewController {

    private final AircraftSeatService seatService;
    private final AirplaneService airplaneService;

    public AircraftSeatViewController(AircraftSeatService seatService, 
                                      AirplaneService airplaneService) {
        this.seatService = seatService;
        this.airplaneService = airplaneService;
    }

    // ============================
    // Liste des sièges
    // ============================
    @GetMapping
    public String list(@RequestParam(required = false) Long airplaneId,
                      @RequestParam(required = false) String seatClass,
                      @RequestParam(required = false) String availability,
                      Model model) {
        
        List<AircraftSeat> seats;
        
        if (airplaneId != null) {
            if (seatClass != null && !seatClass.isEmpty()) {
                seats = seatService.getSeatsByClass(airplaneId, SeatClass.valueOf(seatClass));
                model.addAttribute("selectedClass", seatClass);
            } else if (availability != null && !availability.isEmpty()) {
                if ("available".equals(availability)) {
                    seats = seatService.getAvailableSeats(airplaneId);
                } else {
                    seats = seatService.getSeatsByAirplane(airplaneId);
                }
                model.addAttribute("selectedAvailability", availability);
            } else {
                seats = seatService.getSeatsByAirplane(airplaneId);
            }
            model.addAttribute("selectedAirplaneId", airplaneId);
            
            // Ajouter les statistiques
            model.addAttribute("totalSeats", seatService.countTotalSeats(airplaneId));
            model.addAttribute("availableSeats", seatService.countAvailableSeats(airplaneId));
            model.addAttribute("statistics", seatService.getSeatStatistics(airplaneId));
        } else {
            seats = seatService.getAllSeats();
        }
        
        model.addAttribute("seats", seats);
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        model.addAttribute("seatClasses", SeatClass.values());
        
        return "seat/seat-list";
    }

    // ============================
    // Recherche de sièges
    // ============================
    @GetMapping("/search")
    public String search(@RequestParam Long airplaneId,
                        @RequestParam String keyword,
                        Model model) {
        model.addAttribute("seats", seatService.searchSeats(airplaneId, keyword));
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        model.addAttribute("seatClasses", SeatClass.values());
        model.addAttribute("selectedAirplaneId", airplaneId);
        model.addAttribute("searchKeyword", keyword);
        
        return "seat/seat-list";
    }

    // ============================
    // Formulaire d'ajout
    // ============================
    @GetMapping("/new")
    public String createForm(@RequestParam(required = false) Long airplaneId, Model model) {
        AircraftSeat seat = new AircraftSeat();
        
        if (airplaneId != null) {
            Airplane airplane = airplaneService.getAirplaneById(airplaneId)
                .orElseThrow(() -> new IllegalArgumentException("Avion introuvable"));
            seat.setAirplane(airplane);
        }
        
        model.addAttribute("seat", seat);
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        model.addAttribute("seatClasses", SeatClass.values());
        model.addAttribute("isEdit", false);
        
        return "seat/seat-form";
    }

    // ============================
    // Sauvegarde (ajout / modification)
    // ============================
    @PostMapping("/save")
    public String save(@ModelAttribute("seat") AircraftSeat seat,
                      @RequestParam(required = false) Long airplaneId,
                      RedirectAttributes redirectAttributes) {
        try {
            if (seat.getIdSeat() == null) {
                // Création
                if (airplaneId != null) {
                    Airplane airplane = airplaneService.getAirplaneById(airplaneId)
                        .orElseThrow(() -> new IllegalArgumentException("Avion introuvable"));
                    seat.setAirplane(airplane);
                }
                seatService.createSeat(seat);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Siège " + seat.getSeatNumber() + " créé avec succès !");
            } else {
                // Modification
                seatService.updateSeat(seat);
                redirectAttributes.addFlashAttribute("successMessage", 
                    "Siège " + seat.getSeatNumber() + " modifié avec succès !");
            }
            
            if (seat.getAirplane() != null) {
                return "redirect:/seats?airplaneId=" + seat.getAirplane().getIdAirplane();
            }
            return "redirect:/seats";
            
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
            return "redirect:/seats/new" + (airplaneId != null ? "?airplaneId=" + airplaneId : "");
        }
    }

    // ============================
    // Formulaire de modification
    // ============================
    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, Model model) {
        AircraftSeat seat = seatService.getSeatById(id);
        
        model.addAttribute("seat", seat);
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        model.addAttribute("seatClasses", SeatClass.values());
        model.addAttribute("isEdit", true);
        
        return "seat/seat-form";
    }

    // ============================
    // Toggle disponibilité
    // ============================
    @GetMapping("/toggle-availability/{id}")
    public String toggleAvailability(@PathVariable Long id, 
                                     @RequestParam(required = false) Long airplaneId,
                                     RedirectAttributes redirectAttributes) {
        try {
            AircraftSeat seat = seatService.toggleSeatAvailability(id);
            String status = seat.getIsAvailable() ? "disponible" : "indisponible";
            redirectAttributes.addFlashAttribute("successMessage", 
                "Siège " + seat.getSeatNumber() + " marqué comme " + status);
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        if (airplaneId != null) {
            return "redirect:/seats?airplaneId=" + airplaneId;
        }
        return "redirect:/seats";
    }

    // ============================
    // Suppression
    // ============================
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id,
                        @RequestParam(required = false) Long airplaneId,
                        RedirectAttributes redirectAttributes) {
        try {
            AircraftSeat seat = seatService.getSeatById(id);
            String seatNumber = seat.getSeatNumber();
            seatService.deleteSeat(id);
            redirectAttributes.addFlashAttribute("successMessage", 
                "Siège " + seatNumber + " supprimé avec succès !");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("errorMessage", e.getMessage());
        }
        
        if (airplaneId != null) {
            return "redirect:/seats?airplaneId=" + airplaneId;
        }
        return "redirect:/seats";
    }

    // ============================
    // Détails d'un siège
    // ============================
    @GetMapping("/details/{id}")
    public String details(@PathVariable Long id, Model model) {
        model.addAttribute("seat", seatService.getSeatById(id));
        return "seat/seat-details";
    }

    // ============================
    // Page de génération de sièges
    // ============================
    @GetMapping("/generate")
    public String generateForm(Model model) {
        model.addAttribute("airplanes", airplaneService.getAllAirplanes());
        model.addAttribute("seatClasses", SeatClass.values());
        return "seat/seat-generate";
    }
}
