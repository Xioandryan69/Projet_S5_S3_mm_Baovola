<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>💺 ${isEdit ? 'Modifier' : 'Ajouter'} un Siège</h1>

    <div style="margin-bottom: 20px;">
        <a class="btn" href="${pageContext.request.contextPath}/seats${not empty seat.airplane ? '?airplaneId='.concat(seat.airplane.idAirplane) : ''}">
            ⬅️ Retour à la liste
        </a>
    </div>

    <c:if test="${not empty errorMessage}">
        <div style="padding: 10px; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; border-radius: 5px; margin-bottom: 20px;">
            ${errorMessage}
        </div>
    </c:if>

    <div style="background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); max-width: 800px;">
        <form action="${pageContext.request.contextPath}/seats/save" method="post">
            
            <!-- ID caché pour la modification -->
            <c:if test="${seat.idSeat != null}">
                <input type="hidden" name="idSeat" value="${seat.idSeat}"/>
            </c:if>

            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px;">
                
                <!-- Colonne gauche -->
                <div>
                    <!-- Avion -->
                    <div style="margin-bottom: 20px;">
                        <label for="airplane" style="display: block; margin-bottom: 5px; font-weight: bold;">
                            ✈️ Avion <span style="color: red;">*</span>
                        </label>
                        <c:choose>
                            <c:when test="${isEdit}">
                                <input type="hidden" name="airplane.idAirplane" value="${seat.airplane.idAirplane}"/>
                                <input type="text" 
                                       value="${seat.airplane.registrationNumber} - ${seat.airplane.model}"
                                       disabled
                                       style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; background-color: #e9ecef;"/>
                                <small style="color: #666;">L'avion ne peut pas être modifié</small>
                            </c:when>
                            <c:otherwise>
                                <select name="airplane.idAirplane" 
                                        id="airplane"
                                        required
                                        style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                                    <option value="">-- Sélectionner un avion --</option>
                                    <c:forEach items="${airplanes}" var="airplane">
                                        <option value="${airplane.idAirplane}" 
                                                ${seat.airplane != null && seat.airplane.idAirplane == airplane.idAirplane ? 'selected' : ''}>
                                            ${airplane.registrationNumber} - ${airplane.model} (${airplane.capacity} sièges)
                                        </option>
                                    </c:forEach>
                                </select>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <!-- Numéro de siège -->
                    <div style="margin-bottom: 20px;">
                        <label for="seatNumber" style="display: block; margin-bottom: 5px; font-weight: bold;">
                            💺 Numéro de siège <span style="color: red;">*</span>
                        </label>
                        <input type="text" 
                               id="seatNumber" 
                               name="seatNumber" 
                               value="${seat.seatNumber}"
                               required
                               maxlength="5"
                               pattern="[1-9][0-9]{0,2}[A-Z]"
                               placeholder="Ex: 12A, 5C, 23F"
                               style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 18px; text-transform: uppercase;"
                               ${isEdit ? 'readonly style="background-color: #e9ecef;"' : ''}
                               oninput="this.value = this.value.toUpperCase()"/>
                        <small style="color: #666;">Format: Numéro + Lettre (1-999 puis A-Z)</small>
                        <c:if test="${isEdit}">
                            <br/><small style="color: #666;">Le numéro de siège ne peut pas être modifié</small>
                        </c:if>
                    </div>

                    <!-- Classe -->
                    <div style="margin-bottom: 20px;">
                        <label for="seatClass" style="display: block; margin-bottom: 5px; font-weight: bold;">
                            🎫 Classe <span style="color: red;">*</span>
                        </label>
                        <select name="seatClass" 
                                id="seatClass"
                                required
                                onchange="updatePriceSuggestion()"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                            <option value="">-- Sélectionner une classe --</option>
                            <c:forEach items="${seatClasses}" var="seatClass">
                                <option value="${seatClass}" 
                                        ${seat.seatClass == seatClass ? 'selected' : ''}
                                        data-price="${seatClass == 'FIRST' ? '1000' : seatClass == 'BUSINESS' ? '500' : seatClass == 'PREMIUM_ECONOMY' ? '200' : '100'}">
                                    ${seatClass.displayName} - ${seatClass.description}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Prix de base -->
                    <div style="margin-bottom: 20px;">
                        <label for="basePrice" style="display: block; margin-bottom: 5px; font-weight: bold;">
                            💰 Prix de base (€)
                        </label>
                        <input type="number" 
                               id="basePrice" 
                               name="basePrice" 
                               value="${seat.basePrice}"
                               step="0.01"
                               min="0"
                               placeholder="Ex: 150.00"
                               style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <small id="priceSuggestion" style="color: #28a745;"></small>
                    </div>
                </div>

                <!-- Colonne droite -->
                <div>
                    <!-- Caractéristiques du siège -->
                    <fieldset style="border: 1px solid #ddd; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                        <legend style="font-weight: bold; color: #007bff;">📍 Position du siège</legend>
                        
                        <div style="margin-bottom: 15px;">
                            <label style="display: flex; align-items: center; cursor: pointer;">
                                <input type="checkbox" 
                                       name="isWindowSeat" 
                                       value="true"
                                       ${seat.isWindowSeat ? 'checked' : ''}
                                       style="margin-right: 10px; width: 20px; height: 20px;"/>
                                <span style="font-size: 16px;">🪟 Siège hublot</span>
                            </label>
                            <small style="color: #666; margin-left: 30px;">Vue sur l'extérieur</small>
                        </div>

                        <div style="margin-bottom: 15px;">
                            <label style="display: flex; align-items: center; cursor: pointer;">
                                <input type="checkbox" 
                                       name="isAisleSeat" 
                                       value="true"
                                       ${seat.isAisleSeat ? 'checked' : ''}
                                       style="margin-right: 10px; width: 20px; height: 20px;"/>
                                <span style="font-size: 16px;">🚶 Siège côté allée</span>
                            </label>
                            <small style="color: #666; margin-left: 30px;">Accès facile à l'allée</small>
                        </div>

                        <div style="margin-bottom: 15px;">
                            <label style="display: flex; align-items: center; cursor: pointer;">
                                <input type="checkbox" 
                                       name="isEmergencyExit" 
                                       value="true"
                                       ${seat.isEmergencyExit ? 'checked' : ''}
                                       style="margin-right: 10px; width: 20px; height: 20px;"/>
                                <span style="font-size: 16px;">🚪 Sortie de secours</span>
                            </label>
                            <small style="color: #666; margin-left: 30px;">Plus d'espace pour les jambes</small>
                        </div>
                    </fieldset>

                    <!-- Disponibilité -->
                    <fieldset style="border: 1px solid #ddd; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                        <legend style="font-weight: bold; color: #007bff;">📊 Statut</legend>
                        
                        <div>
                            <label style="display: flex; align-items: center; cursor: pointer;">
                                <input type="checkbox" 
                                       name="isAvailable" 
                                       value="true"
                                       ${seat.isAvailable == null || seat.isAvailable ? 'checked' : ''}
                                       style="margin-right: 10px; width: 20px; height: 20px;"/>
                                <span style="font-size: 16px;">✓ Siège disponible</span>
                            </label>
                            <small style="color: #666; margin-left: 30px;">
                                Décochez si le siège est occupé ou hors service
                            </small>
                        </div>
                    </fieldset>

                    <!-- Notes -->
                    <div style="margin-bottom: 20px;">
                        <label for="notes" style="display: block; margin-bottom: 5px; font-weight: bold;">
                            📝 Notes / Remarques
                        </label>
                        <textarea id="notes" 
                                  name="notes" 
                                  rows="4"
                                  maxlength="500"
                                  placeholder="Informations supplémentaires sur le siège..."
                                  style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; resize: vertical;">${seat.notes}</textarea>
                        <small style="color: #666;">Optionnel (max 500 caractères)</small>
                    </div>
                </div>
            </div>

            <!-- Boutons -->
            <div style="margin-top: 30px; border-top: 1px solid #ddd; padding-top: 20px;">
                <button type="submit" 
                        class="btn"
                        style="background-color: #28a745; border-color: #28a745; margin-right: 10px; padding: 12px 30px; font-size: 16px;">
                    💾 ${isEdit ? 'Mettre à jour' : 'Enregistrer'}
                </button>
                <a href="${pageContext.request.contextPath}/seats${not empty seat.airplane ? '?airplaneId='.concat(seat.airplane.idAirplane) : ''}" 
                   class="btn"
                   style="background-color: #6c757d; border-color: #6c757d; display: inline-block; padding: 12px 30px; font-size: 16px;">
                    ❌ Annuler
                </a>
            </div>
        </form>
    </div>

    <!-- Aide -->
    <div style="margin-top: 20px; padding: 15px; background-color: #e7f3ff; border-left: 4px solid #007bff; border-radius: 4px;">
        <strong>💡 Conseils :</strong>
        <ul style="margin: 10px 0 0 20px;">
            <li>Le numéro de siège doit être unique pour chaque avion</li>
            <li>Utilisez le format standard : numéro de rangée + lettre de colonne (ex: 12A)</li>
            <li>Les sièges hublot sont généralement A, F (6 colonnes) ou A, K (10 colonnes)</li>
            <li>Les sièges allée sont généralement C, D ou D, E selon la configuration</li>
            <li>Les sorties de secours ont plus d'espace mais des restrictions d'âge</li>
        </ul>
    </div>
</div>

<script>
function updatePriceSuggestion() {
    const select = document.getElementById('seatClass');
    const suggestion = document.getElementById('priceSuggestion');
    const priceInput = document.getElementById('basePrice');
    
    if (select.selectedIndex > 0) {
        const selectedOption = select.options[select.selectedIndex];
        const suggestedPrice = selectedOption.getAttribute('data-price');
        suggestion.textContent = '💡 Prix suggéré : ' + suggestedPrice + ' €';
        
        if (!priceInput.value) {
            priceInput.value = suggestedPrice;
        }
    } else {
        suggestion.textContent = '';
    }
}

// Initialiser la suggestion au chargement
document.addEventListener('DOMContentLoaded', function() {
    updatePriceSuggestion();
});
</script>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
