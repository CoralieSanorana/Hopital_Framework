<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Saisie Patient - Hôpital</title>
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
            max-width: 720px;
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
            padding: 22px 28px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .icon-box {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background-color: var(--bleu-clair);
            color: var(--vert-medical);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #bae6fd;
        }

        .card-header h2 {
            font-size: 1.35rem;
            color: var(--bleu-fonce);
        }

        form {
            padding: 28px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px 20px;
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
            margin-bottom: 7px;
            color: var(--texte-fonce);
        }

        input[type="text"],
        input[type="date"],
        input[type="number"],
        select,
        textarea {
            width: 100%;
            padding: 11px 13px;
            border: 1.5px solid var(--bordure);
            border-radius: 8px;
            font-size: 0.96rem;
            background-color: #f8fafc;
            color: var(--texte-fonce);
            transition: all 0.2s ease;
        }

        textarea {
            resize: vertical;
            min-height: 120px;
        }

        input:focus,
        select:focus,
        textarea:focus {
            outline: none;
            border-color: var(--bleu-principal);
            background-color: var(--blanc);
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .form-actions {
            margin-top: 26px;
            padding-top: 20px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 12px;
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
            transition: background-color 0.2s ease;
        }

        .btn-save:hover { background-color: var(--vert-fonce); }

        .btn-cancel {
            background-color: var(--blanc);
            color: var(--texte-gris);
            border: 1px solid var(--bordure);
            padding: 11px 18px;
            border-radius: 8px;
            font-size: 0.95rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .btn-cancel:hover {
            color: var(--texte-fonce);
            border-color: #94a3b8;
        }

        @media (max-width: 600px) {
            .form-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />
    <div class="container">
        <div class="card">
            <div class="card-header">
                <div class="icon-box">
                    <svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor">
                        <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
                    </svg>
                </div>
                <h2>${mode == 'edit' ? 'Modifier un patient' : 'Nouveau patient'}</h2>
            </div>

            <form action="${pageContext.request.contextPath}/patients/enregistrer" method="post">
                <c:if test="${patient.id > 0}">
                    <input type="hidden" name="id" value="${patient.id}" />
                </c:if>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="matricule">Matricule</label>
                        <input type="text" id="matricule" name="matricule" placeholder="ex: PAT-005" value="${patient.matricule}" required />
                    </div>
                    <div class="form-group">
                        <label for="cin">CIN</label>
                        <input type="text" id="cin" name="cin" placeholder="ex: 104938294720" value="${patient.cin}" required />
                    </div>

                    <div class="form-group">
                        <label for="nom">Nom</label>
                        <input type="text" id="nom" name="nom" placeholder="ex: Rabe" value="${patient.nom}" required />
                    </div>
                    <div class="form-group">
                        <label for="prenom">Prénom</label>
                        <input type="text" id="prenom" name="prenom" placeholder="ex: Randria" value="${patient.prenom}" required />
                    </div>

                    <div class="form-group">
                        <label for="date_naissanceStr">Date de naissance</label>
                        <input type="date" id="date_naissanceStr" name="date_naissanceStr" value="${patient.date_naissance}" required />
                    </div>
                    <div class="form-group">
                        <label for="sexe">Sexe</label>
                        <select id="sexe" name="sexe" required>
                            <option value="M" ${patient.sexe == 'M' ? 'selected' : ''}>Masculin</option>
                            <option value="F" ${patient.sexe == 'F' ? 'selected' : ''}>Féminin</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label for="adresse">Adresse</label>
                        <input type="text" id="adresse" name="adresse" placeholder="ex: Antananarivo" value="${patient.adresse}" required />
                    </div>
                    <div class="form-group">
                        <label for="email">Email</label>
                        <input type="text" id="email" name="email" placeholder="ex: example@gmail.com" value="${patient.email}" required />
                    </div>

                    <div class="form-group">
                        <label for="poids_kg">Poids en kg</label>
                        <input type="number" id="poids_kg" name="poids_kg" min="0" placeholder="ex: 50.5 kg" value="${patient.poids_kg}" required />
                    </div>
                    <div class="form-group">
                        <label for="taille_cm">Taille en cm</label>
                        <input type="number" id="taille_cm" name="taille_cm" min="0" placeholder="ex: 175 cm" value="${patient.taille_cm}" required />
                    </div>

                    <div class="form-group">
                        <label for="telephone">Telephone</label>
                        <input type="text" id="telephone" name="telephone" placeholder="ex: 0345795042" value="${patient.telephone}" required />
                    </div>
                    <div class="form-group">
                        <label for="groupeSanguin">Groupe sanguin</label>
                        <input type="text" id="groupeSanguin" name="groupeSanguin" value="${patient.groupeSanguin}" placeholder="ex: O+, A-" required />
                    </div>

                    <div class="form-group full-width">
                        <label for="situationMedicale">Situation médicale</label>
                        <textarea id="situationMedicale" name="situationMedicale" rows="5" required>${patient.situationMedicale}</textarea>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn-save">Enregistrer</button>
                    <a href="${pageContext.request.contextPath}/patients" class="btn-cancel">Annuler</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>