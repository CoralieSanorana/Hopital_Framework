<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Connexion - Portail Médical</title>
    <style>
        :root {
            --bleu-principal: #0284c7;
            --bleu-fonce: #0369a1;
            --bleu-clair: #f0f9ff;
            --vert-medical: #10b981;
            --vert-fond: #ecfdf5;
            --rouge-alerte: #ef4444;
            --rouge-fond: #fef2f2;
            --blanc: #ffffff;
            --texte-fonce: #1e293b;
            --texte-gris: #64748b;
            --bordure: #cbd5e1;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        body {
            background: linear-gradient(135deg, var(--bleu-clair) 0%, #e0f2fe 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
            color: var(--texte-fonce);
        }

        .login-card {
            background-color: var(--blanc);
            width: 100%;
            max-width: 420px;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(2, 132, 199, 0.12);
            overflow: hidden;
            border-top: 6px solid var(--bleu-principal);
        }

        .header {
            text-align: center;
            padding: 32px 24px 16px;
        }

        .logo-croix {
            width: 54px;
            height: 54px;
            background-color: var(--bleu-clair);
            color: var(--vert-medical);
            border-radius: 12px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
            border: 1px solid #bae6fd;
        }

        .header h2 {
            font-size: 1.5rem;
            color: var(--bleu-fonce);
            font-weight: 700;
            margin-bottom: 6px;
        }

        .header p {
            font-size: 0.9rem;
            color: var(--texte-gris);
        }

        .form-container {
            padding: 16px 32px 32px;
        }

        /* Alertes (Rouge & Vert) */
        .alert {
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 0.9rem;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 500;
        }

        .alert-error {
            background-color: var(--rouge-fond);
            color: #b91c1c;
            border-left: 4px solid var(--rouge-alerte);
        }

        .alert-success {
            background-color: var(--vert-fond);
            color: #047857;
            border-left: 4px solid var(--vert-medical);
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--texte-fonce);
        }

        .form-group input {
            width: 100%;
            padding: 12px 14px;
            border: 1.5px solid var(--bordure);
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.2s ease;
            background-color: #f8fafc;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--bleu-principal);
            background-color: var(--blanc);
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .btn-submit {
            width: 100%;
            padding: 13px;
            background-color: var(--bleu-principal);
            color: var(--blanc);
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s ease, transform 0.1s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-submit:hover {
            background-color: var(--bleu-fonce);
        }

        .btn-submit:active {
            transform: scale(0.99);
        }

        .footer-info {
            text-align: center;
            padding: 16px;
            background-color: #f8fafc;
            border-top: 1px solid #f1f5f9;
            font-size: 0.8rem;
            color: var(--texte-gris);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .status-dot {
            width: 8px;
            height: 8px;
            background-color: var(--vert-medical);
            border-radius: 50%;
            display: inline-block;
        }
    </style>
</head>
<body>

    <div class="login-card">
        <div class="header">
            <!-- Icône croix médicale SVG -->
            <div class="logo-croix">
                <svg width="28" height="28" viewBox="0 0 24 24" fill="currentColor">
                    <path d="M19 3H5c-1.1 0-2 .9-2 2v14c0 1.1.9 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm-2 10h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/>
                </svg>
            </div>
            <h2>Connexion Hôpital</h2>
            <p>Accès réservé au personnel soignant et administratif</p>
        </div>

        <div class="form-container">
            <!-- Message d'erreur (Rouge) -->
            <c:if test="${not empty erreur}">
                <div class="alert alert-error">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <circle cx="12" cy="12" r="10"></circle>
                        <line x1="12" y1="8" x2="12" y2="12"></line>
                        <line x1="12" y1="16" x2="12.01" y2="16"></line>
                    </svg>
                    <span>${erreur}</span>
                </div>
            </c:if>

            <!-- Message de succès/info (Vert) -->
            <c:if test="${not empty message}">
                <div class="alert alert-success">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                        <polyline points="22 4 12 14.01 9 11.01"></polyline>
                    </svg>
                    <span>${message}</span>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login/submit" method="post">
                <div class="form-group">
                    <label for="username">Identifiant / Utilisateur</label>
                    <input type="text" id="username" name="username" value="admin" placeholder="Ex: dr.dupont" required autofocus />
                </div>

                <div class="form-group">
                    <label for="password">Mot de passe</label>
                    <input type="password" id="password" name="password" value="admin123" placeholder="••••••••" required />
                </div>

                <button type="submit" class="btn-submit">
                    <span>Se connecter</span>
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"></path>
                        <polyline points="10 17 15 12 10 7"></polyline>
                        <line x1="15" y1="12" x2="3" y2="12"></line>
                    </svg>
                </button>
            </form>
        </div>

        <div class="footer-info">
            <span class="status-dot"></span>
            <span>Système hospitalier sécurisé</span>
        </div>
    </div>

</body>
</html>