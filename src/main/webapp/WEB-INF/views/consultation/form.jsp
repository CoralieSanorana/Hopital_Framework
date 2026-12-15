<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie Consultation - Hôpital</title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fonce: #059669;
            --blanc: #ffffff;
            --texte-fonce: #1e293b;
            --texte-gris: #64748b;
            --bordure: #cbd5e1;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }

        body {
            background-color: var(--bleu-clair);
            color: var(--texte-fonce);
            min-height: 100vh;
            padding: 24px 16px;
        }

        .container {
            max-width: 860px;
            margin: 0 auto;
        }

        .card {
            background-color: var(--blanc);
            border-radius: 14px;
            box-shadow: 0 8px 24px rgba(2, 132, 199, 0.08);
            border-top: 5px solid var(--bleu-principal);
            overflow: hidden;
        }

        .card-header {
            padding: 20px 26px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
        }

        .card-header h2 {
            font-size: 1.3rem;
            color: var(--bleu-fonce);
        }

        form {
            padding: 26px;
        }

        .section-title {
            font-size: 0.9rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            color: var(--bleu-fonce);
            margin: 22px 0 14px;
            padding-bottom: 6px;
            border-bottom: 1px solid #e2e8f0;
        }

        .section-title:first-child {
            margin-top: 0;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px 20px;
        }

        .form-grid-4 {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 14px 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        label {
            font-size: 0.88rem;
            font-weight: 600;
            margin-bottom: 6px;
            color: var(--texte-fonce);
        }

        input[type="text"],
        input[type="number"],
        input[type="datetime-local"],
        select,
        textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1.5px solid var(--bordure);
            border-radius: 8px;
            font-size: 0.94rem;
            background-color: #f8fafc;
            color: var(--texte-fonce);
        }

        textarea {
            resize: vertical;
            min-height: 85px;
        }

        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: var(--bleu-principal);
            background-color: var(--blanc);
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .form-actions {
            margin-top: 24px;
            padding-top: 18px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn-save {
            background-color: var(--vert-medical);
            color: var(--blanc);
            border: none;
            padding: 11px 22px;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-save:hover { background-color: var(--vert-fonce); }

        .btn-cancel {
            background-color: var(--blanc);
            color: var(--texte-gris);
            border: 1px solid var(--bordure);
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 0.92rem;
            font-weight: 600;
            text-decoration: none;
        }

        @media (max-width: 820px) {
            .form-grid, .form-grid-4 { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />
<div class="container">
    <div class="card">
        <div class="card-header">
            <h2>Nouvelle consultation médicale</h2>
            <a href="${pageContext.request.contextPath}/ordonnances/nouveau" class="btn-cancel">Saisir une ordonnance →</a>
        </div>

        <form action="${pageContext.request.contextPath}/consultations/enregistrer" method="post">
            <div class="section-title">Patient, médecin, établissement &amp; date</div>
            <div class="form-grid">
                <div class="form-group">
                    <label for="patientId">Patient</label>
                    <select id="patientId" name="patientId" required>
                        <option value="">-- Choisir un patient --</option>
                        <c:forEach var="pat" items="${patients}">
                            <option value="${pat.id}">${pat.matricule} - ${pat.nom} ${pat.prenom}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="medecinId">Médecin</label>
                    <select id="medecinId" name="medecinId" required>
                        <option value="">-- Choisir un médecin --</option>
                        <c:forEach var="med" items="${medecins}">
                            <option value="${med.id}">${med.matricule} - ${med.nom} ${med.prenom} (${med.specialite})</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="etablissementId">Établissement médical</label>
                    <select id="etablissementId" name="etablissementId" required>
                        <option value="">-- Choisir un établissement --</option>
                        <c:forEach var="etab" items="${etablissements}">
                            <option value="${etab.id}">${etab.nom}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label for="dateHeure">Date et heure</label>
                    <input type="datetime-local" id="dateHeure" name="dateHeure" required />
                </div>
            </div>

            <div class="section-title">Paramètres vitaux</div>
            <div class="form-grid-4">
                <div class="form-group">
                    <label for="tension">Tension</label>
                    <input type="text" id="tension" name="tension" maxlength="20" placeholder="ex: 12/8" />
                </div>

                <div class="form-group">
                    <label for="temperature">Température (°C)</label>
                    <input type="number" step="0.1" id="temperature" name="temperature" placeholder="ex: 37.2" />
                </div>

                <div class="form-group">
                    <label for="poids">Poids (kg)</label>
                    <input type="number" step="0.01" id="poids" name="poids" placeholder="ex: 68.50" />
                </div>

                <div class="form-group">
                    <label for="battementCoeur">Battement cœur (bpm)</label>
                    <input type="number" id="battementCoeur" name="battementCoeur" placeholder="ex: 72" />
                </div>
            </div>

            <div class="section-title">Motif &amp; diagnostique</div>
            <div class="form-grid">
                <div class="form-group full-width">
                    <label for="motif">Motif</label>
                    <input type="text" id="motif" name="motif" maxlength="255" placeholder="Motif de la consultation..." required />
                </div>

                <div class="form-group full-width">
                    <label for="diagnostique">Diagnostique</label>
                    <textarea id="diagnostique" name="diagnostique" placeholder="Diagnostique médical..."></textarea>
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-save">Enregistrer la consultation</button>
                <a href="${pageContext.request.contextPath}/patients" class="btn-cancel">Annuler</a>
            </div>
        </form>
    </div>
</div>
</body>
</html>