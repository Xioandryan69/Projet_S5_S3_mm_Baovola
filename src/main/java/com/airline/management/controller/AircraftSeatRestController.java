package com.airline.management.controller;

import com.airline.management.dto.AircraftSeatDto;
import com.airline.management.model.AircraftSeat;
import com.airline.management.model.SeatClass;
import com.airline.management.service.AircraftSeatService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Contrôleur REST pour la gestion des sièges d'avion.
 * 
 * Endpoints disponibles:
 * - GET    /api/seats                           : Liste tous les sièges
 * - GET    /api/seats/{id}                      : Récupère un siège par ID
 * - GET    /api/seats/airplane/{airplaneId}     : Récupère les sièges d'un avion
 * - GET    /api/seats/airplane/{airplaneId}/available : Sièges disponibles
 * - GET    /api/seats/airplane/{airplaneId}/class/{seatClass} : Sièges par classe
 * - GET    /api/seats/airplane/{airplaneId}/search : Recherche de sièges
 * - GET    /api/seats/airplane/{airplaneId}/statistics : Statistiques
 * - POST   /api/seats                           : Crée un nouveau siège
 * - POST   /api/seats/airplane/{airplaneId}/generate : Génère des sièges
 * - PUT    /api/seats/{id}                      : Met à jour un siège
 * - PATCH  /api/seats/{id}/toggle-availability  : Change la disponibilité
 * - DELETE /api/seats/{id}                      : Supprime un siège
 * - DELETE /api/seats/airplane/{airplaneId}     : Supprime tous les sièges d'un avion
 */
@RestController
@RequestMapping("/api/seats")
@CrossOrigin
public class AircraftSeatRestController {

    private final AircraftSeatService seatService;

    public AircraftSeatRestController(AircraftSeatService seatService) {
        this.seatService = seatService;
    }

    /**
     * Récupère tous les sièges
     */
    @GetMapping
    public ResponseEntity<List<AircraftSeat>> getAllSeats() {
        return ResponseEntity.ok(seatService.getAllSeats());
    }

    /**
     * Récupère un siège par son ID
     */
    @GetMapping("/{id}")
    public ResponseEntity<AircraftSeat> getSeatById(@PathVariable Long id) {
        try {
            return ResponseEntity.ok(seatService.getSeatById(id));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Récupère tous les sièges d'un avion spécifique
     */
    @GetMapping("/airplane/{airplaneId}")
    public ResponseEntity<List<AircraftSeat>> getSeatsByAirplane(@PathVariable Long airplaneId) {
        try {
            return ResponseEntity.ok(seatService.getSeatsByAirplane(airplaneId));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Récupère les sièges disponibles d'un avion
     */
    @GetMapping("/airplane/{airplaneId}/available")
    public ResponseEntity<List<AircraftSeat>> getAvailableSeats(@PathVariable Long airplaneId) {
        try {
            return ResponseEntity.ok(seatService.getAvailableSeats(airplaneId));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Récupère les sièges d'une classe spécifique
     */
    @GetMapping("/airplane/{airplaneId}/class/{seatClass}")
    public ResponseEntity<List<AircraftSeat>> getSeatsByClass(
            @PathVariable Long airplaneId,
            @PathVariable SeatClass seatClass) {
        try {
            return ResponseEntity.ok(seatService.getSeatsByClass(airplaneId, seatClass));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Récupère les sièges disponibles d'une classe spécifique
     */
    @GetMapping("/airplane/{airplaneId}/class/{seatClass}/available")
    public ResponseEntity<List<AircraftSeat>> getAvailableSeatsByClass(
            @PathVariable Long airplaneId,
            @PathVariable SeatClass seatClass) {
        try {
            return ResponseEntity.ok(
                seatService.getAvailableSeatsByClass(airplaneId, seatClass)
            );
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Recherche des sièges par numéro
     */
    @GetMapping("/airplane/{airplaneId}/search")
    public ResponseEntity<List<AircraftSeat>> searchSeats(
            @PathVariable Long airplaneId,
            @RequestParam String keyword) {
        try {
            return ResponseEntity.ok(seatService.searchSeats(airplaneId, keyword));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().build();
        }
    }

    /**
     * Récupère les statistiques des sièges d'un avion
     */
    @GetMapping("/airplane/{airplaneId}/statistics")
    public ResponseEntity<Map<String, Object>> getSeatStatistics(@PathVariable Long airplaneId) {
        try {
            Map<String, Object> response = new HashMap<>();
            response.put("totalSeats", seatService.countTotalSeats(airplaneId));
            response.put("availableSeats", seatService.countAvailableSeats(airplaneId));
            response.put("occupiedSeats", 
                seatService.countTotalSeats(airplaneId) - seatService.countAvailableSeats(airplaneId)
            );
            response.put("statsByClass", seatService.getSeatStatistics(airplaneId));
            
            return ResponseEntity.ok(response);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Crée un nouveau siège
     */
    @PostMapping
    public ResponseEntity<?> createSeat(@RequestBody AircraftSeatDto dto) {
        try {
            AircraftSeat created = seatService.createSeat(dto);
            return ResponseEntity.status(HttpStatus.CREATED).body(created);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    /**
     * Génère automatiquement des sièges pour un avion
     */
    @PostMapping("/airplane/{airplaneId}/generate")
    public ResponseEntity<?> generateSeats(
            @PathVariable Long airplaneId,
            @RequestBody Map<String, Object> config) {
        try {
            int rows = (Integer) config.get("rows");
            String columns = (String) config.get("columns");
            
            @SuppressWarnings("unchecked")
            Map<String, String> classConfigStr = (Map<String, String>) config.get("classConfig");
            
            Map<String, SeatClass> classConfig = new HashMap<>();
            classConfigStr.forEach((range, className) -> 
                classConfig.put(range, SeatClass.valueOf(className))
            );

            List<AircraftSeat> generated = seatService.generateSeatsForAirplane(
                airplaneId, rows, columns, classConfig
            );

            return ResponseEntity.status(HttpStatus.CREATED).body(Map.of(
                "message", "Sièges générés avec succès",
                "count", generated.size(),
                "seats", generated
            ));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Erreur lors de la génération des sièges"));
        }
    }

    /**
     * Met à jour un siège existant
     */
    @PutMapping("/{id}")
    public ResponseEntity<?> updateSeat(
            @PathVariable Long id,
            @RequestBody AircraftSeatDto dto) {
        try {
            AircraftSeat updated = seatService.updateSeat(id, dto);
            return ResponseEntity.ok(updated);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        }
    }

    /**
     * Change la disponibilité d'un siège
     */
    @PatchMapping("/{id}/toggle-availability")
    public ResponseEntity<?> toggleAvailability(@PathVariable Long id) {
        try {
            AircraftSeat updated = seatService.toggleSeatAvailability(id);
            return ResponseEntity.ok(Map.of(
                "message", "Disponibilité mise à jour",
                "seat", updated,
                "isAvailable", updated.getIsAvailable()
            ));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Supprime un siège
     */
    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteSeat(@PathVariable Long id) {
        try {
            seatService.deleteSeat(id);
            return ResponseEntity.ok(Map.of("message", "Siège supprimé avec succès"));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Supprime tous les sièges d'un avion
     */
    @DeleteMapping("/airplane/{airplaneId}")
    public ResponseEntity<?> deleteAllSeatsForAirplane(@PathVariable Long airplaneId) {
        try {
            long count = seatService.countTotalSeats(airplaneId);
            seatService.deleteAllSeatsForAirplane(airplaneId);
            return ResponseEntity.ok(Map.of(
                "message", "Tous les sièges de l'avion ont été supprimés",
                "deletedCount", count
            ));
        } catch (IllegalArgumentException e) {
            return ResponseEntity.notFound().build();
        }
    }

    /**
     * Récupère toutes les classes de sièges disponibles
     */
    @GetMapping("/classes")
    public ResponseEntity<List<Map<String, String>>> getSeatClasses() {
        List<Map<String, String>> classes = List.of(
            Map.of("value", "ECONOMY", "label", SeatClass.ECONOMY.getDisplayName(), 
                   "description", SeatClass.ECONOMY.getDescription()),
            Map.of("value", "PREMIUM_ECONOMY", "label", SeatClass.PREMIUM_ECONOMY.getDisplayName(), 
                   "description", SeatClass.PREMIUM_ECONOMY.getDescription()),
            Map.of("value", "BUSINESS", "label", SeatClass.BUSINESS.getDisplayName(), 
                   "description", SeatClass.BUSINESS.getDescription()),
            Map.of("value", "FIRST", "label", SeatClass.FIRST.getDisplayName(), 
                   "description", SeatClass.FIRST.getDescription())
        );
        return ResponseEntity.ok(classes);
    }
}
