<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Avions</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .airplane-container {
            max-width: 1400px;
            margin: 20px auto;
            padding: 20px;
        }

        .page-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            border-radius: 15px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
        }

        .page-header h1 {
            margin: 0 0 10px 0;
            font-size: 32px;
        }

        .page-header p {
            margin: 0;
            opacity: 0.9;
        }

        .actions-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-success {
            background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            color: white;
        }

        .btn-warning {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            color: white;
        }

        .btn-danger {
            background: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
            color: white;
        }

        .btn-sm {
            padding: 8px 16px;
            font-size: 14px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-left: 4px solid #667eea;
        }

        .stat-card h3 {
            margin: 0 0 10px 0;
            color: #666;
            font-size: 14px;
            text-transform: uppercase;
        }

        .stat-card .stat-value {
            font-size: 32px;
            font-weight: bold;
            color: #333;
        }

        .table-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        th {
            padding: 15px;
            text-align: left;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 13px;
            letter-spacing: 0.5px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
        }

        tbody tr {
            transition: background-color 0.2s;
        }

        tbody tr:hover {
            background-color: #f8f9ff;
        }

        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            display: inline-block;
        }

        .status-active {
            background: #d4edda;
            color: #155724;
        }

        .status-maintenance {
            background: #fff3cd;
            color: #856404;
        }

        .status-retired {
            background: #f8d7da;
            color: #721c24;
        }

        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .empty-state-icon {
            font-size: 64px;
            margin-bottom: 20px;
            opacity: 0.3;
        }
    </style>
</head>
<body>
    <jsp:include page="../layout/header.jsp" />
    
    <div style="display: flex;">
        <jsp:include page="../layout/sidebar.jsp" />
        
        <div class="airplane-container">
            <div class="page-header">
                <h1>✈️ Gestion des Avions</h1>
                <p>Gérez votre flotte d'avions - Ajoutez, modifiez ou supprimez des appareils</p>
            </div>

            <!-- Statistiques -->
            <div class="stats-grid">
                <div class="stat-card">
                    <h3>Total Avions</h3>
                    <div class="stat-value">${airplanes.size()}</div>
                </div>
                <div class="stat-card" style="border-left-color: #11998e;">
                    <h3>Actifs</h3>
                    <div class="stat-value">
                        <c:set var="activeCount" value="0" />
                        <c:forEach var="airplane" items="${airplanes}">
                            <c:if test="${airplane.status == 'ACTIVE'}">
                                <c:set var="activeCount" value="${activeCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${activeCount}
                    </div>
                </div>
                <div class="stat-card" style="border-left-color: #f093fb;">
                    <h3>En Maintenance</h3>
                    <div class="stat-value">
                        <c:set var="maintenanceCount" value="0" />
                        <c:forEach var="airplane" items="${airplanes}">
                            <c:if test="${airplane.status == 'MAINTENANCE'}">
                                <c:set var="maintenanceCount" value="${maintenanceCount + 1}" />
                            </c:if>
                        </c:forEach>
                        ${maintenanceCount}
                    </div>
                </div>
                <div class="stat-card" style="border-left-color: #fa709a;">
                    <h3>Capacité Totale</h3>
                    <div class="stat-value">
                        <c:set var="totalCapacity" value="0" />
                        <c:forEach var="airplane" items="${airplanes}">
                            <c:set var="totalCapacity" value="${totalCapacity + airplane.capacity}" />
                        </c:forEach>
                        ${totalCapacity}
                    </div>
                </div>
            </div>

            <!-- Barre d'actions -->
            <div class="actions-bar">
                <div>
                    <a href="${pageContext.request.contextPath}/airplanes/new" class="btn btn-primary">
                        ➕ Ajouter un Avion
                    </a>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/" class="btn btn-sm btn-warning">
                        🏠 Retour Accueil
                    </a>
                </div>
            </div>

            <!-- Table des avions -->
            <div class="table-container">
                <c:choose>
                    <c:when test="${empty airplanes}">
                        <div class="empty-state">
                            <div class="empty-state-icon">✈️</div>
                            <h2>Aucun avion dans la flotte</h2>
                            <p>Commencez par ajouter votre premier avion !</p>
                            <a href="${pageContext.request.contextPath}/airplanes/new" class="btn btn-primary" style="margin-top: 20px;">
                                ➕ Ajouter le premier avion
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Immatriculation</th>
                                    <th>Modèle</th>
                                    <th>Constructeur</th>
                                    <th>Capacité</th>
                                    <th>Statut</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="airplane" items="${airplanes}">
                                    <tr>
                                        <td><strong>#${airplane.idAirplane}</strong></td>
                                        <td>
                                            <strong style="color: #667eea;">${airplane.registrationNumber}</strong>
                                        </td>
                                        <td>${airplane.model}</td>
                                        <td>${airplane.manufacturer}</td>
                                        <td>
                                            <strong>${airplane.capacity}</strong> passagers
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${airplane.status == 'ACTIVE'}">
                                                    <span class="status-badge status-active">✓ Actif</span>
                                                </c:when>
                                                <c:when test="${airplane.status == 'MAINTENANCE'}">
                                                    <span class="status-badge status-maintenance">🔧 Maintenance</span>
                                                </c:when>
                                                <c:when test="${airplane.status == 'RETIRED'}">
                                                    <span class="status-badge status-retired">📦 Retiré</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge">${airplane.status}</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <div class="action-buttons">
                                                <a href="${pageContext.request.contextPath}/airplanes/edit/${airplane.idAirplane}" 
                                                   class="btn btn-sm btn-success">
                                                    ✏️ Modifier
                                                </a>
                                                <a href="${pageContext.request.contextPath}/airplanes/delete/${airplane.idAirplane}" 
                                                   class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer cet avion ?');">
                                                    🗑️ Supprimer
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <jsp:include page="../layout/footer.jsp" />
</body>
</html>
