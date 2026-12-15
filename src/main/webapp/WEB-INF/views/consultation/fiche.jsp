<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="app.model.Consultation" %>
<%@ page import="app.model.Parametre" %>
<%@ page import="app.model.Ordonnance" %>
<%
    Consultation consultation = (Consultation) request.getAttribute("consultation");
    Parametre param = (consultation != null) ? consultation.getParametre() : null;
    Ordonnance ord = (consultation != null) ? consultation.getOrdonnance() : null;
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fiche Consultation<%= (consultation != null) ? " #" + consultation.getId() : "" %></title>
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
            max-width: 1040px;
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
        }

        .btn-back {
            background-color: var(--bleu-clair);
            color: var(--bleu-fonce);
            border: 1px solid #bae6fd;
        }

        .btn-ord {
            background-color: var(--vert-medical);
            color: var(--blanc);
        }

        .btn-ord:hover { background-color: var(--vert-fonce); }

        .btn-print {
            background-color: var(--bleu-fonce);
            color: var(--blanc);
        }

        .grid-2 {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 20px;
            align-items: start;
        }

        @media (max-width: 820px) {
            .grid-2 { grid-template-columns: 1fr; }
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
            padding: 10px 18px 16px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        td {
            padding: 11px 6px;
            border-bottom: 1px solid var(--bordure);
            font-size: 0.92rem;
            vertical-align: top;
        }

        tr:last-child td { border-bottom: none; }

        td.label {
            width: 36%;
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

        .empty-note {
            color: var(--texte-gris);
            font-size: 0.9rem;
            padding: 8px 0;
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
        <div class="title-group">
            <h2>Fiche Consultation</h2>
            <% if (consultation != null) { %>
                <div class="subtitle">
                    Consultation #<%= consultation.getId() %> — <%= consultation.getDateHeure() != null ? consultation.getDateHeure() : "-" %>
                </div>
            <% } %>
        </div>

        <div class="nav-actions">
            <a href="<%= ctx %>/consultations" class="btn btn-back">← Liste des consultations</a>
            <% if (consultation != null) { %>
                <% if (ord != null) { %>
                    <a href="<%= ctx %>/ordonnances/fiche?id=<%= ord.getId() %>" class="btn btn-ord">Voir l'ordonnance #<%= ord.getId() %></a>
                <% } else { %>
                    <a href="<%= ctx %>/ordonnances/nouveau?consultationId=<%= consultation.getId() %>" class="btn btn-ord">+ Créer ordonnance</a>
                <% } %>
                <button type="button" class="btn btn-print" onclick="window.print()">Imprimer</button>
            <% } %>
        </div>
    </div>

    <% if (consultation == null) { %>
        <div class="alert-empty">Aucune consultation trouvée pour cet identifiant.</div>
    <% } else { %>
        <div class="grid-2">
            <div class="card">
                <div class="card-header">Informations de la consultation</div>
                <div class="card-body">
                    <table>
                        <tr>
                            <td class="label">Date &amp; heure</td>
                            <td><%= consultation.getDateHeure() != null ? consultation.getDateHeure() : "-" %></td>
                        </tr>
                        <tr>
                            <td class="label">Patient</td>
                            <td>
                                <% if (consultation.getPatient() != null) { %>
                                    <strong><%= consultation.getPatient().getNom() %></strong> <%= consultation.getPatient().getPrenom() %>
                                    (<%= consultation.getPatient().getMatricule() %>)
                                <% } else { %>-<% } %>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Médecin</td>
                            <td>
                                <% if (consultation.getMedecin() != null) { %>
                                    Dr <%= consultation.getMedecin().getNom() %> <%= consultation.getMedecin().getPrenom() %>
                                    <% if (consultation.getMedecin().getSpecialite() != null) { %>
                                        — <%= consultation.getMedecin().getSpecialite() %>
                                    <% } %>
                                <% } else { %>-<% } %>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Établissement</td>
                            <td>
                                <%= consultation.getEtablissement() != null ? consultation.getEtablissement().getNom() : "-" %>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Motif</td>
                            <td><%= consultation.getMotif() != null ? consultation.getMotif() : "-" %></td>
                        </tr>
                        <tr>
                            <td class="label">Diagnostique</td>
                            <td><%= consultation.getDiagnostique() != null ? consultation.getDiagnostique() : "-" %></td>
                        </tr>
                    </table>
                </div>
            </div>

            <div class="card">
                <div class="card-header">Paramètres vitaux</div>
                <div class="card-body">
                    <% if (param == null) { %>
                        <p class="empty-note">Aucun paramètre vital enregistré pour cette consultation.</p>
                    <% } else { %>
                        <table>
                            <tr>
                                <td class="label">Tension</td>
                                <td><%= param.getTension() != null ? param.getTension() : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Température</td>
                                <td><%= param.getTemperature() != null ? param.getTemperature() + " °C" : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Poids</td>
                                <td><%= param.getPoids() != null ? param.getPoids() + " kg" : "-" %></td>
                            </tr>
                            <tr>
                                <td class="label">Battement cœur</td>
                                <td><%= param.getBattementCoeur() != null ? param.getBattementCoeur() + " bpm" : "-" %></td>
                            </tr>
                        </table>
                    <% } %>
                </div>
            </div>
        </div>
    <% } %>
</div>
</body>
</html>