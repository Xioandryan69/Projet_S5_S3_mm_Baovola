<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${airplane.idAirplane == null ? 'Ajouter' : 'Modifier'} un Avion</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .form-container {
            max-width: 900px;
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

        .form-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 40px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-bottom: 25px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full-width {
            grid-column: span 2;
        }

        label {
            font-weight: 600;
            margin-bottom: 8px;
            color: #333;
            font-size: 14px;
        }

        .required::after {
            content: " *";
            color: #e74c3c;
        }

        input[type="text"],
        input[type="number"],
        select {
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            transition: all 0.3s ease;
            font-family: inherit;
        }

        input[type="text"]:focus,
        input[type="number"]:focus,
        select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .help-text {
            font-size: 12px;
            color: #999;
            margin-top: 5px;
        }

        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: flex-end;
            margin-top: 30px;
            padding-top: 30px;
            border-top: 2px solid #f0f0f0;
        }

        .btn {
            padding: 12px 30px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
        }

        .info-box {
            background: #e7f3ff;
            border-left: 4px solid #2196F3;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 25px;
        }

        .info-box h3 {
            margin: 0 0 8px 0;
            color: #1976D2;
            font-size: 16px;
        }

        .info-box p {
            margin: 0;
            color: #555;
            font-size: 14px;
        }

        .status-options {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
        }

        .status-option {
            position: relative;
        }

        .status-option input[type="radio"] {
            position: absolute;
            opacity: 0;
        }

        .status-option label {
            display: block;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 0;
        }

        .status-option input[type="radio"]:checked + label {
            border-color: #667eea;
            background: #f0f4ff;
            font-weight: 600;
        }

        .status-option label:hover {
            border-color: #667eea;
        }

        @media (max-width: 768px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            
            .form-group.full-width {
                grid-column: span 1;
            }
            
            .status-options {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <jsp:include page="../layout/header.jsp" />
    
    <div style="display: flex;">
        <jsp:include page="../layout/sidebar.jsp" />
        
        <div class="form-container">
            <div class="page-header">
                <h1>
                    <c:choose>
                        <c:when test="${airplane.idAirplane == null}">
                            ➕ Ajouter un Avion
                        </c:when>
                        <c:otherwise>
                            ✏️ Modifier l'Avion #${airplane.idAirplane}
                        </c:otherwise>
                    </c:choose>
                </h1>
                <p>
                    <c:choose>
                        <c:when test="${airplane.idAirplane == null}">
                            Ajoutez un nouvel avion à votre flotte
                        </c:when>
                        <c:otherwise>
                            Modifiez les informations de l'avion ${airplane.registrationNumber}
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

            <div class="form-card">
                <c:if test="${airplane.idAirplane == null}">
                    <div class="info-box">
                        <h3>ℹ️ Information</h3>
                        <p>Remplissez tous les champs obligatoires (*) pour ajouter un nouvel avion à votre flotte.</p>
                    </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/airplanes/save" method="post">
                    <input type="hidden" name="idAirplane" value="${airplane.idAirplane}" />

                    <div class="form-grid">
                        <!-- Immatriculation -->
                        <div class="form-group">
                            <label for="registrationNumber" class="required">Immatriculation</label>
                            <input type="text" 
                                   id="registrationNumber" 
                                   name="registrationNumber" 
                                   value="${airplane.registrationNumber}"
                                   placeholder="Ex: F-ABCD"
                                   required 
                                   maxlength="20"
                                   pattern="[A-Z0-9-]+"
                                   title="Format: lettres majuscules, chiffres et tirets uniquement">
                            <span class="help-text">Format: F-ABCD, N12345, etc.</span>
                        </div>

                        <!-- Statut -->
                        <div class="form-group">
                            <label class="required">Statut</label>
                            <div class="status-options">
                                <div class="status-option">
                                    <input type="radio" 
                                           id="status-active" 
                                           name="status" 
                                           value="ACTIVE"
                                           ${airplane.status == 'ACTIVE' || airplane.status == null ? 'checked' : ''}>
                                    <label for="status-active">✓ Actif</label>
                                </div>
                                <div class="status-option">
                                    <input type="radio" 
                                           id="status-maintenance" 
                                           name="status" 
                                           value="MAINTENANCE"
                                           ${airplane.status == 'MAINTENANCE' ? 'checked' : ''}>
                                    <label for="status-maintenance">🔧 Maintenance</label>
                                </div>
                                <div class="status-option">
                                    <input type="radio" 
                                           id="status-retired" 
                                           name="status" 
                                           value="RETIRED"
                                           ${airplane.status == 'RETIRED' ? 'checked' : ''}>
                                    <label for="status-retired">📦 Retiré</label>
                                </div>
                            </div>
                        </div>

                        <!-- Modèle -->
                        <div class="form-group">
                            <label for="model" class="required">Modèle</label>
                            <input type="text" 
                                   id="model" 
                                   name="model" 
                                   value="${airplane.model}"
                                   placeholder="Ex: Boeing 737-800"
                                   required 
                                   maxlength="100">
                            <span class="help-text">Modèle complet de l'avion</span>
                        </div>

                        <!-- Constructeur -->
                        <div class="form-group">
                            <label for="manufacturer" class="required">Constructeur</label>
                            <select id="manufacturer" name="manufacturer" required>
                                <option value="">-- Sélectionner --</option>
                                <option value="Airbus" ${airplane.manufacturer == 'Airbus' ? 'selected' : ''}>Airbus</option>
                                <option value="Boeing" ${airplane.manufacturer == 'Boeing' ? 'selected' : ''}>Boeing</option>
                                <option value="Embraer" ${airplane.manufacturer == 'Embraer' ? 'selected' : ''}>Embraer</option>
                                <option value="Bombardier" ${airplane.manufacturer == 'Bombardier' ? 'selected' : ''}>Bombardier</option>
                                <option value="ATR" ${airplane.manufacturer == 'ATR' ? 'selected' : ''}>ATR</option>
                                <option value="Cessna" ${airplane.manufacturer == 'Cessna' ? 'selected' : ''}>Cessna</option>
                                <option value="Dassault" ${airplane.manufacturer == 'Dassault' ? 'selected' : ''}>Dassault</option>
                                <option value="Autre" ${airplane.manufacturer == 'Autre' ? 'selected' : ''}>Autre</option>
                            </select>
                            <span class="help-text">Fabricant de l'appareil</span>
                        </div>

                        <!-- Capacité -->
                        <div class="form-group full-width">
                            <label for="capacity" class="required">Capacité (passagers)</label>
                            <input type="number" 
                                   id="capacity" 
                                   name="capacity" 
                                   value="${airplane.capacity}"
                                   placeholder="Ex: 180"
                                   required 
                                   min="1" 
                                   max="1000"
                                   step="1">
                            <span class="help-text">Nombre maximum de passagers que l'avion peut transporter</span>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="form-actions">
                        <a href="${pageContext.request.contextPath}/airplanes" class="btn btn-secondary">
                            ❌ Annuler
                        </a>
                        <button type="submit" class="btn btn-primary">
                            <c:choose>
                                <c:when test="${airplane.idAirplane == null}">
                                    ✓ Ajouter l'Avion
                                </c:when>
                                <c:otherwise>
                                    ✓ Enregistrer les Modifications
                                </c:otherwise>
                            </c:choose>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <jsp:include page="../layout/footer.jsp" />

    <script>
        // Validation en temps réel de l'immatriculation
        document.getElementById('registrationNumber').addEventListener('input', function(e) {
            this.value = this.value.toUpperCase();
        });

        // Suggestions de capacité basées sur le modèle
        const modelCapacitySuggestions = {
            'A320': 180,
            'A321': 220,
            'A330': 277,
            'A350': 325,
            'A380': 555,
            'B737': 189,
            'B747': 416,
            'B777': 368,
            'B787': 242,
            'E190': 114,
            'CRJ900': 90
        };

        document.getElementById('model').addEventListener('blur', function(e) {
            const model = this.value.toUpperCase();
            const capacityInput = document.getElementById('capacity');
            
            if (!capacityInput.value) {
                for (let key in modelCapacitySuggestions) {
                    if (model.includes(key)) {
                        capacityInput.value = modelCapacitySuggestions[key];
                        capacityInput.style.borderColor = '#11998e';
                        setTimeout(() => {
                            capacityInput.style.borderColor = '';
                        }, 2000);
                        break;
                    }
                }
            }
        });
    </script>
</body>
</html>
