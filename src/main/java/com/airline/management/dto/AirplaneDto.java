package com.airline.management.dto;

import lombok.Data;

@Data
public class AirplaneDto {
    private Long idAirplane;
    private String model;
    private String manufacturer;
    private Integer capacity;
    private String registrationNumber;
    private String status;
}
