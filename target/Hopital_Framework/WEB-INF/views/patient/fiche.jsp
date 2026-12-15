<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="app.model.Patient" %>
<%@ page import="app.model.Consultation" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    String qrcodeBaseUrl = (String) request.getAttribute("qrcode");
    @SuppressWarnings("unchecked")
    List<Consultation> consultations = (List<Consultation>) request.getAttribute("consultations");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche Patient<%= (patient != null) ? " - " + patient.getNom() + " " + patient.getPrenom() : "" %></title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fonce: #059669;
            --vert-fond: #ecfdf5;
            --rouge-alerte: #ef4444;
            --rouge-fonce: #dc2626;
            --rouge-fond: #fef2f2;
            --blanc: #ffffff;
            --texte-fonce: #1e293b;
            --texte-gris: #64748b;
            --bordure: #e2e8f0;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background-color: var(--bleu-clair);
            color: var(--texte-fonce);
            min-height: 100vh;
            padding: 24px 16px;
        }

        .container {
            max-width: 1120px;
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
            flex-shrink: 0;
        }

        .title-group h2 {
            font-size: 1.35rem;
            color: var(--bleu-fonce);
        }

        .subtitle {
            font-size: 0.86rem;
            color: var(--texte-gris);
            margin-top: 2px;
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
            cursor: pointer;
            border: none;
            transition: all 0.2s ease;
        }

        .btn-back {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            border: 1px solid #bae6fd;
        }

        .btn-back:hover {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .btn-edit {
            background-color: var(--vert-medical);
            color: var(--blanc);
        }

        .btn-edit:hover {
            background-color: var(--vert-fonce);
        }

        .btn-print {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
        }

        .btn-print:hover {
            background-color: var(--bleu-principal);
        }

        .btn-delete {
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border: 1px solid #fecaca;
        }

        .btn-delete:hover {
            background-color: var(--rouge-alerte);
            color: var(--blanc);
        }

        .fiche-grid {
            display: grid;
            grid-template-columns: 1.85fr 1fr;
            gap: 20px;
            align-items: start;
        }

        @media (max-width: 860px) {
            .fiche-grid {
                grid-template-columns: 1fr;
            }
        }

        .card {
            background-color: var(--blanc);
            border-radius: 14px;
            box-shadow: 0 8px 24px rgba(2, 132, 199, 0.08);
            overflow: hidden;
            margin-bottom: 20px;
        }

        .card:last-child {
            margin-bottom: 0;
        }

        .card-header {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
            padding: 13px 18px;
            font-size: 0.9rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 10px;
        }

        .card-body {
            padding: 8px 18px 14px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 12px 6px;
            border-bottom: 1px solid var(--bordure);
            font-size: 0.93rem;
            vertical-align: middle;
        }

        tr:last-child td {
            border-bottom: none;
        }

        td.label {
            width: 38%;
            font-weight: 600;
            color: var(--texte-gris);
        }

        .history-table th {
            text-align: left;
            padding: 10px 8px;
            border-bottom: 2px solid var(--bordure);
            font-size: 0.8rem;
            text-transform: uppercase;
            color: var(--texte-gris);
        }

        .history-table td {
            padding: 11px 8px;
            font-size: 0.89rem;
            vertical-align: top;
        }

        .history-table tbody tr:hover {
            background-color: #f8fafc;
        }

        .badge-id {
            font-weight: 700;
            color: var(--bleu-fonce);
            background-color: var(--bleu-clair);
            padding: 3px 7px;
            border-radius: 6px;
            font-size: 0.82rem;
            white-space: nowrap;
        }

        .mini-link {
            display: inline-block;
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 0.8rem;
            font-weight: 600;
            text-decoration: none;
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            margin-right: 4px;
        }

        .mini-link:hover {
            background-color: var(--bleu-principal);
            color: var(--blanc);
        }

        .mini-link-ord {
            background-color: var(--vert-fond);
            color: #047857;
        }

        .mini-link-ord:hover {
            background-color: var(--vert-medical);
            color: var(--blanc);
        }

        .matricule-code {
            font-weight: 700;
            color: var(--bleu-fonce);
            background-color: var(--bleu-clair);
            padding: 4px 8px;
            border-radius: 6px;
            font-size: 0.85rem;
        }

        .blood-tag {
            display: inline-block;
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border: 1px solid #fecaca;
            padding: 3px 9px;
            border-radius: 6px;
            font-size: 0.84rem;
            font-weight: 700;
        }

        .imc-badge {
            display: inline-block;
            background-color: var(--vert-fond);
            color: #047857;
            border: 1px solid #a7f3d0;
            padding: 3px 9px;
            border-radius: 6px;
            font-size: 0.84rem;
            font-weight: 700;
        }

        .qr-content {
            padding: 20px;
            text-align: center;
        }

        .qr-frame {
            display: inline-block;
            padding: 12px;
            border-radius: 12px;
            background-color: var(--bleu-clair);
            border: 1px solid #bae6fd;
            margin-bottom: 14px;
        }

        .qr-frame img {
            display: block;
            width: 210px;
            height: 210px;
            border-radius: 8px;
            background-color: var(--blanc);
            padding: 6px;
        }

        .qr-unavailable {
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border: 1px solid #fecaca;
            border-radius: 8px;
            padding: 14px 12px;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 12px;
        }

        .qr-meta {
            background-color: #f8fafc;
            border: 1px solid var(--bordure);
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 0.84rem;
            color: var(--texte-gris);
            word-break: break-all;
        }

        .qr-meta strong {
            color: var(--texte-fonce);
        }

        .qr-meta a {
            color: var(--bleu-fonce);
            text-decoration: none;
            font-weight: 600;
        }

        .qr-meta a:hover {
            text-decoration: underline;
        }

        .alert-empty {
            background-color: var(--blanc);
            border-left: 4px solid var(--rouge-alerte);
            color: #b91c1c;
            padding: 16px 20px;
            border-radius: 10px;
            font-weight: 600;
            box-shadow: 0 6px 20px rgba(2, 132, 199, 0.07);
        }

        @media print {
            body {
                background-color: var(--blanc);
                padding: 0;
            }
            .nav-actions, .mini-link {
                display: none;
            }
            .card, .header-bar {
                box-shadow: none;
            }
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
            <div>
                <h2>Fiche Patient</h2>
                <% if (patient != null) { %>
                    <div class="subtitle">
                        Dossier #<%= patient.getId() %> - <strong><%= patient.getNom() %></strong> <%= patient.getPrenom() %>
                    </div>
                <% } %>
            </div>
        </div>

        <div class="nav-actions">
            <a href="<%= ctx %>/patients" class="btn btn-back">← Liste des patients</a>
            <% if (patient != null) { %>
                <a href="<%= ctx %>/consultations/nouveau" class="btn btn-edit">+ Nouvelle consultation</a>
                <a href="<%= ctx %>/patients/editer?id=<%= patient.getId() %>" class="btn btn-edit">Modifier</a>
                <button type="button" class="btn btn-print" onclick="window.print()">Imprimer</button>
                <form action="<%= ctx %>/patients/supprimer" method="post" style="display:inline;"
                      onsubmit="return confirm('Confirmer la suppression de ce patient et de son QR Code ?');">
                    <input type="hidden" name="id" value="<%= patient.getId() %>">
                    <button type="submit" class="btn btn-delete">Supprimer</button>
                </form>
            <% } %>
        </div>
    </div>

    <% if (patient == null) { %>
        <div class="alert-empty">
            Aucun patient trouvé pour cet identifiant.
        </div>
    <% } else {
        Double poids = patient.getPoids_kg();
        Double taille = patient.getTaille_cm();
        String imcText = "Non calculable";
        if (poids != null && taille != null && taille > 0) {
            double tailleMetres = taille / 100.0;
            double imc = poids / (tailleMetres * tailleMetres);
            imcText = String.format(java.util.Locale.FRANCE, "%.1f kg/m²", imc);
        }

        String qrcodeImgUrl = qrcodeBaseUrl + "/patients/" + patient.getId() + "/qrcode/" + patient.getId() + "-qrcode.jpg";
        String lien = "http://127.0.0.1:8077/patients/" + patient.getId();
    %>
        <div class="fiche-grid">
            <div>
                <div class="card">
                    <div class="card-header">Identité &amp; Coordonnées</div>
                    <div class="card-body">
                        <table>
                            <tr>
                                <td class="label">Matricule</td>
                                <td><span class="matricule-code"><%= patient.getMatricule() != null ? patient.getMatricule() : "-" %></span></td>
                            </tr>
                            <tr>
                                <td class="label">Nom &amp; Prénom</td>
                                <td><strong><%= patient.getNom() != null ? patient.getNom() : "-" %></strong> <%= patient.getPrenom() != null ? patient.getPrenom() : "" %></td>
                            </tr>
                            <tr>
                                <td class="label">CIN</td>
                                <td><%= patient.getCin() != null ? patient.getCin() : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Date de naissance</td>
                                <td><%= patient.getDate_naissance() != null ? patient.getDate_naissance() : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Adresse</td>
                                <td><%= patient.getAdresse() != null ? patient.getAdresse() : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Email</td>
                                <td><%= patient.getEmail() != null ? patient.getEmail() : "-" %></td>
                            </tr>
                        </table>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">Situation Médicale &amp; Constantes</div>
                    <div class="card-body">
                        <table>
                            <tr>
                                <td class="label">Groupe sanguin</td>
                                <td><span class="blood-tag"><%= patient.getGroupeSanguin() != null ? patient.getGroupeSanguin() : "-" %></span></td>
                            </tr>
                            <tr>
                                <td class="label">Situation médicale</td>
                                <td><%= patient.getSituationMedicale() != null ? patient.getSituationMedicale() : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Poids</td>
                                <td><%= poids != null ? poids + " kg" : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Taille</td>
                                <td><%= taille != null ? taille + " cm" : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">IMC estimé</td>
                                <td><span class="imc-badge"><%= imcText %></span></td>
                            </tr>
                        </table>
                    </div>
                </div>

                <div class="card">
                    <div class="card-header">
                        <span>Historique des Consultations</span>
                        <span><%= (consultations != null) ? consultations.size() : 0 %></span>
                    </div>
                    <div class="card-body">
                        <% if (consultations == null || consultations.isEmpty()) { %>
                            <p style="color: var(--texte-gris); padding: 10px 4px; font-size: 0.9rem;">
                                Aucune consultation enregistrée pour ce patient.
                            </p>
                        <% } else { %>
                            <div style="overflow-x: auto;">
                                <table class="history-table">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Date &amp; heure</th>
                                            <th>Motif &amp; Diagnostique</th>
                                            <th>Médecin / Établissement</th>
                                            <th>Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <% for (Consultation cItem : consultations) { %>
                                            <tr>
                                                <td><span class="badge-id">#<%= cItem.getId() %></span></td>
                                                <td><%= cItem.getDateHeure() != null ? cItem.getDateHeure() : "-" %></td>
                                                <td>
                                                    <strong><%= cItem.getMotif() != null ? cItem.getMotif() : "-" %></strong>
                                                    <% if (cItem.getDiagnostique() != null && !cItem.getDiagnostique().trim().isEmpty()) { %>
                                                        <div style="color: var(--texte-gris); font-size: 0.84rem; margin-top: 3px;">
                                                            Diag. : <%= cItem.getDiagnostique() %>
                                                        </div>
                                                    <% } %>
                                                </td>
                                                <td>
                                                    <% if (cItem.getMedecin() != null) { %>
                                                        <div>Dr <%= cItem.getMedecin().getNom() %> <%= cItem.getMedecin().getPrenom() %></div>
                                                    <% } %>
                                                    <% if (cItem.getEtablissement() != null) { %>
                                                        <div style="color: var(--texte-gris); font-size: 0.83rem;"><%= cItem.getEtablissement().getNom() %></div>
                                                    <% } %>
                                                </td>
                                                <td style="white-space: nowrap;">
                                                    <a href="<%= ctx %>/consultations/fiche?id=<%= cItem.getId() %>" class="mini-link">Fiche</a>
                                                    <% if (cItem.getOrdonnance() != null) { %>
                                                        <a href="<%= ctx %>/ordonnances/fiche?id=<%= cItem.getOrdonnance().getId() %>" class="mini-link mini-link-ord">Ordonnance</a>
                                                    <% } else { %>
                                                        <a href="<%= ctx %>/ordonnances/nouveau?consultationId=<%= cItem.getId() %>" class="mini-link mini-link-ord">+ Ord.</a>
                                                    <% } %>
                                                </td>
                                            </tr>
                                        <% } %>
                                    </tbody>
                                </table>
                            </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-header">QR Code Patient</div>
                <div class="qr-content">
                    <div class="qr-frame">
                        <img src="<%= qrcodeImgUrl %>"
                            alt="QR Code du patient #<%= patient.getId() %>"
                            onerror="this.parentNode.style.display='none'; document.getElementById('qr-erreur').style.display='block';">
                    </div>

                    <div id="qr-erreur" class="qr-unavailable" style="display:none;">
                        QR Code indisponible pour ce patient.
                    </div>

                    <div class="qr-meta">
                        <strong>Lien :</strong>
                        <a href="<%= lien %>" target="_blank"><%= lien %></a>
                    </div>
                </div>
            </div>
        </div>
    <% } %>
</div>
</body>
</html>