<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>🏢 Gestion des Aéroports</h1>

    <!-- Section Recherche et Filtres -->
    <div style="background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); margin-bottom: 20px;">
        <div style="display: flex; gap: 20px; flex-wrap: wrap; align-items: end;">
            
            <!-- Barre de recherche -->
            <div style="flex: 1; min-width: 250px;">
                <form method="get" action="${pageContext.request.contextPath}/airports/search" style="margin: 0;">
                    <label style="display: block; margin-bottom: 5px; font-weight: bold;">🔍 Recherche</label>
                    <div style="display: flex; gap: 10px;">
                        <input type="text" 
                               name="q" 
                               placeholder="Code IATA ou ville..." 
                               value="${searchQuery}"
                               style="flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <button type="submit" class="btn" style="white-space: nowrap;">Rechercher</button>
                    </div>
                </form>
            </div>

            <!-- Filtre par pays -->
            <div style="min-width: 200px;">
                <form method="get" action="${pageContext.request.contextPath}/airports/filter" style="margin: 0;">
                    <label style="display: block; margin-bottom: 5px; font-weight: bold;">🌍 Filtrer par Pays</label>
                    <select name="country" 
                            onchange="this.form.submit()"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                        <option value="">-- Tous les pays --</option>
                        <c:forEach items="${countries}" var="country">
                            <option value="${country}" ${selectedCountry == country ? 'selected' : ''}>${country}</option>
                        </c:forEach>
                    </select>
                </form>
            </div>

            <!-- Filtre par ville -->
            <div style="min-width: 200px;">
                <form method="get" action="${pageContext.request.contextPath}/airports/filter" style="margin: 0;">
                    <label style="display: block; margin-bottom: 5px; font-weight: bold;">🏙️ Filtrer par Ville</label>
                    <select name="city" 
                            onchange="this.form.submit()"
                            style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px;">
                        <option value="">-- Toutes les villes --</option>
                        <c:forEach items="${cities}" var="city">
                            <option value="${city}" ${selectedCity == city ? 'selected' : ''}>${city}</option>
                        </c:forEach>
                    </select>
                </form>
            </div>
        </div>

        <!-- Boutons d'action -->
        <div style="margin-top: 20px; display: flex; gap: 10px;">
            <a href="${pageContext.request.contextPath}/airports/new" class="btn" style="background-color: #28a745;">
                ➕ Ajouter un aéroport
            </a>
            <c:if test="${not empty searchQuery or not empty selectedCountry or not empty selectedCity}">
                <a href="${pageContext.request.contextPath}/airports" class="btn" style="background-color: #6c757d;">
                    🔄 Réinitialiser les filtres
                </a>
            </c:if>
            <a href="${pageContext.request.contextPath}/" class="btn" style="background-color: #007bff;">
                🏠 Accueil
            </a>
        </div>
    </div>

    <!-- Messages de statut -->
    <c:if test="${not empty searchQuery}">
        <div style="padding: 10px; background-color: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; border-radius: 5px; margin-bottom: 15px;">
            🔍 Résultats de recherche pour : <strong>"${searchQuery}"</strong>
        </div>
    </c:if>
    <c:if test="${not empty selectedCountry}">
        <div style="padding: 10px; background-color: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; border-radius: 5px; margin-bottom: 15px;">
            🌍 Filtré par pays : <strong>${selectedCountry}</strong>
        </div>
    </c:if>
    <c:if test="${not empty selectedCity}">
        <div style="padding: 10px; background-color: #d1ecf1; color: #0c5460; border: 1px solid #bee5eb; border-radius: 5px; margin-bottom: 15px;">
            🏙️ Filtré par ville : <strong>${selectedCity}</strong>
        </div>
    </c:if>

    <!-- Tableau -->
    <table style="width: 100%; border-collapse: collapse; background: white; box-shadow: 0 2px 4px rgba(0,0,0,0.1);">
        <thead>
            <tr style="background-color: #007bff; color: white;">
                <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd;">Code IATA</th>
                <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd;">Nom</th>
                <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd;">Ville</th>
                <th style="padding: 12px; text-align: left; border-bottom: 2px solid #ddd;">Pays</th>
                <th style="padding: 12px; text-align: center; border-bottom: 2px solid #ddd; width: 180px;">Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty airports}">
                    <tr>
                        <td colspan="5" style="padding: 40px; text-align: center; color: #666;">
                            <div style="font-size: 48px; margin-bottom: 10px;">✈️</div>
                            <strong>Aucun aéroport trouvé</strong>
                            <p style="margin: 10px 0 0 0;">
                                <c:choose>
                                    <c:when test="${not empty searchQuery or not empty selectedCountry or not empty selectedCity}">
                                        Essayez de modifier vos critères de recherche ou de filtrage.
                                    </c:when>
                                    <c:otherwise>
                                        Commencez par ajouter votre premier aéroport.
                                    </c:otherwise>
                                </c:choose>
                            </p>
                        </td>
                    </tr>
                </c:when>
                <c:otherwise>
                    <c:forEach items="${airports}" var="a" varStatus="status">
                        <tr style="border-bottom: 1px solid #ddd; ${status.index % 2 == 0 ? 'background-color: #f8f9fa;' : ''}">
                            <td style="padding: 12px; font-weight: bold; color: #007bff;">${a.codeIata}</td>
                            <td style="padding: 12px;">${a.name}</td>
                            <td style="padding: 12px;">🏙️ ${a.city}</td>
                            <td style="padding: 12px;">🌍 ${a.country}</td>
                            <td style="padding: 12px; text-align: center;">
                                <a href="${pageContext.request.contextPath}/airports/edit/${a.idAirport}" 
                                   class="btn"
                                   style="background-color: #ffc107; border-color: #ffc107; padding: 5px 10px; font-size: 12px; margin-right: 5px; text-decoration: none;">
                                    ✏️ Modifier
                                </a>
                                <a href="${pageContext.request.contextPath}/airports/delete/${a.idAirport}" 
                                   class="btn"
                                   style="background-color: #dc3545; border-color: #dc3545; padding: 5px 10px; font-size: 12px; text-decoration: none;"
                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer l\'aéroport ${a.name} (${a.codeIata}) ?');">
                                    🗑️ Supprimer
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>

    <!-- Statistiques -->
    <div style="margin-top: 20px; padding: 15px; background-color: #e7f3ff; border-left: 4px solid #007bff; border-radius: 4px;">
        <strong>📊 Total :</strong> <c:out value="${airports.size()}" default="0"/> aéroport(s)
        <c:if test="${not empty countries}">
            <span style="margin-left: 20px;">
                <strong>🌍 Pays :</strong> ${countries.size()}
            </span>
        </c:if>
        <c:if test="${not empty cities}">
            <span style="margin-left: 20px;">
                <strong>🏙️ Villes :</strong> ${cities.size()}
            </span>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
