package com.airline.management.service;

import com.airline.management.dto.AircraftSeatDto;
import com.airline.management.model.AircraftSeat;
import com.airline.management.model.SeatClass;

import java.util.List;
import java.util.Map;

/**
 * Interface du service pour la gestion des sièges d'avion.
 */
public interface AircraftSeatService {

    // =====================
    // API REST (DTO)
    // =====================
    
    /**
     * Crée un nouveau siège via DTO
     */
    AircraftSeat createSeat(AircraftSeatDto dto);

    /**
     * Met à jour un siège existant via DTO
     */
    AircraftSeat updateSeat(Long seatId, AircraftSeatDto dto);

    // =====================
    // MVC / JSP (Entity)
    // =====================
    
    /**
     * Crée un nouveau siège
     */
    AircraftSeat createSeat(AircraftSeat seat);

    /**
     * Met à jour un siège existant
     */
    AircraftSeat updateSeat(AircraftSeat seat);

    /**
     * Récupère un siège par son ID
     */
    AircraftSeat getSeatById(Long seatId);

    // =====================
    // Commun
    // =====================
    
    /**
     * Supprime un siège
     */
    void deleteSeat(Long seatId);

    /**
     * Récupère tous les sièges
     */
    List<AircraftSeat> getAllSeats();

    /**
     * Récupère tous les sièges d'un avion spécifique
     */
    List<AircraftSeat> getSeatsByAirplane(Long airplaneId);

    /**
     * Récupère les sièges disponibles d'un avion
     */
    List<AircraftSeat> getAvailableSeats(Long airplaneId);

    /**
     * Récupère les sièges d'une classe spécifique
     */
    List<AircraftSeat> getSeatsByClass(Long airplaneId, SeatClass seatClass);

    /**
     * Récupère les sièges disponibles d'une classe spécifique
     */
    List<AircraftSeat> getAvailableSeatsByClass(Long airplaneId, SeatClass seatClass);

    /**
     * Recherche des sièges par numéro
     */
    List<AircraftSeat> searchSeats(Long airplaneId, String keyword);

    /**
     * Change la disponibilité d'un siège
     */
    AircraftSeat toggleSeatAvailability(Long seatId);

    /**
     * Compte le nombre total de sièges d'un avion
     */
    long countTotalSeats(Long airplaneId);

    /**
     * Compte le nombre de sièges disponibles d'un avion
     */
    long countAvailableSeats(Long airplaneId);

    /**
     * Récupère les statistiques des sièges par classe
     */
    Map<SeatClass, Map<String, Long>> getSeatStatistics(Long airplaneId);

    /**
     * Génère automatiquement des sièges pour un avion
     * @param airplaneId ID de l'avion
     * @param rows Nombre de rangées
     * @param columns Configuration des colonnes (ex: "ABC-DEF" pour 6 colonnes avec allée au milieu)
     * @param classConfig Configuration des classes par rangées
     */
    List<AircraftSeat> generateSeatsForAirplane(Long airplaneId, int rows, String columns, 
                                                 Map<String, SeatClass> classConfig);

    /**
     * Valide le format d'un numéro de siège
     */
    boolean isValidSeatNumber(String seatNumber);

    /**
     * Supprime tous les sièges d'un avion
     */
    void deleteAllSeatsForAirplane(Long airplaneId);
}
