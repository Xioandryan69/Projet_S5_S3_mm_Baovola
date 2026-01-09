package com.airline.management.dto;

import com.airline.management.model.SeatClass;

/**
 * DTO pour les opérations CRUD sur les sièges d'avion via l'API REST.
 */
public class AircraftSeatDto {

    private String seatNumber;
    private SeatClass seatClass;
    private Boolean isWindowSeat;
    private Boolean isAisleSeat;
    private Boolean isEmergencyExit;
    private Boolean isAvailable;
    private Double basePrice;
    private Long airplaneId;
    private String notes;

    // =====================
    // Constructeurs
    // =====================

    public AircraftSeatDto() {
    }

    // =====================
    // Getters & Setters
    // =====================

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

    public Long getAirplaneId() {
        return airplaneId;
    }

    public void setAirplaneId(Long airplaneId) {
        this.airplaneId = airplaneId;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    @Override
    public String toString() {
        return "AircraftSeatDto{" +
                "seatNumber='" + seatNumber + '\'' +
                ", seatClass=" + seatClass +
                ", airplaneId=" + airplaneId +
                '}';
    }
}
