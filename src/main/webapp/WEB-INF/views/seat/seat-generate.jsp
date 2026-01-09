<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/views/layout/header.jsp"/>
<jsp:include page="/WEB-INF/views/layout/sidebar.jsp"/>

<div class="content">
    <h1>🔧 Générateur de Sièges</h1>

    <div style="margin-bottom: 20px;">
        <a class="btn" href="${pageContext.request.contextPath}/seats">
            ⬅️ Retour à la liste
        </a>
    </div>

    <div style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; padding: 20px; border-radius: 8px; margin-bottom: 20px;">
        <h3 style="margin-top: 0; color: white;">ℹ️ À propos de cette fonctionnalité</h3>
        <p style="margin-bottom: 0;">
            Cet outil vous permet de générer automatiquement tous les sièges d'un avion selon une configuration standard.
            C'est beaucoup plus rapide que de créer chaque siège individuellement !
        </p>
    </div>

    <div style="background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); max-width: 800px;">
        <h2>Configuration de la génération</h2>
        
        <form id="generateForm" style="margin-top: 20px;">
            
            <!-- Sélection de l'avion -->
            <div style="margin-bottom: 25px;">
                <label for="airplaneId" style="display: block; margin-bottom: 5px; font-weight: bold; font-size: 16px;">
                    ✈️ Sélectionner l'avion <span style="color: red;">*</span>
                </label>
                <select id="airplaneId" required style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;">
                    <option value="">-- Choisir un avion --</option>
                    <c:forEach items="${airplanes}" var="airplane">
                        <option value="${airplane.idAirplane}">
                            ${airplane.registrationNumber} - ${airplane.model} (Capacité: ${airplane.capacity})
                        </option>
                    </c:forEach>
                </select>
                <small style="color: #dc3545; font-weight: bold;">⚠️ Attention : Cette action supprimera tous les sièges existants de cet avion</small>
            </div>

            <hr style="margin: 30px 0;"/>

            <!-- Configuration des rangées -->
            <div style="margin-bottom: 25px;">
                <label for="rows" style="display: block; margin-bottom: 5px; font-weight: bold; font-size: 16px;">
                    📏 Nombre de rangées <span style="color: red;">*</span>
                </label>
                <input type="number" 
                       id="rows" 
                       required 
                       min="1" 
                       max="100" 
                       value="30"
                       style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;"/>
                <small style="color: #666;">Entre 1 et 100 rangées</small>
            </div>

            <!-- Configuration des colonnes -->
            <div style="margin-bottom: 25px;">
                <label for="columns" style="display: block; margin-bottom: 5px; font-weight: bold; font-size: 16px;">
                    📐 Configuration des colonnes <span style="color: red;">*</span>
                </label>
                <select id="columns" required style="width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 4px; font-size: 14px;">
                    <option value="ABC-DEF">3-3 (ABC-DEF) - 6 sièges par rangée</option>
                    <option value="AB-CDEF">2-4 (AB-CDEF) - 6 sièges par rangée</option>
                    <option value="ABC-DEFG">3-4 (ABC-DEFG) - 7 sièges par rangée</option>
                    <option value="AB-CD-EF">2-2-2 (AB-CD-EF) - 6 sièges par rangée</option>
                    <option value="ABC-DEF-GHI">3-3-3 (ABC-DEF-GHI) - 9 sièges par rangée</option>
                    <option value="ABC-DEFG-HJK">3-4-3 (ABC-DEFG-HJK) - 10 sièges par rangée</option>
                </select>
                <small style="color: #666;">Le "-" représente l'allée centrale</small>
            </div>

            <hr style="margin: 30px 0;"/>

            <!-- Configuration des classes -->
            <div style="margin-bottom: 25px;">
                <h3 style="color: #007bff; margin-bottom: 15px;">🎫 Répartition des classes</h3>
                <p style="color: #666; margin-bottom: 20px;">
                    Définissez quelle classe de siège pour chaque section de rangées
                </p>

                <!-- Première classe -->
                <div style="margin-bottom: 20px; padding: 15px; background-color: #fff3cd; border-radius: 5px;">
                    <label style="display: block; font-weight: bold; margin-bottom: 10px;">
                        ⭐ Première Classe
                    </label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <span>Rangées</span>
                        <input type="number" id="firstStart" min="0" value="1" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span>à</span>
                        <input type="number" id="firstEnd" min="0" value="2" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span style="color: #666;">(Prix: 1000€)</span>
                    </div>
                </div>

                <!-- Business -->
                <div style="margin-bottom: 20px; padding: 15px; background-color: #d1ecf1; border-radius: 5px;">
                    <label style="display: block; font-weight: bold; margin-bottom: 10px;">
                        💼 Classe Affaires
                    </label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <span>Rangées</span>
                        <input type="number" id="businessStart" min="0" value="3" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span>à</span>
                        <input type="number" id="businessEnd" min="0" value="5" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span style="color: #666;">(Prix: 500€)</span>
                    </div>
                </div>

                <!-- Premium Economy -->
                <div style="margin-bottom: 20px; padding: 15px; background-color: #d4edda; border-radius: 5px;">
                    <label style="display: block; font-weight: bold; margin-bottom: 10px;">
                        ✨ Économique Premium
                    </label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <span>Rangées</span>
                        <input type="number" id="premiumStart" min="0" value="6" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span>à</span>
                        <input type="number" id="premiumEnd" min="0" value="10" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span style="color: #666;">(Prix: 200€)</span>
                    </div>
                </div>

                <!-- Economy -->
                <div style="margin-bottom: 20px; padding: 15px; background-color: #e2e3e5; border-radius: 5px;">
                    <label style="display: block; font-weight: bold; margin-bottom: 10px;">
                        🎫 Classe Économique
                    </label>
                    <div style="display: flex; gap: 10px; align-items: center;">
                        <span>Rangées</span>
                        <input type="number" id="economyStart" min="0" value="11" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span>à</span>
                        <input type="number" id="economyEnd" min="0" value="30" style="width: 80px; padding: 8px; border: 1px solid #ddd; border-radius: 4px;"/>
                        <span style="color: #666;">(Prix: 100€)</span>
                    </div>
                </div>
            </div>

            <hr style="margin: 30px 0;"/>

            <!-- Boutons -->
            <div style="margin-top: 30px;">
                <button type="button" 
                        onclick="generateSeats()"
                        class="btn"
                        style="background-color: #28a745; border-color: #28a745; padding: 15px 40px; font-size: 18px;">
                    🔧 Générer les sièges
                </button>
                <a href="${pageContext.request.contextPath}/seats" 
                   class="btn"
                   style="background-color: #6c757d; border-color: #6c757d; display: inline-block; padding: 15px 40px; font-size: 18px; margin-left: 10px;">
                    ❌ Annuler
                </a>
            </div>
        </form>

        <div id="result" style="margin-top: 30px; display: none;"></div>
    </div>

    <!-- Exemples de configurations -->
    <div style="margin-top: 30px; padding: 20px; background: #f8f9fa; border-radius: 8px;">
        <h3 style="margin-top: 0;">📖 Exemples de configurations courantes</h3>
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px;">
            <div style="padding: 15px; background: white; border-radius: 5px; border-left: 4px solid #007bff;">
                <strong>✈️ Boeing 737</strong>
                <p style="margin: 10px 0 0 0; color: #666;">
                    30 rangées, 3-3 (ABC-DEF)<br/>
                    Rangées 1-3: Business<br/>
                    Rangées 4-30: Economy
                </p>
            </div>
            <div style="padding: 15px; background: white; border-radius: 5px; border-left: 4px solid #28a745;">
                <strong>✈️ Airbus A320</strong>
                <p style="margin: 10px 0 0 0; color: #666;">
                    33 rangées, 3-3 (ABC-DEF)<br/>
                    Rangées 1-4: Business<br/>
                    Rangées 5-33: Economy
                </p>
            </div>
            <div style="padding: 15px; background: white; border-radius: 5px; border-left: 4px solid #ffc107;">
                <strong>✈️ Boeing 777</strong>
                <p style="margin: 10px 0 0 0; color: #666;">
                    40 rangées, 3-4-3 (ABC-DEFG-HJK)<br/>
                    Rangées 1-5: First/Business<br/>
                    Rangées 6-10: Premium<br/>
                    Rangées 11-40: Economy
                </p>
            </div>
        </div>
    </div>
</div>

<script>
function generateSeats() {
    const airplaneId = document.getElementById('airplaneId').value;
    const rows = document.getElementById('rows').value;
    const columns = document.getElementById('columns').value;
    
    if (!airplaneId) {
        alert('Veuillez sélectionner un avion');
        return;
    }
    
    if (!confirm('⚠️ Cette action supprimera tous les sièges existants de cet avion. Continuer ?')) {
        return;
    }
    
    // Construire la configuration des classes
    const classConfig = {};
    
    const firstStart = document.getElementById('firstStart').value;
    const firstEnd = document.getElementById('firstEnd').value;
    if (firstStart && firstEnd && parseInt(firstStart) <= parseInt(firstEnd)) {
        classConfig[firstStart + '-' + firstEnd] = 'FIRST';
    }
    
    const businessStart = document.getElementById('businessStart').value;
    const businessEnd = document.getElementById('businessEnd').value;
    if (businessStart && businessEnd && parseInt(businessStart) <= parseInt(businessEnd)) {
        classConfig[businessStart + '-' + businessEnd] = 'BUSINESS';
    }
    
    const premiumStart = document.getElementById('premiumStart').value;
    const premiumEnd = document.getElementById('premiumEnd').value;
    if (premiumStart && premiumEnd && parseInt(premiumStart) <= parseInt(premiumEnd)) {
        classConfig[premiumStart + '-' + premiumEnd] = 'PREMIUM_ECONOMY';
    }
    
    const economyStart = document.getElementById('economyStart').value;
    const economyEnd = document.getElementById('economyEnd').value;
    if (economyStart && economyEnd && parseInt(economyStart) <= parseInt(economyEnd)) {
        classConfig[economyStart + '-' + economyEnd] = 'ECONOMY';
    }
    
    // Afficher un indicateur de chargement
    const resultDiv = document.getElementById('result');
    resultDiv.style.display = 'block';
    resultDiv.innerHTML = '<div style="text-align: center; padding: 20px;"><div style="font-size: 48px;">⏳</div><p>Génération en cours...</p></div>';
    
    // Appel à l'API
    fetch('${pageContext.request.contextPath}/api/seats/airplane/' + airplaneId + '/generate', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({
            rows: parseInt(rows),
            columns: columns,
            classConfig: classConfig
        })
    })
    .then(response => response.json())
    .then(data => {
        if (data.count) {
            resultDiv.innerHTML = `
                <div style="padding: 20px; background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; border-radius: 5px; text-align: center;">
                    <div style="font-size: 64px; margin-bottom: 10px;">✅</div>
                    <h2 style="margin: 0;">Génération réussie !</h2>
                    <p style="font-size: 18px; margin: 10px 0 0 0;">
                        <strong>\${data.count} sièges</strong> ont été générés avec succès
                    </p>
                    <div style="margin-top: 20px;">
                        <a href="${pageContext.request.contextPath}/seats?airplaneId=` + airplaneId + `" 
                           class="btn" style="background-color: #007bff; padding: 12px 30px; font-size: 16px;">
                            Voir les sièges générés
                        </a>
                    </div>
                </div>
            `;
        } else {
            throw new Error(data.error || 'Erreur inconnue');
        }
    })
    .catch(error => {
        resultDiv.innerHTML = `
            <div style="padding: 20px; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; border-radius: 5px;">
                <strong>❌ Erreur :</strong> \${error.message || 'Une erreur est survenue'}
            </div>
        `;
    });
}
</script>

<jsp:include page="/WEB-INF/views/layout/footer.jsp"/>
