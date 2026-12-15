<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Consultations - Hôpital</title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fonce: #059669;
            --vert-fond: #ecfdf5;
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
            max-width: 1160px;
            margin: 0 auto;
        }

        .header-bar {
            background-color: var(--blanc);
            border-radius: 14px;
            padding: 20px 24px;
            box-shadow: 0 6px 20px rgba(2, 132, 199, 0.07);
            border-top: 5px solid var(--bleu-principal);
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            align-items: center;
            gap: 16px;
            margin-bottom: 20px;
        }

        .title-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .logo-box {
            width: 42px;
            height: 42px;
            border-radius: 10px;
            background-color: var(--bleu-clair);
            color: var(--vert-medical);
            border: 1px solid #bae6fd;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .title-group h2 {
            font-size: 1.35rem;
            color: var(--bleu-fonce);
        }

        .nav-actions {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 9px 15px;
            border-radius: 8px;
            font-size: 0.9rem;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s ease;
        }

        .btn-add {
            background-color: var(--vert-medical);
            color: var(--blanc);
        }

        .btn-add:hover { background-color: var(--vert-fonce); }

        .btn-secondary {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            border: 1px solid #bae6fd;
        }

        .btn-secondary:hover {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .alert-success {
            background-color: var(--vert-fond);
            color: #047857;
            border-left: 4px solid var(--vert-medical);
            padding: 13px 16px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-weight: 600;
            font-size: 0.92rem;
        }

        .table-card {
            background-color: var(--blanc);
            border-radius: 14px;
            box-shadow: 0 8px 24px rgba(2, 132, 199, 0.08);
            overflow: hidden;
        }

        .table-responsive {
            width: 100%;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        thead {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
        }

        th {
            padding: 14px 16px;
            font-size: 0.84rem;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            font-weight: 600;
            white-space: nowrap;
        }

        td {
            padding: 14px 16px;
            border-bottom: 1px solid var(--bordure);
            font-size: 0.92rem;
            vertical-align: middle;
        }

        tbody tr:hover { background-color: #f8fafc; }
        tbody tr:last-child td { border-bottom: none; }

        .badge-id {
            font-weight: 700;
            color: var(--bleu-fonce);
            background-color: var(--bleu-clair);
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 0.84rem;
        }

        .action-links {
            display: flex;
            align-items: center;
            gap: 8px;
            flex-wrap: wrap;
        }

        .link-action {
            padding: 5px 10px;
            border-radius: 6px;
            font-size: 0.84rem;
            font-weight: 600;
            text-decoration: none;
        }

        .link-fiche {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
        }

        .link-fiche:hover {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .link-ord {
            background-color: var(--vert-fond);
            color: #047857;
        }

        .link-ord:hover {
            background-color: var(--vert-medical);
            color: var(--blanc);
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />
<div class="container">
    <div class="header-bar">
        <div class="title-group">
            <div class="logo-box">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
                </svg>
            </div>
            <h2>Liste des Consultations</h2>
        </div>

        <div class="nav-actions">
            <a href="${pageContext.request.contextPath}/ordonnances" class="btn btn-secondary">Ordonnances</a>
            <a href="${pageContext.request.contextPath}/consultations/nouveau" class="btn btn-add">+ Nouvelle consultation</a>
        </div>
    </div>

    <c:if test="${not empty message}">
        <div class="alert-success">${message}</div>
    </c:if>

    <div class="table-card">
        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Date &amp; heure</th>
                        <th>Patient</th>
                        <th>Médecin</th>
                        <th>Établissement</th>
                        <th>Motif</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="cItem" items="${consultations}">
                        <tr>
                            <td><span class="badge-id">#${cItem.id}</span></td>
                            <td>${cItem.dateHeure}</td>
                            <td>
                                <c:if test="${not empty cItem.patient}">
                                    <strong>${cItem.patient.nom}</strong> ${cItem.patient.prenom}
                                </c:if>
                            </td>
                            <td>
                                <c:if test="${not empty cItem.medecin}">
                                    Dr ${cItem.medecin.nom} ${cItem.medecin.prenom}
                                </c:if>
                            </td>
                            <td>
                                <c:if test="${not empty cItem.etablissement}">
                                    ${cItem.etablissement.nom}
                                </c:if>
                            </td>
                            <td>${cItem.motif}</td>
                            <td>
                                <div class="action-links">
                                    <a href="${pageContext.request.contextPath}/consultations/fiche?id=${cItem.id}" class="link-action link-fiche">Fiche</a>
                                    <a href="${pageContext.request.contextPath}/ordonnances/nouveau?consultationId=${cItem.id}" class="link-action link-ord">Ordonnance</a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>