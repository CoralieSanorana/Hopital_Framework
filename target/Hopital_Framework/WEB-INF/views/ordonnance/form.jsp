<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie Ordonnance - Hôpital</title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fonce: #059669;
            --vert-fond: #ecfdf5;
            --rouge-alerte: #ef4444;
            --rouge-fond: #fef2f2;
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
            max-width: 980px;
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

        .alert-success {
            background-color: var(--vert-fond);
            color: #047857;
            border-left: 4px solid var(--vert-medical);
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 0.92rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            margin-bottom: 18px;
        }

        label {
            font-size: 0.88rem;
            font-weight: 600;
            margin-bottom: 6px;
            color: var(--texte-fonce);
        }

        input[type="text"],
        input[type="number"],
        select,
        textarea {
            width: 100%;
            padding: 10px 12px;
            border: 1.5px solid var(--bordure);
            border-radius: 8px;
            font-size: 0.93rem;
            background-color: #f8fafc;
            color: var(--texte-fonce);
        }

        textarea {
            resize: vertical;
            min-height: 85px;
        }

        .ligne-medicament {
            display: grid;
            grid-template-columns: 2.2fr 1.6fr 0.9fr 1.1fr auto;
            gap: 12px;
            align-items: end;
            background-color: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 10px;
            padding: 14px;
            margin-bottom: 12px;
        }

        .ligne-medicament .form-group {
            margin-bottom: 0;
        }

        .btn-add-row {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            border: 1px solid #bae6fd;
            padding: 9px 15px;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            cursor: pointer;
            margin-bottom: 20px;
        }

        .btn-add-row:hover {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .btn-remove {
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 10px 12px;
            border-radius: 8px;
            font-weight: 700;
            cursor: pointer;
        }

        .form-actions {
            margin-top: 22px;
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
            .ligne-medicament { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />
<div class="container">
    <div class="card">
        <div class="card-header">
            <h2>Nouvelle ordonnance médicale</h2>
            <a href="${pageContext.request.contextPath}/consultations/nouveau" class="btn-cancel">← Nouvelle consultation</a>
        </div>

        <form action="${pageContext.request.contextPath}/ordonnances/enregistrer" method="post">
            <c:if test="${not empty message}">
                <div class="alert-success">${message}</div>
            </c:if>

            <div class="form-group">
                <label for="consultationId">Consultation associée</label>
                <select id="consultationId" name="consultationId" required>
                    <option value="">-- Sélectionner une consultation --</option>
                    <c:forEach var="cItem" items="${consultations}">
                        <option value="${cItem.id}" ${cItem.id == consultationSelectionneeId ? 'selected' : ''}>
                            Consultation #${cItem.id} - ${cItem.motif} (${cItem.dateHeure})
                        </option>
                    </c:forEach>
                </select>
            </div>

            <div id="lignes-container">
                <div class="ligne-medicament">
                    <div class="form-group">
                        <label>Médicament</label>
                        <select name="medicamentId" required>
                            <option value="">-- Choisir un médicament --</option>
                            <c:forEach var="m" items="${medicaments}">
                                <option value="${m.id}">${m.nom}</option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Fréquence de prise</label>
                        <input type="text" name="frequence" maxlength="100" placeholder="ex: 3 fois / jour" required />
                    </div>

                    <div class="form-group">
                        <label>Durée</label>
                        <input type="number" min="1" name="duree" placeholder="ex: 5" required />
                    </div>

                    <div class="form-group">
                        <label>Unité durée</label>
                        <select name="uniteDuree" required>
                            <option value="jours">jours</option>
                            <option value="semaines">semaines</option>
                            <option value="mois">mois</option>
                        </select>
                    </div>

                    <button type="button" class="btn-remove" onclick="supprimerLigne(this)" title="Supprimer la ligne">✕</button>
                </div>
            </div>

            <button type="button" class="btn-add-row" onclick="ajouterLigne()">+ Ajouter un médicament</button>

            <div class="form-group">
                <label for="remarques">Remarques / Consignes</label>
                <textarea id="remarques" name="remarques" placeholder="Consignes particulières, précautions, remarques médicales..."></textarea>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn-save">Enregistrer l'ordonnance</button>
                <a href="${pageContext.request.contextPath}/patients" class="btn-cancel">Terminer</a>
            </div>
        </form>
    </div>
</div>

<script>
    function ajouterLigne() {
        const container = document.getElementById('lignes-container');
        const premiereLigne = container.querySelector('.ligne-medicament');
        const nouvelleLigne = premiereLigne.cloneNode(true);

        nouvelleLigne.querySelectorAll('input').forEach(input => input.value = '');
        nouvelleLigne.querySelectorAll('select').forEach(select => select.selectedIndex = 0);

        container.appendChild(nouvelleLigne);
    }

    function supprimerLigne(btn) {
        const container = document.getElementById('lignes-container');
        const lignes = container.querySelectorAll('.ligne-medicament');
        if (lignes.length > 1) {
            btn.closest('.ligne-medicament').remove();
        }
    }
</script>
</body>
</html>