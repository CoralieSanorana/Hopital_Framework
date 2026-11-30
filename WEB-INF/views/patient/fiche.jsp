<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche Patient - ${patient.nom}${patient.prenom}</title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fond: #ecfdf5;
            --rouge-alerte: #ef4444;
            --rouge-fonce: #dc2626;
            --rouge-fond: #fef2f2;
            --blanc: #ffffff;
            --texte-fonce: #1e293b;
            --texte-gris: #64748b;
            --bordure: #e2e8f0;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }

        body {
            background-color: var(--bleu-clair);
            color: var(--texte-fonce);
            min-height: 100vh;
            padding: 24px 16px;
        }

        .container {
            max-width: 900px;
            margin: 0 auto;
        }

        .top-bar {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            color: var(--bleu-fonce);
            font-weight: 700;
            font-size: 1.1rem;
        }

        .brand-badge {
            width: 34px;
            height: 34px;
            background-color: var(--blanc);
            color: var(--vert-medical);
            border: 1px solid #bae6fd;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .actions-top {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 9px 15px;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
            border: 1px solid transparent;
        }

        .btn-primary {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .btn-primary:hover { background-color: var(--bleu-fonce); }

        .btn-delete {
            background-color: var(--rouge-fonce);
            color: var(--blanc);
        }

        .btn-delete:hover {
            background-color: var(--rouge-fonce);
            color: var(--blanc);
        }

        .btn-outline {
            background-color: var(--blanc);
            color: var(--texte-fonce);
            border-color: #cbd5e1;
        }

        .btn-outline:hover {
            border-color: var(--bleu-principal);
            color: var(--bleu-fonce);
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
            border-bottom: 1px solid var(--bordure);
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
        }

        .card-header h2 {
            font-size: 1.4rem;
            color: var(--bleu-fonce);
        }

        .matricule-pill {
            background-color: var(--vert-fond);
            color: #047857;
            border: 1px solid #a7f3d0;
            padding: 6px 12px;
            border-radius: 999px;
            font-size: 0.85rem;
            font-weight: 700;
        }

        .fiche-body {
            padding: 28px;
            display: grid;
            grid-template-columns: 230px 1fr;
            gap: 28px;
        }

        .qr-panel {
            background-color: #f8fafc;
            border: 1px solid var(--bordure);
            border-radius: 12px;
            padding: 18px;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .qr-panel img {
            border-radius: 8px;
            background: var(--blanc);
            padding: 6px;
            border: 1px solid var(--bordure);
        }

        .qr-caption {
            margin-top: 10px;
            font-size: 0.8rem;
            color: var(--texte-gris);
            font-weight: 600;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 16px;
        }

        .info-item {
            background-color: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 10px;
            padding: 12px 14px;
        }

        .info-label {
            display: block;
            font-size: 0.78rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            color: var(--texte-gris);
            font-weight: 700;
            margin-bottom: 4px;
        }

        .info-value {
            font-size: 0.98rem;
            font-weight: 600;
            color: var(--texte-fonce);
        }

        .blood-badge {
            display: inline-block;
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 3px 10px;
            border-radius: 6px;
            font-weight: 700;
        }

        .medical-box {
            grid-column: 1 / -1;
            background-color: var(--bleu-clair);
            border-left: 4px solid var(--vert-medical);
            border-radius: 8px;
            padding: 16px 18px;
        }

        .medical-box .info-label {
            color: #047857;
            margin-bottom: 6px;
        }

        .medical-box p {
            line-height: 1.55;
            color: var(--texte-fonce);
            white-space: pre-line;
        }

        @media (max-width: 700px) {
            .fiche-body { grid-template-columns: 1fr; }
            .info-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="top-bar">
            <div class="brand">
                <span class="brand-badge">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="currentColor">
                        <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
                    </svg>
                </span>
                <span>Portail Hospitalier</span>
            </div>

            <div class="actions-top">
                <a href="${pageContext.request.contextPath}/patients/editer?id=${patient.id}" class="btn btn-primary">Modifier la fiche</a>
                <form action="${pageContext.request.contextPath}/patients/supprimer" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="${patient.id}" />
                    <button type="submit" class="btn btn-delete" onclick="return confirm('Supprimer ce patient ?');">Supprimer</button>
                </form>
                <a href="${pageContext.request.contextPath}/patients" class="btn btn-outline">Retour à la liste</a>
            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2>Fiche Médicale : ${patient.nom}${patient.prenom}</h2>
                <span class="matricule-pill">Matricule : ${patient.matricule}</span>
            </div>

            <div class="fiche-body">
                <div class="qr-panel">
                    <img src="${qrcode}/patients/${patient.id}/qrcode/${patient.id}-qrcode.jpg"
                         alt="QR Code ${patient.matricule}"
                         width="180" height="180">
                    <span class="qr-caption">Identification rapide (${patient.matricule})</span>
                </div>

                <div class="info-grid">
                    <div class="info-item">
                        <span class="info-label">Date de naissance</span>
                        <span class="info-value">${patient.dateNaissance}</span>
                    </div>

                    <div class="info-item">
                        <span class="info-label">Sexe</span>
                        <span class="info-value">${patient.sexe}</span>
                    </div>

                    <div class="info-item">
                        <span class="info-label">Téléphone</span>
                        <span class="info-value">${patient.telephone}</span>
                    </div>

                    <div class="info-item">
                        <span class="info-label">Groupe sanguin</span>
                        <span class="info-value"><span class="blood-badge">${patient.groupeSanguin}</span></span>
                    </div>

                    <div class="info-item" style="grid-column: 1 / -1;">
                        <span class="info-label">Date d'admission</span>
                        <span class="info-value">${patient.dateAdmission}</span>
                    </div>

                    <div class="medical-box">
                        <span class="info-label">Situation médicale</span>
                        <p>${patient.situationMedicale}</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>