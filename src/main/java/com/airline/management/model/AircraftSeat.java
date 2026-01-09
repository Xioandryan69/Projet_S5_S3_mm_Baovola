package com.airline.management.model;

import jakarta.persistence.*;

/**
 * Entité représentant un siège dans un avion.
 * Un siège est associé à un avion spécifique et possède une position unique.
 */
@Entity
@Table(
    name = "aircraft_seat",
    uniqueConstraints = @UniqueConstraint(
        columnNames = {"airplane_id", "seat_number"},
        name = "uk_airplane_seat_number"
    )
)
public class AircraftSeat {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id_seat")
    private Long idSeat;

    /**
     * Numéro du siège (ex: "12A", "5C", "23F")
     * Format: Numéro de rangée + Lettre de colonne
     */
    @Column(name = "seat_number", nullable = false, length = 5)
    private String seatNumber;

    /**
     * Classe du siège (Économique, Business, Première, etc.)
     */
    @Enumerated(EnumType.STRING)
    @Column(name = "seat_class", nullable = false, length = 20)
    private SeatClass seatClass;

    /**
     * Indique si le siège est côté hublot
     */
    @Column(name = "is_window_seat")
    private Boolean isWindowSeat;

    /**
     * Indique si le siège est côté allée
     */
    @Column(name = "is_aisle_seat")
    private Boolean isAisleSeat;

    /**
     * Indique si le siège est une sortie de secours (avec plus d'espace)
     */
    @Column(name = "is_emergency_exit")
    private Boolean isEmergencyExit;

    /**
     * Indique si le siège est actuellement disponible pour réservation
     */
    @Column(name = "is_available")
    private Boolean isAvailable;

    /**
     * Prix de base du siège en euros
     */
    @Column(name = "base_price")
    private Double basePrice;

    /**
     * Avion auquel appartient ce siège
     */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "airplane_id", nullable = false)
    private Airplane airplane;

    /**
     * Notes ou remarques spéciales concernant le siège
     */
    @Column(name = "notes", length = 500)
    private String notes;

    // =====================
    // Constructeurs
    // =====================

    public AircraftSeat() {
        this.isAvailable = true;
        this.isWindowSeat = false;
        this.isAisleSeat = false;
        this.isEmergencyExit = false;
    }

    // =====================
    // Getters & Setters
    // =====================

    public Long getIdSeat() {
        return idSeat;
    }

    public void setIdSeat(Long idSeat) {
        this.idSeat = idSeat;
    }

    public String getSeatNumber() {
        return seatNumber;
    }

    public void setSeatNumber(String seatNumber) {
        this.seatNumber = seatNumber;
    }

    public SeatClass getSeatClass() {
        return seatClass;
    }

    public void setSeatClass(SeatClass seatClass) {
        this.seatClass = seatClass;
    }

    public Boolean getIsWindowSeat() {
        return isWindowSeat;
    }

    public void setIsWindowSeat(Boolean windowSeat) {
        isWindowSeat = windowSeat;
    }

    public Boolean getIsAisleSeat() {
        return isAisleSeat;
    }

    public void setIsAisleSeat(Boolean aisleSeat) {
        isAisleSeat = aisleSeat;
    }

    public Boolean getIsEmergencyExit() {
        return isEmergencyExit;
    }

    public void setIsEmergencyExit(Boolean emergencyExit) {
        isEmergencyExit = emergencyExit;
    }

    public Boolean getIsAvailable() {
        return isAvailable;
    }

    public void setIsAvailable(Boolean available) {
        isAvailable = available;
    }

    public Double getBasePrice() {
        return basePrice;
    }

    public void setBasePrice(Double basePrice) {
        this.basePrice = basePrice;
    }

    public Airplane getAirplane() {
        return airplane;
    }

    public void setAirplane(Airplane airplane) {
        this.airplane = airplane;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    // =====================
    // Méthodes utilitaires
    // =====================

    /**
     * Retourne le numéro de rangée extrait du numéro de siège
     */
    public Integer getRowNumber() {
        if (seatNumber == null || seatNumber.isEmpty()) {
            return null;
        }
        try {
            return Integer.parseInt(seatNumber.replaceAll("[^0-9]", ""));
        } catch (NumberFormatException e) {
            return null;
        }
    }

    /**
     * Retourne la lettre de colonne extraite du numéro de siège
     */
    public String getColumnLetter() {
        if (seatNumber == null || seatNumber.isEmpty()) {
            return null;
        }
        return seatNumber.replaceAll("[0-9]", "").toUpperCase();
    }

    @Override
    public String toString() {
        return "AircraftSeat{" +
                "idSeat=" + idSeat +
                ", seatNumber='" + seatNumber + '\'' +
                ", seatClass=" + seatClass +
                ", isAvailable=" + isAvailable +
                '}';
    }
}
