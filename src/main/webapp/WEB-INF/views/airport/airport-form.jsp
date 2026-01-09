<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>🏢 ${airport.idAirport == null ? 'Ajouter' : 'Modifier'} un Aéroport</h1>

    <div style="margin-bottom: 20px;">
        <a class="btn" href="${pageContext.request.contextPath}/airports">
            ⬅️ Retour à la liste
        </a>
    </div>

    <c:if test="${not empty error}">
        <div style="padding: 10px; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; border-radius: 5px; margin-bottom: 20px;">
            ${error}
        </div>
    </c:if>

    <div style="background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); max-width: 600px;">
        <form action="${pageContext.request.contextPath}/airports/save" method="post">
            
            <!-- ID caché pour la modification -->
            <c:if test="${airport.idAirport != null}">
                <input type="hidden" name="idAirport" value="${airport.idAirport}"/>
            </c:if>

            <!-- Code IATA -->
            <div style="margin-bottom: 20px;">
                <label for="iataCode" style="display: block; margin-bottom: 5px; font-weight: bold;">
                    Code IATA <span style="color: red;">*</span>
                </label>
                <input type="text" 
                       id="codeIata" 
                       name="codeIata" 
                       value="${airport.codeIata}"
                       required
                       maxlength="3"
                       pattern="[A-Z]{3}"
                       placeholder="Ex: CDG, JFK, DXB"
                       style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"
                       oninput="this.value = this.value.toUpperCase()"/>
                <small style="color: #666;">3 lettres majuscules uniquement</small>
            </div>

            <!-- Nom de l'aéroport -->
            <div style="margin-bottom: 20px;">
                <label for="name" style="display: block; margin-bottom: 5px; font-weight: bold;">
                    Nom de l'aéroport <span style="color: red;">*</span>
                </label>
                <input type="text" 
                       id="name" 
                       name="name" 
                       value="${airport.name}"
                       required
                       maxlength="100"
                       placeholder="Ex: Aéroport Charles de Gaulle"
                       style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"/>
            </div>

            <!-- Ville -->
            <div style="margin-bottom: 20px;">
                <label for="city" style="display: block; margin-bottom: 5px; font-weight: bold;">
                    Ville <span style="color: red;">*</span>
                </label>
                <input type="text" 
                       id="city" 
                       name="city" 
                       value="${airport.city}"
                       required
                       maxlength="50"
                       placeholder="Ex: Paris"
                       style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"/>
            </div>

            <!-- Pays -->
            <div style="margin-bottom: 20px;">
                <label for="country" style="display: block; margin-bottom: 5px; font-weight: bold;">
                    Pays <span style="color: red;">*</span>
                </label>
                <input type="text" 
                       id="country" 
                       name="country" 
                       value="${airport.country}"
                       required
                       maxlength="50"
                       placeholder="Ex: France"
                       style="width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"/>
            </div>

            <!-- Boutons -->
            <div style="margin-top: 30px;">
                <button type="submit" 
                        class="btn"
                        style="background-color: #28a745; border-color: #28a745; margin-right: 10px;">
                    💾 ${airport.idAirport == null ? 'Enregistrer' : 'Mettre à jour'}
                </button>
                <a href="${pageContext.request.contextPath}/airports" 
                   class="btn"
                   style="background-color: #6c757d; border-color: #6c757d; display: inline-block;">
                    ❌ Annuler
                </a>
            </div>
        </form>
    </div>

    <div style="margin-top: 20px; padding: 15px; background-color: #e7f3ff; border-left: 4px solid #007bff; border-radius: 4px;">
        <strong>💡 Aide:</strong>
        <ul style="margin: 10px 0 0 20px;">
            <li>Le code IATA doit contenir exactement 3 lettres majuscules</li>
            <li>Tous les champs marqués d'un <span style="color: red;">*</span> sont obligatoires</li>
            <li>Les codes IATA sont des codes internationaux standardisés</li>
        </ul>
    </div>
</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
