package com.airline.management.service;

import com.airline.management.dto.AircraftSeatDto;
import com.airline.management.model.AircraftSeat;
import com.airline.management.model.Airplane;
import com.airline.management.model.SeatClass;
import com.airline.management.repository.AircraftSeatRepository;
import com.airline.management.repository.AirplaneRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * Implémentation du service de gestion des sièges d'avion avec validations métier.
 */
@Service
@Transactional
public class AircraftSeatServiceImpl implements AircraftSeatService {

    private static final Pattern SEAT_NUMBER_PATTERN = Pattern.compile("^[1-9][0-9]{0,2}[A-Z]$");
    
    private final AircraftSeatRepository seatRepository;
    private final AirplaneRepository airplaneRepository;

    public AircraftSeatServiceImpl(AircraftSeatRepository seatRepository, 
                                   AirplaneRepository airplaneRepository) {
        this.seatRepository = seatRepository;
        this.airplaneRepository = airplaneRepository;
    }

    // =====================
    // API REST (DTO)
    // =====================

    @Override
    public AircraftSeat createSeat(AircraftSeatDto dto) {
        validateSeatDto(dto, true);

        Airplane airplane = getAirplaneOrThrow(dto.getAirplaneId());
        
        // Vérifier que le siège n'existe pas déjà
        if (seatRepository.existsByAirplaneAndSeatNumber(airplane, dto.getSeatNumber().toUpperCase())) {
            throw new IllegalArgumentException(
                "Le siège " + dto.getSeatNumber() + " existe déjà pour cet avion"
            );
        }

        AircraftSeat seat = new AircraftSeat();
        mapDtoToEntity(dto, seat);
        seat.setAirplane(airplane);

        return seatRepository.save(seat);
    }

    @Override
    public AircraftSeat updateSeat(Long seatId, AircraftSeatDto dto) {
        validateSeatDto(dto, false);

        AircraftSeat seat = getSeatById(seatId);
        
        // Ne pas permettre de changer l'avion d'un siège
        if (dto.getAirplaneId() != null && 
            !dto.getAirplaneId().equals(seat.getAirplane().getIdAirplane())) {
            throw new IllegalArgumentException(
                "Impossible de changer l'avion d'un siège existant"
            );
        }

        mapDtoToEntity(dto, seat);
        return seatRepository.save(seat);
    }

    // =====================
    // MVC / JSP (Entity)
    // =====================

    @Override
    public AircraftSeat createSeat(AircraftSeat seat) {
        validateSeatEntity(seat, true);

        seat.setSeatNumber(seat.getSeatNumber().toUpperCase());

        if (seatRepository.existsByAirplaneAndSeatNumber(seat.getAirplane(), seat.getSeatNumber())) {
            throw new IllegalArgumentException(
                "Le siège " + seat.getSeatNumber() + " existe déjà pour cet avion"
            );
        }

        return seatRepository.save(seat);
    }

    @Override
    public AircraftSeat updateSeat(AircraftSeat seat) {
        validateSeatEntity(seat, false);

        AircraftSeat existing = getSeatById(seat.getIdSeat());

        // Copier les propriétés modifiables
        existing.setSeatClass(seat.getSeatClass());
        existing.setIsWindowSeat(seat.getIsWindowSeat());
        existing.setIsAisleSeat(seat.getIsAisleSeat());
        existing.setIsEmergencyExit(seat.getIsEmergencyExit());
        existing.setIsAvailable(seat.getIsAvailable());
        existing.setBasePrice(seat.getBasePrice());
        existing.setNotes(seat.getNotes());

        return seatRepository.save(existing);
    }

    @Override
    @Transactional(readOnly = true)
    public AircraftSeat getSeatById(Long seatId) {
        return seatRepository.findById(seatId)
                .orElseThrow(() -> new IllegalArgumentException(
                    "Siège introuvable avec l'ID : " + seatId
                ));
    }

    // =====================
    // Commun
    // =====================

    @Override
    public void deleteSeat(Long seatId) {
        AircraftSeat seat = getSeatById(seatId);
        seatRepository.delete(seat);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> getAllSeats() {
        return seatRepository.findAll();
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> getSeatsByAirplane(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        return seatRepository.findByAirplane_IdAirplane(airplaneId);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> getAvailableSeats(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        return seatRepository.findByAirplane_IdAirplaneAndIsAvailable(airplaneId, true);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> getSeatsByClass(Long airplaneId, SeatClass seatClass) {
        validateAirplaneExists(airplaneId);
        if (seatClass == null) {
            throw new IllegalArgumentException("La classe de siège ne peut pas être nulle");
        }
        return seatRepository.findByAirplane_IdAirplaneAndSeatClass(airplaneId, seatClass);
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> getAvailableSeatsByClass(Long airplaneId, SeatClass seatClass) {
        validateAirplaneExists(airplaneId);
        if (seatClass == null) {
            throw new IllegalArgumentException("La classe de siège ne peut pas être nulle");
        }
        return seatRepository.findByAirplane_IdAirplaneAndSeatClassAndIsAvailable(
            airplaneId, seatClass, true
        );
    }

    @Override
    @Transactional(readOnly = true)
    public List<AircraftSeat> searchSeats(Long airplaneId, String keyword) {
        validateAirplaneExists(airplaneId);
        if (keyword == null || keyword.trim().isEmpty()) {
            return getSeatsByAirplane(airplaneId);
        }
        return seatRepository.searchSeatsByNumber(airplaneId, keyword.trim());
    }

    @Override
    public AircraftSeat toggleSeatAvailability(Long seatId) {
        AircraftSeat seat = getSeatById(seatId);
        seat.setIsAvailable(!seat.getIsAvailable());
        return seatRepository.save(seat);
    }

    @Override
    @Transactional(readOnly = true)
    public long countTotalSeats(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        return seatRepository.countByAirplane_IdAirplane(airplaneId);
    }

    @Override
    @Transactional(readOnly = true)
    public long countAvailableSeats(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        return seatRepository.countByAirplane_IdAirplaneAndIsAvailable(airplaneId, true);
    }

    @Override
    @Transactional(readOnly = true)
    public Map<SeatClass, Map<String, Long>> getSeatStatistics(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        
        List<Object[]> stats = seatRepository.getSeatStatisticsByClass(airplaneId);
        Map<SeatClass, Map<String, Long>> result = new HashMap<>();

        for (Object[] stat : stats) {
            SeatClass seatClass = (SeatClass) stat[0];
            Long total = ((Number) stat[1]).longValue();
            Long available = ((Number) stat[2]).longValue();

            Map<String, Long> classStats = new HashMap<>();
            classStats.put("total", total);
            classStats.put("available", available);
            classStats.put("occupied", total - available);

            result.put(seatClass, classStats);
        }

        return result;
    }

    @Override
    public List<AircraftSeat> generateSeatsForAirplane(Long airplaneId, int rows, 
                                                       String columns, 
                                                       Map<String, SeatClass> classConfig) {
        Airplane airplane = getAirplaneOrThrow(airplaneId);

        if (rows <= 0 || rows > 100) {
            throw new IllegalArgumentException("Le nombre de rangées doit être entre 1 et 100");
        }

        if (columns == null || columns.isEmpty()) {
            throw new IllegalArgumentException("La configuration des colonnes est requise");
        }

        List<AircraftSeat> generatedSeats = new ArrayList<>();
        String[] columnLetters = columns.replaceAll("-", "").split("");

        for (int row = 1; row <= rows; row++) {
            SeatClass rowClass = determineSeatClass(row, classConfig);

            for (int col = 0; col < columnLetters.length; col++) {
                String seatNumber = row + columnLetters[col];

                AircraftSeat seat = new AircraftSeat();
                seat.setSeatNumber(seatNumber);
                seat.setSeatClass(rowClass);
                seat.setAirplane(airplane);
                seat.setIsWindowSeat(isWindowPosition(col, columnLetters.length));
                seat.setIsAisleSeat(isAislePosition(col, columnLetters.length, columns));
                seat.setIsAvailable(true);
                seat.setBasePrice(calculateBasePrice(rowClass));

                generatedSeats.add(seat);
            }
        }

        return seatRepository.saveAll(generatedSeats);
    }

    @Override
    public boolean isValidSeatNumber(String seatNumber) {
        if (seatNumber == null || seatNumber.isEmpty()) {
            return false;
        }
        return SEAT_NUMBER_PATTERN.matcher(seatNumber.toUpperCase()).matches();
    }

    @Override
    public void deleteAllSeatsForAirplane(Long airplaneId) {
        validateAirplaneExists(airplaneId);
        seatRepository.deleteByAirplane_IdAirplane(airplaneId);
    }

    // =====================
    // Méthodes privées de validation
    // =====================

    private void validateSeatDto(AircraftSeatDto dto, boolean isCreation) {
        if (dto == null) {
            throw new IllegalArgumentException("Le DTO du siège ne peut pas être nul");
        }

        if (isCreation && dto.getAirplaneId() == null) {
            throw new IllegalArgumentException("L'ID de l'avion est requis");
        }

        if (dto.getSeatNumber() == null || dto.getSeatNumber().trim().isEmpty()) {
            throw new IllegalArgumentException("Le numéro de siège est requis");
        }

        if (!isValidSeatNumber(dto.getSeatNumber())) {
            throw new IllegalArgumentException(
                "Format de numéro de siège invalide. Format attendu: [1-999][A-Z] (ex: 12A, 5C)"
            );
        }

        if (dto.getSeatClass() == null) {
            throw new IllegalArgumentException("La classe du siège est requise");
        }

        if (dto.getBasePrice() != null && dto.getBasePrice() < 0) {
            throw new IllegalArgumentException("Le prix de base ne peut pas être négatif");
        }
    }

    private void validateSeatEntity(AircraftSeat seat, boolean isCreation) {
        if (seat == null) {
            throw new IllegalArgumentException("L'entité siège ne peut pas être nulle");
        }

        if (seat.getAirplane() == null) {
            throw new IllegalArgumentException("L'avion est requis");
        }

        if (seat.getSeatNumber() == null || seat.getSeatNumber().trim().isEmpty()) {
            throw new IllegalArgumentException("Le numéro de siège est requis");
        }

        if (!isValidSeatNumber(seat.getSeatNumber())) {
            throw new IllegalArgumentException(
                "Format de numéro de siège invalide. Format attendu: [1-999][A-Z] (ex: 12A, 5C)"
            );
        }

        if (seat.getSeatClass() == null) {
            throw new IllegalArgumentException("La classe du siège est requise");
        }

        if (seat.getBasePrice() != null && seat.getBasePrice() < 0) {
            throw new IllegalArgumentException("Le prix de base ne peut pas être négatif");
        }
    }

    private void validateAirplaneExists(Long airplaneId) {
        if (airplaneId == null) {
            throw new IllegalArgumentException("L'ID de l'avion ne peut pas être nul");
        }
        if (!airplaneRepository.existsById(airplaneId)) {
            throw new IllegalArgumentException("Avion introuvable avec l'ID : " + airplaneId);
        }
    }

    private Airplane getAirplaneOrThrow(Long airplaneId) {
        return airplaneRepository.findById(airplaneId)
                .orElseThrow(() -> new IllegalArgumentException(
                    "Avion introuvable avec l'ID : " + airplaneId
                ));
    }

    private void mapDtoToEntity(AircraftSeatDto dto, AircraftSeat seat) {
        seat.setSeatNumber(dto.getSeatNumber().toUpperCase());
        seat.setSeatClass(dto.getSeatClass());
        seat.setIsWindowSeat(dto.getIsWindowSeat() != null ? dto.getIsWindowSeat() : false);
        seat.setIsAisleSeat(dto.getIsAisleSeat() != null ? dto.getIsAisleSeat() : false);
        seat.setIsEmergencyExit(dto.getIsEmergencyExit() != null ? dto.getIsEmergencyExit() : false);
        seat.setIsAvailable(dto.getIsAvailable() != null ? dto.getIsAvailable() : true);
        seat.setBasePrice(dto.getBasePrice());
        seat.setNotes(dto.getNotes());
    }

    private SeatClass determineSeatClass(int row, Map<String, SeatClass> classConfig) {
        for (Map.Entry<String, SeatClass> entry : classConfig.entrySet()) {
            String range = entry.getKey();
            if (range.contains("-")) {
                String[] parts = range.split("-");
                int start = Integer.parseInt(parts[0]);
                int end = Integer.parseInt(parts[1]);
                if (row >= start && row <= end) {
                    return entry.getValue();
                }
            } else {
                int singleRow = Integer.parseInt(range);
                if (row == singleRow) {
                    return entry.getValue();
                }
            }
        }
        return SeatClass.ECONOMY; // Par défaut
    }

    private boolean isWindowPosition(int columnIndex, int totalColumns) {
        return columnIndex == 0 || columnIndex == totalColumns - 1;
    }

    private boolean isAislePosition(int columnIndex, int totalColumns, String columnsConfig) {
        // Si la config contient un "-", les positions juste avant et après sont des allées
        if (columnsConfig.contains("-")) {
            String[] sections = columnsConfig.split("-");
            int firstSectionLength = sections[0].length();
            return columnIndex == firstSectionLength - 1 || columnIndex == firstSectionLength;
        }
        return false;
    }

    private Double calculateBasePrice(SeatClass seatClass) {
        return switch (seatClass) {
            case ECONOMY -> 100.0;
            case PREMIUM_ECONOMY -> 200.0;
            case BUSINESS -> 500.0;
            case FIRST -> 1000.0;
        };
    }
}
