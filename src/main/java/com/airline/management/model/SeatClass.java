package com.airline.management.model;

/**
 * Énumération représentant les différentes classes de sièges disponibles dans un avion.
 */
public enum SeatClass {
    
    ECONOMY("Économique", "Classe économique standard"),
    PREMIUM_ECONOMY("Économique Premium", "Classe économique avec plus d'espace"),
    BUSINESS("Affaires", "Classe affaires avec services premium"),
    FIRST("Première", "Première classe avec services de luxe");

    private final String displayName;
    private final String description;

    SeatClass(String displayName, String description) {
        this.displayName = displayName;
        this.description = description;
    }

    public String getDisplayName() {
        return displayName;
    }

    public String getDescription() {
        return description;
    }

    /**
     * Retourne l'énumération correspondant au nom affiché.
     * 
     * @param displayName Le nom affiché de la classe
     * @return L'énumération correspondante
     * @throws IllegalArgumentException si aucune correspondance n'est trouvée
     */
    public static SeatClass fromDisplayName(String displayName) {
        for (SeatClass seatClass : values()) {
            if (seatClass.displayName.equalsIgnoreCase(displayName)) {
                return seatClass;
            }
        }
        throw new IllegalArgumentException("Classe de siège inconnue : " + displayName);
    }
}
