<%@ page contentType="text/html;charset=UTF-8" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>${airport.idAirport == null ? "Ajouter un aéroport" : "Modifier un aéroport"}</h1>

    <form method="post" action="${pageContext.request.contextPath}/airports/save">
        <input type="hidden" name="idAirport" value="${airport.idAirport}"/>

        <div>
            <label>Code IATA</label><br/>
            <input type="text" name="codeIata" value="${airport.codeIata}" maxlength="3" required/>
        </div>

        <div>
            <label>Nom</label><br/>
            <input type="text" name="name" value="${airport.name}" required/>
        </div>

        <div>
            <label>Ville</label><br/>
            <input type="text" name="city" value="${airport.city}" required/>
        </div>

        <div>
            <label>Pays</label><br/>
            <input type="text" name="country" value="${airport.country}" required/>
        </div>

        <br/>
        <button class="btn">Enregistrer</button>
        <a class="btn btn-danger" href="${pageContext.request.contextPath}/airports">Annuler</a>
    </form>
</div>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
