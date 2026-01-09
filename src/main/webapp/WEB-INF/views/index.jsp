<%@ page contentType="text/html;charset=UTF-8" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<!-- Contenu principal -->
<main class="app-content">
    <div class="main-content">
        <h1>✈ Airline Management System</h1>

        <p>
            Bienvenue dans l’application de gestion de la compagnie aérienne.
            Cette application permet de gérer les données opérationnelles
            telles que les aéroports, les avions, les vols et les réservations.
        </p>

        <form action="" method="get">
            
            <select name="depart" id="" >
                <% for(int i =0; i< 5 ;i++) {%>
                <option value="">depart </option>
                <%  } %>
            </select>
             <select name="arrivee" id="" >
                 
                 <% for(int i =0; i< 5 ;i++) {%>
                 <option value="">arrivee </option>
                 <%  } %>
             </select>
             <input type="submit" value="valider">
        </form>


        <hr/>

        <h2>Fonctionnalités disponibles</h2>
        <ul>
            <li>✅ Gestion des aéroports</li>
            <li>✅ Gestion des avions</li>
            <li>✅ Gestion des sièges</li>
        </ul>

        <h2>Fonctionnalités à venir</h2>
        <ul>
            <li>🕒 Gestion des vols</li>
            <li>🕒 Réservations & billets</li>
        </ul>

        <hr/>

        <h2>Accès rapide</h2>
        <a class="btn" href="${pageContext.request.contextPath}/airports">
            Gérer les aéroports
        </a>
        <a class="btn" href="${pageContext.request.contextPath}/airplanes">
            Gérer les avions
        </a>
        <a class="btn" href="${pageContext.request.contextPath}/seats">
            Gérer les sièges
        </a>
    </div>
</main>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
