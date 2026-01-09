<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>💺 Gestion des Sièges</h1>

    <!-- Messages de succès/erreur -->
    <c:if test="${not empty successMessage}">
        <div style="padding: 10px; background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; border-radius: 5px; margin-bottom: 15px;">
            ✅ ${successMessage}
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div style="padding: 10px; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; border-radius: 5px; margin-bottom: 15px;">
            ❌ ${errorMessage}
        </div>
    </c:if>

    <!-- Section Filtres -->
    <div style="background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); margin-bottom: 20px;">
        <div style="display: flex; gap: 20px; flex-wrap: wrap; align-items: end;">
            
            <!-- Filtre par avion -->
            <div style="flex: 1; min-width: 250px;">
                <form method="get" action="${pageContext.request.contextPath}/seats" style="margin: 0;">
                    <label style="display: block; margin-bottom: 5px; font-weight: bold;">✈️ Sélectionner un avion</label>
                    <select name="airplaneId" 
                            onchange="this.form.submit()"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                        <option value="">-- Tous les avions --</option>
                        <c:forEach items="${airplanes}" var="airplane">
                            <option value="${airplane.idAirplane}" 
                                    ${selectedAirplaneId == airplane.idAirplane ? 'selected' : ''}>
                                ${airplane.registrationNumber} - ${airplane.model}
                            </option>
                        </c:forEach>
                    </select>
                </form>
            </div>

            <!-- Filtre par classe (si un avion est sélectionné) -->
            <c:if test="${not empty selectedAirplaneId}">
                <div style="min-width: 200px;">
                    <form method="get" action="${pageContext.request.contextPath}/seats" style="margin: 0;">
                        <input type="hidden" name="airplaneId" value="${selectedAirplaneId}"/>
                        <label style="display: block; margin-bottom: 5px; font-weight: bold;">🎫 Filtrer par Classe</label>
                        <select name="seatClass" 
                                onchange="this.form.submit()"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                            <option value="">-- Toutes les classes --</option>
                            <c:forEach items="${seatClasses}" var="seatClass">
                                <option value="${seatClass}" ${selectedClass == seatClass.name() ? 'selected' : ''}>
                                    ${seatClass.displayName}
                                </option>
                            </c:forEach>
                        </select>
                    </form>
                </div>

                <!-- Filtre par disponibilité -->
                <div style="min-width: 200px;">
                    <form method="get" action="${pageContext.request.contextPath}/seats" style="margin: 0;">
                        <input type="hidden" name="airplaneId" value="${selectedAirplaneId}"/>
                        <label style="display: block; margin-bottom: 5px; font-weight: bold;">📊 Disponibilité</label>
                        <select name="availability" 
                                onchange="this.form.submit()"
                                style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                            <option value="">-- Tous --</option>
                            <option value="available" ${selectedAvailability == 'available' ? 'selected' : ''}>
                                Disponibles uniquement
                            </option>
                        </select>
                    </form>
                </div>

                <!-- Recherche par numéro -->
                <div style="flex: 1; min-width: 200px;">
                    <form method="get" action="${pageContext.request.contextPath}/seats/search" style="margin: 0;">
                        <input type="hidden" name="airplaneId" value="${selectedAirplaneId}"/>
                        <label style="display: block; margin-bottom: 5px; font-weight: bold;">🔍 Recherche</label>
                        <div style="display: flex; gap: 5px;">
                            <input type="text" 
                                   name="keyword" 
                                   placeholder="Numéro de siège..."
                                   value="${searchKeyword}"
                                   style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;"/>
                            <button type="submit" class="btn">Chercher</button>
                        </div>
                    </form>
                </div>
            </c:if>
        </div>

        <!-- Boutons d'action -->
        <div style="margin-top: 20px; display: flex; gap: 10px; flex-wrap: wrap;">
            <a href="${pageContext.request.contextPath}/seats/new${not empty selectedAirplaneId ? '?airplaneId='.concat(selectedAirplaneId) : ''}" 
               class="btn" style="background-color: #28a745;">
                ➕ Ajouter un siège
            </a>
            <c:if test="${not empty selectedAirplaneId}">
                <a href="${pageContext.request.contextPath}/seats/generate" 
                   class="btn" style="background-color: #17a2b8;">
                    🔧 Générer des sièges
                </a>
            </c:if>
            <c:if test="${not empty selectedAirplaneId or not empty selectedClass or not empty selectedAvailability or not empty searchKeyword}">
                <a href="${pageContext.request.contextPath}/seats" 
                   class="btn" style="background-color: #6c757d;">
                    🔄 Réinitialiser
                </a>
            </c:if>
            <a href="${pageContext.request.contextPath}/" class="btn" style="background-color: #007bff;">
                🏠 Accueil
            </a>
        </div>
    </div>

    <!-- Statistiques (si un avion est sélectionné) -->
    <c:if test="${not empty selectedAirplaneId and not empty statistics}">
        <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
            <h3 style="margin-top: 0; color: white;">📊 Statistiques de l'avion</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 15px;">
                <div style="background: rgba(255,255,255,0.2); padding: 15px; border-radius: 5px; text-align: center;">
                    <div style="font-size: 32px; font-weight: bold;">${totalSeats}</div>
                    <div>Total de sièges</div>
                </div>
                <div style="background: rgba(255,255,255,0.2); padding: 15px; border-radius: 5px; text-align: center;">
                    <div style="font-size: 32px; font-weight: bold; color: #90EE90;">${availableSeats}</div>
                    <div>Disponibles</div>
                </div>
                <div style="background: rgba(255,255,255,0.2); padding: 15px; border-radius: 5px; text-align: center;">
                    <div style="font-size: 32px; font-weight: bold; color: #FFB6C1;">${totalSeats - availableSeats}</div>
                    <div>Occupés</div>
                </div>
                <c:if test="${not empty statistics}">
                    <c:forEach items="${statistics}" var="stat">
                        <div style="background: rgba(255,255,255,0.2); padding: 15px; border-radius: 5px; text-align: center;">
                            <div style="font-size: 14px; font-weight: bold;">${stat.key.displayName}</div>
                            <div style="font-size: 18px;">${stat.value.total} sièges (${stat.value.available} dispo)</div>
                        </div>
                    </c:forEach>
                </c:if>
            </div>
        </div>
    </c:if>

    <!-- Tableau des sièges -->
    <table style="width: 100%; border-collapse: collapse; background: white; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
        <thead>
            <tr style="background-color: #007bff; color: white;">
                <th style="padding: 12px; text-align: left;">Siège</th>
                <th style="padding: 12px; text-align: left;">Avion</th>
                <th style="padding: 12px; text-align: left;">Classe</th>
                <th style="padding: 12px; text-align: center;">Position</th>
                <th style="padding: 12px; text-align: center;">Prix</th>
                <th style="padding: 12px; text-align: center;">Statut</th>
                <th style="padding: 12px; text-align: center; width: 250px;">Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty seats}">
                    <tr>
                        <td colspan="7" style="padding: 40px; text-align: center; color: #666;">
                            <div style="font-size: 48px; margin-bottom: 10px;">💺</div>
                            <strong>Aucun siège trouvé</strong>
                            <p style="margin: 10px 0 0 0;">
                                ${empty selectedAirplaneId ? 'Sélectionnez un avion pour voir ses sièges' : 'Commencez par ajouter des sièges à cet avion'}
                            </p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${seats}" var="seat" varStatus="status">
                        <tr style="border-bottom: 1px solid #ddd; ${status.index % 2 == 0 ? 'background-color: #f8f9fa;' : ''}">
                            <td style="padding: 12px;">
                                <strong style="font-size: 18px; color: #007bff;">${seat.seatNumber}</strong>
                            </td>
                            <td style="padding: 12px;">
                                ${seat.airplane.registrationNumber}<br/>
                                <small style="color: #666;">${seat.airplane.model}</small>
                            </td>
                            <td style="padding: 12px;">
                                <span style="background-color: 
                                    ${seat.seatClass == 'FIRST' ? '#ffd700' : 
                                      seat.seatClass == 'BUSINESS' ? '#4169e1' : 
                                      seat.seatClass == 'PREMIUM_ECONOMY' ? '#32cd32' : '#808080'}; 
                                    color: white; padding: 4px 8px; border-radius: 3px; font-size: 12px;">
                                    ${seat.seatClass.displayName}
                                </span>
                            </td>
                            <td style="padding: 12px; text-align: center;">
                                <c:if test="${seat.isWindowSeat}">🪟</c:if>
                                <c:if test="${seat.isAisleSeat}">🚶</c:if>
                                <c:if test="${seat.isEmergencyExit}">🚪</c:if>
                                <c:if test="${!seat.isWindowSeat && !seat.isAisleSeat && !seat.isEmergencyExit}">
                                    <span style="color: #ccc;">-</span>
                                </c:if>
                            </td>
                            <td style="padding: 12px; text-align: center;">
                                <c:choose>
                                    <c:when test="${not empty seat.basePrice}">
                                        <strong>${seat.basePrice} €</strong>
                                    </c:when>
                                    <c:otherwise>
                                        <span style="color: #999;">N/A</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td style="padding: 12px; text-align: center;">
                                <span style="background-color: ${seat.isAvailable ? '#28a745' : '#dc3545'}; 
                                             color: white; padding: 5px 10px; border-radius: 15px; font-size: 12px;">
                                    ${seat.isAvailable ? '✓ Disponible' : '✗ Occupé'}
                                </span>
                            </td>
                            <td style="padding: 12px; text-align: center;">
                                <a href="${pageContext.request.contextPath}/seats/toggle-availability/${seat.idSeat}${not empty selectedAirplaneId ? '?airplaneId='.concat(selectedAirplaneId) : ''}" 
                                   class="btn"
                                   style="background-color: ${seat.isAvailable ? '#ffc107' : '#28a745'}; padding: 5px 8px; font-size: 11px; margin: 2px;">
                                    ${seat.isAvailable ? '🔒' : '🔓'}
                                </a>
                                <a href="${pageContext.request.contextPath}/seats/edit/${seat.idSeat}" 
                                   class="btn"
                                   style="background-color: #17a2b8; padding: 5px 8px; font-size: 11px; margin: 2px;">
                                    ✏️
                                </a>
                                <a href="${pageContext.request.contextPath}/seats/delete/${seat.idSeat}${not empty selectedAirplaneId ? '?airplaneId='.concat(selectedAirplaneId) : ''}" 
                                   class="btn"
                                   style="background-color: #dc3545; padding: 5px 8px; font-size: 11px; margin: 2px;"
                                   onclick="return confirm('Supprimer le siège ${seat.seatNumber} ?');">
                                    🗑️
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <!-- Résumé -->
    <div style="margin-top: 20px; padding: 15px; background-color: #e7f3ff; border-left: 4px solid #007bff; border-radius: 4px;">
        <strong>📊 Total :</strong> ${seats.size()} siège(s) affiché(s)
    </div>

    <!-- Légende -->
    <div style="margin-top: 20px; padding: 15px; background: white; border-radius: 5px; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
        <strong>📖 Légende :</strong>
        <div style="display: flex; gap: 20px; margin-top: 10px; flex-wrap: wrap;">
            <span>🪟 Hublot</span>
            <span>🚶 Allée</span>
            <span>🚪 Sortie de secours</span>
            <span>🔒 Marquer comme occupé</span>
            <span>🔓 Marquer comme disponible</span>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
