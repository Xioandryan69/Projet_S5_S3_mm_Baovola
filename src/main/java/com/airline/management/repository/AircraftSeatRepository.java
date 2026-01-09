package com.airline.management.repository;

import com.airline.management.model.AircraftSeat;
import com.airline.management.model.Airplane;
import com.airline.management.model.SeatClass;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;
import java.util.Optional;

/**
 * Repository pour la gestion des sièges d'avion.
 */
public interface AircraftSeatRepository extends JpaRepository<AircraftSeat, Long> {

    /**
     * Vérifie si un siège avec ce numéro existe déjà pour cet avion
     */
    boolean existsByAirplaneAndSeatNumber(Airplane airplane, String seatNumber);

    /**
     * Recherche un siège spécifique par avion et numéro de siège
     */
    Optional<AircraftSeat> findByAirplaneAndSeatNumber(Airplane airplane, String seatNumber);

    /**
     * Récupère tous les sièges d'un avion spécifique
     */
    List<AircraftSeat> findByAirplane(Airplane airplane);

    /**
     * Récupère tous les sièges d'un avion par son ID
     */
    List<AircraftSeat> findByAirplane_IdAirplane(Long airplaneId);

    /**
     * Récupère les sièges disponibles d'un avion
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndIsAvailable(Long airplaneId, Boolean isAvailable);

    /**
     * Récupère les sièges d'une classe spécifique pour un avion
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndSeatClass(Long airplaneId, SeatClass seatClass);

    /**
     * Récupère les sièges disponibles d'une classe spécifique
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndSeatClassAndIsAvailable(
            Long airplaneId, 
            SeatClass seatClass, 
            Boolean isAvailable
    );

    /**
     * Compte le nombre total de sièges d'un avion
     */
    long countByAirplane_IdAirplane(Long airplaneId);

    /**
     * Compte le nombre de sièges disponibles d'un avion
     */
    long countByAirplane_IdAirplaneAndIsAvailable(Long airplaneId, Boolean isAvailable);

    /**
     * Compte le nombre de sièges par classe pour un avion
     */
    long countByAirplane_IdAirplaneAndSeatClass(Long airplaneId, SeatClass seatClass);

    /**
     * Récupère les sièges avec hublot d'un avion
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndIsWindowSeat(Long airplaneId, Boolean isWindowSeat);

    /**
     * Récupère les sièges côté allée d'un avion
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndIsAisleSeat(Long airplaneId, Boolean isAisleSeat);

    /**
     * Récupère les sièges de sortie de secours
     */
    List<AircraftSeat> findByAirplane_IdAirplaneAndIsEmergencyExit(Long airplaneId, Boolean isEmergencyExit);

    /**
     * Recherche des sièges par numéro (recherche partielle)
     */
    @Query("SELECT s FROM AircraftSeat s WHERE s.airplane.idAirplane = :airplaneId " +
           "AND LOWER(s.seatNumber) LIKE LOWER(CONCAT('%', :keyword, '%'))")
    List<AircraftSeat> searchSeatsByNumber(@Param("airplaneId") Long airplaneId, 
                                           @Param("keyword") String keyword);

    /**
     * Récupère les statistiques des sièges par classe pour un avion
     */
    @Query("SELECT s.seatClass, COUNT(s), SUM(CASE WHEN s.isAvailable = true THEN 1 ELSE 0 END) " +
           "FROM AircraftSeat s WHERE s.airplane.idAirplane = :airplaneId GROUP BY s.seatClass")
    List<Object[]> getSeatStatisticsByClass(@Param("airplaneId") Long airplaneId);

    /**
     * Supprime tous les sièges d'un avion
     */
    void deleteByAirplane_IdAirplane(Long airplaneId);
}
