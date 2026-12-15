<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="app.model.Ordonnance" %>
<%@ page import="app.model.DetailOrdonnance" %>
<%
    Ordonnance ordonnance = (Ordonnance) request.getAttribute("ordonnance");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche Ordonnance<%= (ordonnance != null) ? " #" + ordonnance.getId() : "" %></title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --rouge-alerte: #ef4444;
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
            max-width: 1000px;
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
        }

        .btn-back {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            border: 1px solid #bae6fd;
        }

        .btn-print {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
        }

        .card {
            background-color: var(--blanc);
            border-radius: 14px;
            box-shadow: 0 8px 24px rgba(2, 132, 199, 0.08);
            overflow: hidden;
            margin-bottom: 20px;
        }

        .card-header {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
            padding: 13px 18px;
            font-size: 0.88rem;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.04em;
        }

        .card-body {
            padding: 12px 18px 16px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            text-align: left;
            padding: 11px 8px;
            border-bottom: 2px solid var(--bordure);
            font-size: 0.82rem;
            text-transform: uppercase;
            color: var(--texte-gris);
        }

        td {
            padding: 11px 8px;
            border-bottom: 1px solid var(--bordure);
            font-size: 0.92rem;
            vertical-align: top;
        }

        tr:last-child td { border-bottom: none; }

        td.label {
            width: 30%;
            font-weight: 600;
            color: var(--texte-gris);
        }

        .alert-empty {
            background-color: var(--blanc);
            border-left: 4px solid var(--rouge-alerte);
            color: #b91c1c;
            padding: 16px 20px;
            border-radius: 10px;
            font-weight: 600;
        }

        @media print {
            body { background-color: var(--blanc); padding: 0; }
            .nav-actions { display: none; }
            .card, .header-bar { box-shadow: none; }
        }
    </style>
</head>
<body>
<jsp:include page="/WEB-INF/views/common/navbar.jsp" />
<div class="container">
    <div class="header-bar">
        <div>
            <h2 style="color: var(--bleu-fonce);">Fiche Ordonnance</h2>
            <% if (ordonnance != null) { %>
                <div class="subtitle">
                    Ordonnance #<%= ordonnance.getId() %> — <%= ordonnance.getDateHeure() != null ? ordonnance.getDateHeure() : "-" %>
                </div>
            <% } %>
        </div>

        <div class="nav-actions">
            <a href="<%= ctx %>/ordonnances" class="btn btn-back">← Liste des ordonnances</a>
            <% if (ordonnance != null) { %>
                <button type="button" class="btn btn-print" onclick="window.print()">Imprimer</button>
            <% } %>
        </div>
    </div>

    <% if (ordonnance == null) { %>
        <div class="alert-empty">Aucune ordonnance trouvée pour cet identifiant.</div>
    <% } else { %>
        <div class="card">
            <div class="card-header">Informations générales</div>
            <div class="card-body">
                <table>
                    <tr>
                        <td class="label">Date &amp; heure</td>
                        <td><%= ordonnance.getDateHeure() != null ? ordonnance.getDateHeure() : "-" %></td>
                    </tr>
                    <tr>
                        <td class="label">Consultation</td>
                        <td>
                            <% if (ordonnance.getConsultation() != null) { %>
                                Consultation #<%= ordonnance.getConsultation().getId() %> — <%= ordonnance.getConsultation().getMotif() %>
                            <% } else { %>-<% } %>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Patient</td>
                        <td>
                            <% if (ordonnance.getConsultation() != null && ordonnance.getConsultation().getPatient() != null) { %>
                                <strong><%= ordonnance.getConsultation().getPatient().getNom() %></strong>
                                <%= ordonnance.getConsultation().getPatient().getPrenom() %>
                            <% } else { %>-<% } %>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Médecin</td>
                        <td>
                            <% if (ordonnance.getConsultation() != null && ordonnance.getConsultation().getMedecin() != null) { %>
                                Dr <%= ordonnance.getConsultation().getMedecin().getNom() %>
                                <%= ordonnance.getConsultation().getMedecin().getPrenom() %>
                            <% } else { %>-<% } %>
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Remarques / Consignes</td>
                        <td><%= ordonnance.getRemarques() != null ? ordonnance.getRemarques() : "-" %></td>
                    </tr>
                </table>
            </div>
        </div>

        <div class="card">
            <div class="card-header">Médicaments prescrits</div>
            <div class="card-body">
                <table>
                    <thead>
                        <tr>
                            <th>Médicament</th>
                            <th>Fréquence</th>
                            <th>Durée</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (ordonnance.getDetails() == null || ordonnance.getDetails().isEmpty()) { %>
                            <tr>
                                <td colspan="3" style="color: var(--texte-gris);">Aucun médicament associé.</td>
                            </tr>
                        <% } else {
                            for (DetailOrdonnance d : ordonnance.getDetails()) { %>
                                <tr>
                                    <td><strong><%= d.getMedicament() != null ? d.getMedicament().getNom() : "-" %></strong></td>
                                    <td><%= d.getFrequence() != null ? d.getFrequence() : "-" %></td>
                                    <td><%= d.getDuree() != null ? d.getDuree() : "-" %> <%= d.getUniteDuree() != null ? d.getUniteDuree() : "" %></td>
                                </tr>
                        <%  }
                        } %>
                    </tbody>
                </table>
            </div>
        </div>
    <% } %>
</div>
</body>
</html>